module

public import Mathlib.Topology.Instances.Real.Lemmas
public import Mathlib.Tactic.LinearCombination
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Positivity
public import Mathlib.Topology.Order.IntermediateValue

set_option linter.style.header false

@[expose] public section

namespace CyclicDualPhos.Caps

noncomputable section

def stationary (r x : ℝ) : ℝ := (2*r-2)*x^2+(6-r)*x-3

def passes (r R x : ℝ) : Prop :=
  6*x*(1-x)*(x*r)^2*(R^2+2) ≤ (1-2*x*(1-x)+x*r)^2*(R+2)^2

/-- Numerator of the full three-use vertex, after clearing the total time. -/
def vertex (ρ y a b c : ℝ) : ℝ :=
  (1-2*y*(1-y)+y*ρ)^2*(a+b+c)^2 - 6*y*(1-y)*(y*ρ)^2*(a^2+b^2+c^2)

/-- All normalized catalytic times, all loadings within the cap. -/
def allVertices (r R : ℝ) : Prop :=
  ∀ ρ y a b c : ℝ, 0 < ρ → ρ ≤ r → 0 < y → y < 1 →
    1 ≤ a → a ≤ R → 1 ≤ b → b ≤ R → 1 ≤ c → c ≤ R →
    0 ≤ vertex ρ y a b c

theorem caps_decision {r R : ℝ} (hr : 0 < r) (hR : 1 ≤ R) :
    (∃! x : ℝ, 0 < x ∧ x < 1 ∧ stationary r x = 0) ∧
    (∀ x : ℝ, 0 < x → x < 1 → stationary r x = 0 →
      (passes r R x ↔ allVertices r R)) := by
  sorry

theorem caps_examples : allVertices 5 60 ∧ ¬ allVertices 5 80 := by
  sorry

end
end CyclicDualPhos.Caps

