"""Replay the rational certificates before producing the two example rows."""
import json
from pathlib import Path
from fractions import Fraction
from caps_replay import replay

root = Path(__file__).resolve().parent
actual = replay(json.loads((root/'signs.json').read_text()))
if actual != json.loads((root/'certificates.json').read_text()):
    raise ArithmeticError('certificate replay differs')
positive = actual['evidence']['5,60']
negative = actual['evidence']['5,80']
a = min(Fraction(row[2]) for row in positive['positive_patches'])
b = Fraction(negative['loss'])
if not (a > 0 > b and positive['sign'] == 1 and negative['sign'] == -1):
    raise ArithmeticError('example signs')
records = [('loadcap',5),('lowcap',60),('highcap',80),('lowercert',a),
           ('witnessx',negative['x']),('uppercert',b)]
patches = positive['positive_patches']
edges = [Fraction(row[0]) for row in patches]+[Fraction(patches[-1][1])]
if edges[0]!=0 or edges[-1]!=1 or any(Fraction(row[1])!=right or left>=right for row,left,right in zip(patches,edges,edges[1:])):
    raise ArithmeticError('partition')
low = next(row for row in patches if Fraction(row[2])==a)
records += [('patchpoints',','.join(map(str,edges))), ('minpatch',','.join(low[:2]))]
text = ''.join('\\newcommand{\\'+key+'}{'+str(v)+'}\n' for key,v in records)
(root.parent/'examples.tex').write_text(text)
print('Exact rational replay passed:',len(actual['evidence']),'pairs.')
