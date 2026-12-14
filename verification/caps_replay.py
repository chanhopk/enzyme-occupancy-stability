"""Standalone exact cross-check. Python standard library only in verification mode."""
from fractions import Fraction as Q
from pathlib import Path
from math import comb
import json


def require(condition, reason):
    if not condition:
        raise ArithmeticError(reason)


def value(r, R, x):
    # Directly compare the squared full-vertex expression at B=(R,1,1).
    b = x*(1-x)
    p = [r*x*i/(R+2) for i in (R,1,1)]
    return (1-2*b+sum(p))**2 - 6*b*sum(i*i for i in p)


def certify(r, R):
    """Cover [0,1] by positive Bernstein patches or return a strict negative point.
    For fixed replay inputs only. Fail closed at an unresolved zero.
    """
    require(isinstance(r,Q) and isinstance(R,Q) and r>0 and R>=1, "caps")
    # Recover a quartic from values at 0,1/4,...,1 via Newton differences.
    diff = [value(r,R,Q(i,4)) for i in range(5)]
    a, prod = [Q(0)]*5, [Q(1)]
    for k in range(5):
        for j,c in enumerate(prod):
            a[j] += diff[0]*c
        prod = [(4*u-k*v)/(k+1) for u,v in zip([Q(0)]+prod,prod+[Q(0)])]
        diff = [v-u for u,v in zip(diff,diff[1:])]
    coeff = [sum(a[j]*comb(i,j)/comb(4,j) for j in range(i+1)) for i in range(5)]
    stack, patches = [(Q(0),Q(1),coeff,0)], []
    while stack:
        left,right,c,depth = stack.pop()
        if min(c)>0:
            patches.append([str(left),str(right),str(min(c))])
            continue
        require(depth<64, "undecided patch")
        mid = (left+right)/2
        lo,hi = [c[0]],[c[-1]]
        while len(c)>1:
            c = [(u+v)/2 for u,v in zip(c,c[1:])]
            lo.append(c[0])
            hi.append(c[-1])
        require(lo[-1]==value(r,R,mid), "subdivision identity")
        if lo[-1]<0:
            return -1,dict(x=str(mid),loss=str(lo[-1]))
        stack.extend([(mid,right,hi[::-1],depth+1),(left,mid,lo,depth+1)])
    return 1,dict(positive_patches=patches)


def open_triple():
    # Reconstruct incoming fluxes directly from the two physical balance laws.
    # J=1. Perturb complex concentrations by the real vector y.
    B = list(map(Q,[80,1,1]))
    E,u,t,omega = sum(B)/5,Q(11,9),Q(1,100000),Q(1,100000)
    y = list(map(Q,[-3,2,2]))
    v = [z/w for z,w in zip(y,B)]
    inputs = []
    for T,Y,V in zip(B,y,v):
        c = 1/T
        b = t*c
        a = (b+c)/(E*u)
        S = u*T
        require(a*E*S==(b+c)*T and c*T==1, "unbalanced state")
        xr = ((b+c)*Y+a*S*sum(y))/(a*E)
        xi = omega*Y/(a*E)
        # i omega (X+Y) = incoming - outgoing
        inputs.append((V-omega*xi,omega*(xr+Y)))
    gap = sum(z*z for z in v)-sum(a*a+b*b for a,b in inputs)
    require(gap>0 and all(v) and all(a*a+b*b>0 for a,b in inputs), "no open gain")
    require(sum(B)/E==5 and max(B)/min(B)==80, "wrong caps")
    return dict(B=list(map(str,B)),E=str(E),u=str(u),t=str(t),omega=str(omega),
                complex_perturbation=list(map(str,y)),squared_gain=str(gap))


def replay(data):
    rows = data['rows']
    expected = {(Q(r),Q(R)) for r in ('1/2',1,4,5,12,100)
                for R in (1,5,8,9,10,12,20,40,60,80,100,1000)}
    require(len(rows)==len(expected), "coverage")
    evidence = {}
    for r,R,ref,_ in rows:
        key = (Q(r),Q(R))
        require(key in expected, "duplicate or unexpected input")
        expected.remove(key)
        sign,certificate = certify(*key)
        require(sign==ref, f"disagreement at {key}")
        evidence[f'{r},{R}'] = dict(sign=sign,**certificate)
    require(not expected, "missing caps")
    return dict(evidence=evidence,open_triple=open_triple())


