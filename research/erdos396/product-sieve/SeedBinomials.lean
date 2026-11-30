import Mathlib

/- The norm identity in the first proof is the one in Mathlib's
   X_pow_sub_C_irreducible_of_prime, used here at arbitrary degree. -/
namespace SiftedProduct
open Polynomial AdjoinRoot

theorem irreducible_of_signed_valuation {D p : ℕ} (hD : 0 < D)
    [Fact p.Prime] {a : ℚ} (k : ℤ)
    (hv : padicValRat p a = D*k+1 ∨ padicValRat p a = D*k-1) :
    Irreducible (X^D-C a) := by
  have hn : ¬ IsUnit (X^D-C a) := by
    rw [Polynomial.isUnit_iff_degree_eq_zero, degree_X_pow_sub_C hD, Nat.cast_eq_zero]
    exact hD.ne'
  obtain ⟨g, hg, hdvd⟩ := WfDvdMonoid.exists_irreducible_factor hn (X_pow_sub_C_ne_zero hD a)
  have hnorm : (Algebra.norm ℚ (AdjoinRoot.root g))^D = a^g.natDegree := by
    have hh := eval₂_eq_zero_of_dvd_of_eval₂_eq_zero _ _ hdvd (AdjoinRoot.eval₂_root g)
    rw [eval₂_sub, eval₂_pow, eval₂_C, eval₂_X, sub_eq_zero] at hh
    rw [← map_pow, hh, ← AdjoinRoot.algebraMap_eq, Algebra.norm_algebraMap,
      (powerBasis hg.ne_zero).finrank, powerBasis_dim hg.ne_zero]
  have heq := congrArg (padicValRat p) hnorm
  rw [padicValRat.pow, padicValRat.pow] at heq
  have hdeg : (D : ℤ) ∣ (g.natDegree : ℤ) := by
    rcases hv with h | h <;> rw [h] at heq
    · exact ⟨padicValRat p (Algebra.norm ℚ (AdjoinRoot.root g)) - g.natDegree*k, by
        linear_combination -heq⟩
    · exact ⟨g.natDegree*k - padicValRat p (Algebra.norm ℚ (AdjoinRoot.root g)), by
        linear_combination heq⟩
  have hdeg' : D ∣ g.natDegree := by exact_mod_cast hdeg
  have hle := Nat.le_of_dvd (natDegree_pos_iff_degree_pos.mpr (Polynomial.degree_pos_of_irreducible hg)) hdeg'
  exact (associated_of_dvd_of_natDegree_le hdvd (X_pow_sub_C_ne_zero hD a)
    (by simpa only [natDegree_X_pow_sub_C] using hle)).irreducible hg

private theorem small_sites : ∀ d : Fin 19, d ≠ 0 → d ≠ 6 → ∃ p : Fin 18,
    p.val.Prime ∧ (padicValRat p.val (d.val : ℚ) - padicValRat p.val 6 = 1 ∨
     padicValRat p.val (d.val : ℚ) - padicValRat p.val 6 = -1) := by decide +kernel

theorem seed_fiber_irreducible {D : ℕ} (hD : 0 < D) (A z : ℚ) (hA : A ≠ 0) (hz : z ≠ 0)
    (d : Fin 19) (hd : d ≠ 0) (hd6 : d ≠ 6)
    (hs : ∀ p : Fin 18, p.val.Prime → padicValRat p.val (A*z^D) = padicValRat p.val 6) :
    Irreducible (X^D - C (-(d.val : ℚ)/A)) := by
  obtain ⟨p,hp,hval⟩ := small_sites d hd hd6
  let : Fact p.val.Prime := ⟨hp⟩
  have hseed := hs p hp
  rw [padicValRat.mul hA (pow_ne_zero _ hz), padicValRat.pow] at hseed
  have hdv : d.val ≠ 0 := fun h => hd (Fin.ext h)
  have hdq : (d.val : ℚ) ≠ 0 := by exact_mod_cast hdv
  apply irreducible_of_signed_valuation (p := p.val) hD (padicValRat p.val z)
  rw [padicValRat.div (neg_ne_zero.mpr hdq) hA, padicValRat.neg]
  rcases hval with h | h
  · left; omega
  · right; omega

#print axioms irreducible_of_signed_valuation
#print axioms seed_fiber_irreducible
end SiftedProduct
