module

public import CyclicDualPhos.CapsGain

set_option linter.style.header false

@[expose] public section
noncomputable section
namespace CyclicDualPhos.Build
open Complex Filter Topology

def shift (σ : ℝ) : ℂ := σ + I

/-- Inverse scalar factor, with u = 1, catalytic time B and
dissociation/catalysis t. m = 2+r for a singleton or common mode. -/
def lag (m B t : ℝ) (s : ℂ) : ℂ :=
  1 + ((m * B : ℝ) : ℂ) * s + ((B^2 / (1 + t) : ℝ) : ℂ) * s^2

/-- One finite chain of distinct single-use enzymes, all at loading r. -/
def tailFits (r : ℝ) (s z : ℂ) : Prop :=
  ∃ n : ℕ, ∃ B C t : ℝ, 0 < n ∧ 0 < B ∧ 0 < C ∧ 0 < t ∧
    z = lag (2 + r) B 1 s ^ n * lag (2 + r) C t s

theorem tail_closure {r : ℝ} (hr : 0 < r) {z : ℝ → ℂ}
    (hc : ContinuousAt z 0) (hz : 1 < ‖z 0‖) :
    ∀ᶠ σ : ℝ in 𝓝 0, tailFits r (shift σ) (z σ) := by
  sorry

end CyclicDualPhos.Build
end

