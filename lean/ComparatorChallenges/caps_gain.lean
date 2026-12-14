module

public import CyclicDualPhos.CapsFrequency
public import Mathlib.Analysis.SpecialFunctions.Complex.LogBounds

set_option linter.style.header false
@[expose] public section
noncomputable section
namespace CyclicDualPhos.Build
open Complex Filter Topology
open CyclicDualPhos.Caps

/-- Input flux for one occurrence. Z is the sum of scaled output fluxes. -/
def feed (s : ℂ) (L β p : ℝ) (v Z : ℂ) : ℂ :=
  v + s * ((1 + (β:ℂ) * L * s) * L * v + p * Z)

def triple (x r R l t : ℝ) (v w s : ℂ) : ℂ × ℂ :=
  let β := x * (1 - x) / (1 + t)
  let p := x * r / (R + 2)
  let Z := ((R*l:ℝ):ℂ)*v + l*w + l*w
  (feed s (R*l) β (R*p) v Z, feed s l β p w Z)

def strict (z w : ℂ) : Prop := z ≠ 0 ∧ ‖z‖ < ‖w‖

theorem triple_gain {r R x : ℝ} (hr : 0 < r) (hR : 1 ≤ R)
    (hx : 0 < x) (hx' : x < 1) (hf : ¬ passes r R x) :
    ∃ l t : ℝ, ∃ v w : ℂ, 0 < l ∧ 0 < t ∧
      strict (triple x r R l t v w I).1 v ∧ strict (triple x r R l t v w I).2 w := by
  sorry

end CyclicDualPhos.Build
end

