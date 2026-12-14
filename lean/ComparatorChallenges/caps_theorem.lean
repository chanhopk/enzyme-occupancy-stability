module

public import CyclicDualPhos.CapsClosure
public import CyclicDualPhos.CapsNetwork

set_option linter.style.header false
@[expose] public section
noncomputable section
namespace CyclicDualPhos.Build
open Complex CyclicDualPhos.Energy CyclicDualPhos.Caps

/-- Fresh singletons in order from input to output, loading r and u = 1. -/
inductive PrivatePath (r : ℝ) (s : ℂ) : ℂ → ℂ → Prop where
  | nil (z : ℂ) : PrivatePath r s z z
  | step {z y : ℂ} {B t : ℝ} (hB : 0 < B) (ht : 0 < t)
      (p : PrivatePath r s z y) :
      PrivatePath r s
        (feed s (2*B) (1/(4*(1+t))) (r/2) z ((((2*B : ℝ) : ℂ) : ℂ)*z)) y

/-- Each step is one fresh enzyme with one use on each of two lanes.
Both occurrences have the same time B, u = 1 and t = 1. -/
inductive PairPath (r : ℝ) (s : ℂ) : ℂ → ℂ → ℂ → ℂ → Prop where
  | nil (z y : ℂ) : PairPath r s z y z y
  | step {a b z y : ℂ} {B : ℝ} (hB : 0 < B) (p : PairPath r s a b z y) :
      PairPath r s
        (feed s (2*B) (1/8) (r/4) a ((((2*B : ℝ) : ℂ) : ℂ)*(a+b)))
        (feed s (2*B) (1/8) (r/4) b ((((2*B : ℝ) : ℂ) : ℂ)*(a+b))) z y

/-- One triple, followed by three nonempty paths returning to the next
occurrence. Each terminal is a fresh singleton. -/
def returnPath (r : ℝ) (s a q : ℂ) : Prop :=
  ∃ B t : ℝ, 0 < B ∧ 0 < t ∧ PrivatePath r s a
    (feed s (2*B) (1/(4*(1+t))) (r/2) q ((((2*B : ℝ) : ℂ) : ℂ)*q))

def physicalWitness (r R : ℝ) : Prop :=
  ∃ x l t σ : ℝ, ∃ v w a c : ℂ,
    0 < x ∧ x < 1 ∧ 0 < l ∧ 0 < t ∧ 0 < σ ∧
    let s := shift σ
    let q := triple x r R l t v w s
    (v ≠ 0 ∨ w ≠ 0) ∧ PairPath r s v w a c ∧
    returnPath r s a q.2 ∧ returnPath r s w q.2 ∧ returnPath r s c q.1

theorem cap_alternative {r R : ℝ} (hr : 0 < r) (hR : 1 ≤ R) :
    ∃! x : ℝ, 0 < x ∧ x < 1 ∧ stationary r x = 0 ∧
      (passes r R x → ∀ (n : ℕ) (f : Fin n → Group) (P : Equiv.Perm (Site n)),
        (∀ i, (f i).admissible r R) → singleCycle f P →
        ∀ s ω : ℝ, 0 ≤ s → 0 ≤ ω → ¬ restrictedMode f P s ω) ∧
      (¬ passes r R x → physicalWitness r R) := by
  sorry

theorem mass_action_port {u B t E J : ℝ} (hu : 0 < u) (hB : 0 < B)
    (ht : 0 < t) (hE : 0 < E) (hJ : 0 < J) (s y z q : ℂ) :
    let a := (1 + t) / (B * u * E)
    let d := 1 + u
    let β := u / (d^2 * (1 + t))
    let p := u * J * B / (E * d)
    (∃ X : ℂ, s * (B * y) = a * E * X - a * (u * J * B) * z -
      ((1 + t) / B) * (B * y) ∧ q - y = s * (X + B * y)) ↔
      q = feed s (d * B) β p y (d * z) := by
  sorry

end CyclicDualPhos.Build
end

