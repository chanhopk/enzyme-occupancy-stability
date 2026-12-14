module

public import CyclicDualPhos.CapsDecision
public import CyclicDualPhos.CapsModal

set_option linter.style.header false

@[expose] public section
noncomputable section

namespace CyclicDualPhos.Caps
open CyclicDualPhos.Modal
open Filter Topology

/-- A single normalized port at frequency ω. B is scaled by the
common time unit of its enzyme. t is dissociation divided by catalysis. -/
def loss (b p B t ω X Y : ℝ) : ℝ :=
  let β := b / (1 + t)
  (Port.mk p 1 (ω * β * B) X Y).loss β

/-- Normalized three-port inequality at every positive frequency.
The physical input and output norms differ by a positive scale factor. -/
def threePassive (r R : ℝ) : Prop :=
  ∀ ρ y a b c : ℝ, 0 < ρ → ρ ≤ r → 0 < y → y < 1 →
  1 ≤ a → a ≤ R → 1 ≤ b → b ≤ R → 1 ≤ c → c ≤ R →
  ∀ ω t u v : ℝ, 0 < ω → 0 < t → 0 < u → 0 < v →
  ∀ x₁ x₂ x₃ y₁ y₂ y₃ : ℝ, x₁ + x₂ + x₃ = 1 → y₁ + y₂ + y₃ = 0 →
  let d := y * (1 - y)
  let h := y * ρ / (a + b + c)
  0 < loss d (h * a) a t ω x₁ y₁ + loss d (h * b) b u ω x₂ y₂ +
      loss d (h * c) c v ω x₃ y₃

theorem caps_frequency {r R x : ℝ} (hr : 0 < r) (hR : 1 ≤ R)
    (hx : 0 < x) (hx' : x < 1) (hs : stationary r x = 0) :
    passes r R x ↔ threePassive r R := by
  sorry

theorem caps_strict_gain {r R x : ℝ} (hr : 0 < r) (hR : 1 ≤ R)
    (hx : 0 < x) (hx' : x < 1) (hf : ¬ passes r R x) :
    ∃ ω t X Y Z : ℝ, 0 < ω ∧ 0 < t ∧ X + Y + Z = 1 ∧
      let d := x * (1 - x)
      let h := x * r / (R + 1 + 1)
      loss d (h * R) R t ω X 0 + loss d (h * 1) 1 t ω Y 0 +
        loss d (h * 1) 1 t ω Z 0 < 0 := by
  sorry

end CyclicDualPhos.Caps
end

