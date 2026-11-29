import Mathlib

open scoped BigOperators
open Finset

namespace WindowPrimaryMass

/-- The two-point carry estimates give the variance bound after summing pairs. -/
theorem centeredPairBound {n : ℕ} {err : ℝ} (hErr : 0 ≤ err)
    (c : Fin n → Fin n → ℝ)
    (hDiag : ∀ i, c i i ≤ 1/4)
    (hOff : ∀ i j, i ≠ j → c i j ≤ err) :
    ∑ i, ∑ j, c i j ≤ (n : ℝ)/4 + (n : ℝ)^2 * err := by
  have h (i j : Fin n) : c i j ≤ (if j = i then (1:ℝ)/4 else 0) + err := by
    by_cases e : j=i
    · subst j
      simpa using (hDiag i).trans (le_add_of_nonneg_right hErr)
    · simpa [e] using hOff i j (Ne.symm e)
  calc
    ∑ i, ∑ j, c i j ≤ ∑ i : Fin n, ∑ j : Fin n, ((if j=i then (1:ℝ)/4 else 0) + err) := by
      gcongr with i _ j
      exact h i j
    _ = (n : ℝ)/4 + (n : ℝ)^2 * err := by simp [sum_add_distrib]; ring

/-- Absolute error controls the entire log mass after any set of primes is grouped. -/
theorem supportError {ι : Type*} [DecidableEq ι] (s : Finset ι) (a : ι → ℝ) :
    |∑ i ∈ s, a i - (s.card : ℝ)/2| ≤ ∑ i ∈ s, |a i - 1/2| := by
  have heq : (∑ i ∈ s, (a i - 1/2)) = (∑ i ∈ s, a i) - (s.card : ℝ)/2 := by
    simp [sum_sub_distrib]
    ring
  rw [← heq]
  exact abs_sum_le_sum_abs _ _

/-- A prime's whole central-binomial primary part is bounded by the endpoint scale. -/
theorem primePartBound {N p : ℕ} (hN : 0 < N) :
    p^((2*N).choose N).factorization p ≤ 2*N := by
  exact Nat.pow_factorization_choose_le (by omega)

end WindowPrimaryMass

#print axioms WindowPrimaryMass.centeredPairBound
#print axioms WindowPrimaryMass.supportError
