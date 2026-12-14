module

public import CyclicDualPhos.CapsFrequency
public import Mathlib.Algebra.Order.BigOperators.Group.Finset

set_option linter.style.header false

@[expose] public section
noncomputable section
namespace CyclicDualPhos.Energy
open CyclicDualPhos.Modal CyclicDualPhos.Caps

/-- L is d times the catalytic time; X+iY is the outgoing flux.
A zero L denotes a missing port. -/
structure Slot where
  L : ℝ
  β : ℝ
  X : ℝ
  Y : ℝ

def Slot.x (i : Slot) := i.L * i.X
def Slot.y (i : Slot) := i.L * i.Y

def Slot.good (i : Slot) (b : ℝ) : Prop :=
  0 ≤ i.L ∧ 0 ≤ i.β ∧ i.β < b ∧ (i.L = 0 → i.X = 0 ∧ i.Y = 0)

def Slot.delta (i : Slot) (s ω h U V : ℝ) : ℝ :=
  let A := (1 + s * i.β * i.L) * i.x - ω * i.β * i.L * i.y + h * i.L * U
  let B := ω * i.β * i.L * i.x + (1 + s * i.β * i.L) * i.y + h * i.L * V
  (i.X + s * A - ω * B)^2 + (i.Y + ω * A + s * B)^2 - (i.X^2 + i.Y^2)

structure Group where
  i : Slot
  j : Slot
  k : Slot
  h : ℝ
  u : ℝ
  ρ : ℝ

def Group.admissible (g : Group) (r R : ℝ) : Prop :=
  0 < g.u ∧ g.u < 1 ∧ 0 < g.ρ ∧ g.ρ ≤ r ∧ 0 < g.h ∧
  g.h * (g.i.L + g.j.L + g.k.L) = g.u * g.ρ ∧
  g.i.good (g.u * (1 - g.u)) ∧ g.j.good (g.u * (1 - g.u)) ∧
  g.k.good (g.u * (1 - g.u)) ∧
  (g.k.L = 0 ∨ ∃ m : ℝ, 0 < m ∧
    m ≤ g.i.L ∧ g.i.L ≤ R * m ∧ m ≤ g.j.L ∧ g.j.L ≤ R * m ∧
    m ≤ g.k.L ∧ g.k.L ≤ R * m)

def Group.delta (g : Group) (s ω : ℝ) : ℝ :=
  let U := g.i.x + g.j.x + g.k.x
  let V := g.i.y + g.j.y + g.k.y
  g.i.delta s ω g.h U V + g.j.delta s ω g.h U V + g.k.delta s ω g.h U V

def Group.outputPower (g : Group) : ℝ :=
  g.i.X^2 + g.i.Y^2 + g.j.X^2 + g.j.Y^2 + g.k.X^2 + g.k.Y^2

theorem group_energy {r R x s ω : ℝ} (hr : 0 < r) (hR : 1 ≤ R)
    (hx : 0 < x) (hx' : x < 1) (hs : stationary r x = 0) (hc : passes r R x)
    (hσ : 0 ≤ s) (hω : 0 ≤ ω) (hf : 0 < s^2 + ω^2)
    (g : Group) (hg : g.admissible r R) :
    0 ≤ g.delta s ω ∧ (0 < g.outputPower → 0 < g.delta s ω) := by
  sorry

theorem finite_exclusion {r R x s ω : ℝ} (hr : 0 < r) (hR : 1 ≤ R)
    (hx : 0 < x) (hx' : x < 1) (hs : stationary r x = 0) (hc : passes r R x)
    (hσ : 0 ≤ s) (hω : 0 ≤ ω) (hf : 0 < s^2 + ω^2)
    {n : ℕ} (f : Fin n → Group) (hg : ∀ i, (f i).admissible r R)
    (balance : ∑ i, (f i).delta s ω = 0) :
    ∀ i, (f i).outputPower = 0 := by
  sorry

end CyclicDualPhos.Energy
end

