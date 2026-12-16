import Mathlib

def erdos773Sidon (S : Finset ℤ) : Prop :=
  ∀ a b c d : ℤ, a ∈ S → b ∈ S → c ∈ S → d ∈ S →
    a + b = c + d → (a = c ∧ b = d) ∨ (a = d ∧ b = c)

def wishpool_target_prop : Prop :=
  ∀ k : ℕ, 3 ≤ k → ∃ c : ℝ, 0 < c ∧
    ∀ A : Finset ℤ, A.Nonempty →
      ∃ S : Finset ℤ,
        S ⊆ A.image (fun a : ℤ => a ^ k) ∧
        erdos773Sidon S ∧ c * (A.card : ℝ) < (S.card : ℝ)
