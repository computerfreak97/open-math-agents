import Mathlib

open Finset

namespace WindowRank

/-- Signed factorial weights selecting all ranks after the first `r` ranks. -/
def rankWeight (n a : ℕ) : ℤ :=
  ∑ j ∈ range (n+1), (-1)^j * ((a+j).choose a : ℤ) * (n.choose (a+j+1) : ℤ)

private lemma alternating_wide {n m : ℕ} (hm : m ≤ n) :
    (∑ j ∈ range (n+1), ((-1)^j * (m.choose j : ℤ))) = if m=0 then 1 else 0 := by
  calc
    _ = ∑ j ∈ range (m+1), (-1)^j * (m.choose j : ℤ) := by
      symm
      apply sum_subset (range_mono (by omega))
      intro j hj hout
      simp only [mem_range] at hj hout
      simp [Nat.choose_eq_zero_of_lt (show m < j by omega)]
    _ = _ := Int.alternating_sum_range_choose

private lemma rankWeight_succ (n a : ℕ) :
    rankWeight (n+1) a = rankWeight n a + if n=a then 1 else 0 := by
  have inc : (∑ j ∈ range (n+1), (-1)^j * ((a+j).choose a : ℤ) *
      (n.choose (a+j) : ℤ)) = if n=a then 1 else 0 := by
    calc
      _ = (n.choose a : ℤ) * ∑ j ∈ range (n+1), (-1)^j * ((n-a).choose j : ℤ) := by
        rw [mul_sum]
        apply sum_congr rfl
        intro j hj
        have id := Nat.choose_mul (n:=n) (k:=a+j) (s:=a) (by omega)
        simp only [Nat.add_sub_cancel_left] at id
        have hz : (n.choose (a+j) : ℤ) * ((a+j).choose a : ℤ) =
            (n.choose a : ℤ) * ((n-a).choose j : ℤ) := by exact_mod_cast id
        linear_combination ((-1:ℤ)^j)*hz
      _ = _ := by
        rw [alternating_wide (Nat.sub_le ..)]
        by_cases h : n=a
        · simp [h]
        · by_cases ha : a≤n
          · simp [h, show n-a≠0 by omega]
          · simp [h, Nat.choose_eq_zero_of_lt (by omega : n<a)]
  rw [← inc]
  unfold rankWeight
  rw [sum_range_succ]
  have last : (n+1).choose (a+(n+1)+1)=0 := Nat.choose_eq_zero_of_lt (by omega)
  simp only [last, Nat.cast_zero, mul_zero, add_zero]
  rw [← sum_add_distrib]
  apply sum_congr rfl
  intro j hj
  rw [Nat.choose_succ_succ, Nat.cast_add]
  ring

/-- The signed count is precisely the indicator of at least `a+1` larger factors. -/
theorem rankWeight_eq_indicator (n a : ℕ) :
    rankWeight n a = if a < n then 1 else 0 := by
  induction n with
  | zero => simp [rankWeight]
  | succ n ih =>
    rw [rankWeight_succ, ih]
    split_ifs <;> omega

/-- The cubic used in the finite cutoff estimate has the correct sign at each integer count. -/
theorem cubic_minorant (n k : ℕ) :
    ((1:ℤ)-n) * ((n:ℤ)-k) * ((n:ℤ)-k-1) ≤
      if n=0 then (k:ℤ)*(k+1) else 0 := by
  by_cases hn : n=0
  · subst n
    simp
    ring_nf
    exact le_rfl
  · simp [hn]
    have hn' : (1:ℤ)-(n:ℤ) ≤ 0 := by omega
    have signs : 0≤((n:ℤ)-k)*((n:ℤ)-k-1) := by
      by_cases h : n≤k
      · apply mul_nonneg_of_nonpos_of_nonpos <;> omega
      · apply mul_nonneg <;> omega
    simpa [mul_assoc] using mul_nonpos_of_nonpos_of_nonneg hn' signs

/-- A prime with at least r strictly larger prime factors has size at most the
(r+1)-st root of the original row. -/
theorem rank_power_le {m p r : ℕ} (hp : p ∈ m.primeFactors)
    (hr : r ≤ (m.primeFactors.filter (p < ·)).card) : p^(r+1) ≤ m := by
  let s := m.primeFactors.filter (p < ·)
  have hmem : p ∉ s := by simp [s]
  have sub : insert p s ⊆ m.primeFactors := by
    intro q hq
    rcases mem_insert.mp hq with rfl | h
    · exact hp
    · exact (mem_filter.mp h).1
  have bounds : ∀ q ∈ insert p s, p ≤ q := by
    intro q hq
    rcases mem_insert.mp hq with rfl | h
    · exact le_rfl
    · exact le_of_lt (mem_filter.mp h).2
  have div := dvd_trans (prod_dvd_prod_of_subset (insert p s) m.primeFactors id sub)
    (Nat.prod_primeFactors_dvd m)
  have hn : 0 < m := Nat.pos_of_ne_zero (Nat.mem_primeFactors.mp hp).2.2
  have hpp := (Nat.mem_primeFactors.mp hp).1
  calc
    p^(r+1) ≤ p^(insert p s).card := by
      apply pow_le_pow_right₀ hpp.one_lt.le
      simpa [card_insert_of_notMem hmem, s] using Nat.succ_le_succ hr
    _ = ∏ _q ∈ insert p s, p := by simp
    _ ≤ ∏ q ∈ insert p s, q := prod_le_prod' bounds
    _ ≤ m := Nat.le_of_dvd hn div

#print axioms rank_power_le
#print axioms rankWeight_eq_indicator
#print axioms cubic_minorant
end WindowRank
