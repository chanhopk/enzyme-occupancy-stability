module

public import CyclicDualPhos.CapsTail

set_option linter.style.header false

@[expose] public section
noncomputable section
namespace CyclicDualPhos.Build
open Complex Filter Topology
open CyclicDualPhos.Caps

/-- Compressed certificate for a finite cycle. A triple feeds three paths,
a chain of fresh matched pairs joins paths one and three, and singletons
return every path to the next input. All helpers have u=1 and loading r. -/
def unstableCycle (r R : ℝ) : Prop :=
  ∃ x l t σ : ℝ, ∃ v w : ℂ, ∃ n : ℕ, ∃ B : ℝ, ∃ a c : ℂ,
    0 < x ∧ x < 1 ∧ 0 < l ∧ 0 < t ∧ 0 < σ ∧ 0 < n ∧ 0 < B ∧
    let s := shift σ
    let q := triple x r R l t v w s
    q.1 ≠ 0 ∧ q.2 ≠ 0 ∧
    lag (2 + r) B 1 s ^ n * (a + c) = v + w ∧
    lag 2 B 1 s ^ n * (a - c) = v - w ∧
    tailFits r s (a / q.2) ∧ tailFits r s (w / q.2) ∧ tailFits r s (c / q.1)

theorem close_gain {r R x : ℝ} (hr : 0 < r) (hR : 1 ≤ R)
    (hx : 0 < x) (hx' : x < 1) (hf : ¬ passes r R x) :
    unstableCycle r R := by
  sorry

end CyclicDualPhos.Build
end

