module

public import CyclicDualPhos.CapsEnergy
public import Mathlib.Data.Fintype.BigOperators
public import Mathlib.Algebra.BigOperators.Fin

set_option linter.style.header false

@[expose] public section
noncomputable section
namespace CyclicDualPhos.Energy
open CyclicDualPhos.Caps
open scoped BigOperators

abbrev Site (n : ℕ) := Fin n × Fin 3
abbrev Signal := ℝ × ℝ

def slot {n : ℕ} (f : Fin n → Group) (e : Site n) : Slot :=
  if e.2 = 0 then (f e.1).i else if e.2 = 1 then (f e.1).j else (f e.1).k

def output {n : ℕ} (f : Fin n → Group) (e : Site n) : Signal :=
  ((slot f e).X, (slot f e).Y)

/-- Perturbation of substrate plus bound complex, in real and imaginary parts. -/
def stored (g : Group) (i : Slot) (s ω : ℝ) : Signal :=
  let U := g.i.x + g.j.x + g.k.x
  let V := g.i.y + g.j.y + g.k.y
  ((1 + s * i.β * i.L) * i.x - ω * i.β * i.L * i.y + g.h * i.L * U,
    ω * i.β * i.L * i.x + (1 + s * i.β * i.L) * i.y + g.h * i.L * V)

def input {n : ℕ} (f : Fin n → Group) (s ω : ℝ) (e : Site n) : Signal :=
  let z := stored (f e.1) (slot f e) s ω
  ((slot f e).X + s * z.1 - ω * z.2, (slot f e).Y + ω * z.1 + s * z.2)

/-- Only live sites need to form one orbit. Padding carries zero signal. -/
def singleCycle {n : ℕ} (f : Fin n → Group) (P : Equiv.Perm (Site n)) : Prop :=
  ∀ z : Site n → Signal, (∀ e, z e = z (P e)) →
    ∃ c : Signal, ∀ e, (slot f e).L ≠ 0 → z e = c

def restrictedMode {n : ℕ} (f : Fin n → Group) (P : Equiv.Perm (Site n))
    (s ω : ℝ) : Prop :=
  (∀ e, input f s ω e = output f (P e)) ∧
  (∑ e : Site n, (stored (f e.1) (slot f e) s ω).1) = 0 ∧
  (∑ e : Site n, (stored (f e.1) (slot f e) s ω).2) = 0 ∧
  (∃ e, output f e ≠ (0, 0))

theorem no_zero_mode {n : ℕ} (f : Fin n → Group) (P : Equiv.Perm (Site n))
    {r R : ℝ} (hg : ∀ i, (f i).admissible r R) (hp : singleCycle f P) :
    ¬ restrictedMode f P 0 0 := by
  sorry

theorem no_closed_mode {r R x s ω : ℝ} (hr : 0 < r) (hR : 1 ≤ R)
    (hx : 0 < x) (hx' : x < 1) (hs : stationary r x = 0) (hc : passes r R x)
    (hσ : 0 ≤ s) (hω : 0 ≤ ω)
    {n : ℕ} (f : Fin n → Group) (P : Equiv.Perm (Site n))
    (hg : ∀ i, (f i).admissible r R) (hp : singleCycle f P) :
    ¬ restrictedMode f P s ω := by
  sorry

end CyclicDualPhos.Energy
end

