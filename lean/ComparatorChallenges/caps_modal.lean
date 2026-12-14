module

public import Mathlib.Topology.Instances.Real.Lemmas
public import Mathlib.Tactic.LinearCombination
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Positivity
public import Mathlib.Tactic.FieldSimp

set_option linter.style.header false

@[expose] public section

noncomputable section
namespace CyclicDualPhos.Modal

/-- Normalized coordinate z=x+iy, real loading p and diagonal a+ig. -/
structure Port where
  p : ℝ
  a : ℝ
  g : ℝ
  x : ℝ
  y : ℝ

def Port.valid (i : Port) : Prop := 0 ≤ i.p ∧ 1 ≤ i.a ∧ 0 ≤ i.g

def Port.loss (i : Port) (b : ℝ) : ℝ :=
  (i.a*i.x-i.g*i.y+i.p)^2+(i.g*i.x+i.a*i.y)^2-2*b*(i.x^2+i.y^2)

def full (b p q r : ℝ) : ℝ := (1-2*b+p+q+r)^2-6*b*(p^2+q^2+r^2)

theorem normalized_bound {b : ℝ} (hb : 0 ≤ b) (hb' : 4*b ≤ 1)
    (i j k : Port) (hi : i.valid) (hj : j.valid) (hk : k.valid)
    (hx : i.x+j.x+k.x=1) (hy : i.y+j.y+k.y=0)
    (hv : 0 ≤ full b i.p j.p k.p ∨ (k.p=0 ∧ k.x=0 ∧ k.y=0)) :
    0 ≤ i.loss b + j.loss b + k.loss b := by
  sorry

theorem negative_witness {b p q r : ℝ} (hb : 4*b ≤ 1)
    (hv : full b p q r < 0) :
    ∃ x y z : ℝ, x+y+z=1 ∧
      (Port.mk p 1 0 x 0).loss b + (Port.mk q 1 0 y 0).loss b +
      (Port.mk r 1 0 z 0).loss b < 0 := by
  sorry

end CyclicDualPhos.Modal
end

