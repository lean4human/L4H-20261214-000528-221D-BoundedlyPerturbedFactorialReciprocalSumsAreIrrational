import Mathlib

def wishpool_target_prop : Prop := (
∀ b : ℕ → ℤ,
  BddAbove (Set.range b) →
  BddBelow (Set.range b) →
  0 ∉ Set.range (fun n : ℕ ↦ (Nat.factorial n : ℤ) + b n) →
  0 ∉ Set.range b →
  Irrational (∑' n : ℕ, (1 : ℝ) / ((Nat.factorial n : ℤ) + b n))
)
