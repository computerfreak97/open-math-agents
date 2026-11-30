import Mathlib

open Finset

namespace WindowDilation

/-- All lower half cuts at the first K+1 dyadic dilations force the original
remainder into the first dyadic cell. -/
theorem first_cell {a m K : ℕ} (_hm : 0 < m)
    (h : ∀ j ≤ K, 2 * ((2^j*a)%m) < m) :
    2^(K+1)*(a%m) < m := by
  induction K with
  | zero => simpa using h 0 (by omega)
  | succ k ih =>
    have lower := ih (fun j hj => h j (by omega))
    have next := h (k+1) (by omega)
    rw [← Nat.mul_mod_mod, Nat.mod_eq_of_lt lower] at next
    simpa [pow_succ, Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm] using next

/-- Every upper half cut at a dilation up to 2^K is witnessed by a dyadic cut. -/
theorem cut_cover {a m d K : ℕ} (_hm : 0 < m) (hd : d ≤ 2^K)
    (hit : m ≤ 2*((d*a)%m)) :
    ∃ j ≤ K, m ≤ 2*((2^j*a)%m) := by
  by_contra! h
  have lower := first_cell _hm h
  have bound : 2*(d*(a%m)) < m := by
    calc
      _ ≤ 2*(2^K*(a%m)) := by gcongr
      _ = 2^(K+1)*(a%m) := by rw [pow_succ]; ring
      _ < m := lower
  have small : d * (a % m) < m := by omega
  rw [← Nat.mul_mod_mod, Nat.mod_eq_of_lt small] at hit
  omega

private theorem supply_eq {p n bound : ℕ} (hp : p.Prime)
    (hb : Nat.log p (2*n) < bound) :
    n.centralBinom.factorization p =
      ∑ l ∈ Ico 1 bound, if p^l ≤ 2*(n%p^l) then 1 else 0 := by
  rw [Nat.centralBinom_eq_two_mul_choose, two_mul,
    Nat.factorization_choose' hp (by simpa [two_mul] using hb), card_filter]
  simp only [two_mul]

/-- The total prime supply across the dyadic centers covers the supply at
every intermediate dilation, uniformly over primes and original endpoints. -/
theorem valuation_cover {p n d K : ℕ} (hp : p.Prime) (hd : d ≤ 2^K) :
    (d*n).centralBinom.factorization p ≤
      ∑ j ∈ range (K+1), (2^j*n).centralBinom.factorization p := by
  let bound := 2*(2^K*n)+1
  have log_bound : ∀ e ≤ 2^K, Nat.log p (2*(e*n)) < bound := by
    intro e he
    apply lt_of_le_of_lt (Nat.log_le_self ..)
    dsimp [bound]
    exact Nat.lt_succ_of_le (by gcongr)
  rw [supply_eq hp (log_bound d hd)]
  calc
    _ ≤ ∑ l ∈ Ico 1 bound, ∑ j ∈ range (K+1),
        if p^l ≤ 2*((2^j*n)%p^l) then 1 else 0 := by
      apply sum_le_sum
      intro l hl
      split_ifs with hit
      · obtain ⟨j, hj, yes⟩ := cut_cover (pow_pos hp.pos _) hd hit
        apply le_trans _ (single_le_sum (f := fun j => if p^l ≤ 2*((2^j*n)%p^l) then 1 else 0)
          (fun _ _ => Nat.zero_le _) (mem_range.mpr (show j<K+1 by omega)))
        simp [yes]
      · exact Nat.zero_le _
    _ = _ := by
      rw [sum_comm]
      apply sum_congr rfl
      intro j hj
      symm
      apply supply_eq hp (log_bound _ _)
      exact Nat.pow_le_pow_right (by decide) (by simpa using hj)

/-- A divisibility statement for the actual central binomial coefficients. -/
theorem centralBinom_dvd_dyadic_product {n d K : ℕ} (hd : d ≤ 2^K) :
    (d*n).centralBinom ∣ ∏ j ∈ range (K+1), (2^j*n).centralBinom := by
  have hn : ∀ j ∈ range (K+1), (2^j*n).centralBinom ≠ 0 :=
    fun _ _ => Nat.centralBinom_ne_zero _
  apply (Nat.factorization_le_iff_dvd (Nat.centralBinom_ne_zero _) (prod_ne_zero_iff.mpr hn)).mp
  intro p
  rw [Nat.factorization_prod_apply hn]
  by_cases hp : p.Prime
  · exact valuation_cover hp hd
  · simp [Nat.factorization_eq_zero_of_not_prime _ hp]

#print axioms cut_cover
#print axioms valuation_cover
#print axioms centralBinom_dvd_dyadic_product

end WindowDilation
