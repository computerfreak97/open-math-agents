import Mathlib

namespace Erdos396.IntervalCuts

open Finset

/-- The reflection of a digit remainder loses one carry exactly at the median. -/
theorem complementaryCuts {q r : ℕ} (hr : r < q) :
    (if q ≤ r + r then 1 else 0) +
    (if q ≤ (q-1-r) + (q-1-r) then 1 else 0) +
    (if q = 2*r+1 then 1 else 0) = 1 := by
  split_ifs <;> omega

/-- A point just above an odd half-multiple carries at this modulus. -/
theorem aboveHalfMultiple {a q m : ℕ} (_hq : 0 < q)
    (hlo : (2*a+1)*q ≤ 2*m) (hhi : 2*m < (2*a+2)*q) :
    q ≤ m % q + m % q := by
  have hlo' : 2*(a*q)+q ≤ 2*m := by nlinarith
  have hhi' : 2*m < 2*(a*q)+2*q := by nlinarith
  have h : a*q ≤ m := by omega
  have hrem : m-a*q < q := by omega
  have hm : m % q = m-a*q := by
    conv_lhs => rw [show m = m-a*q+a*q by omega]
    simp [Nat.add_mod, Nat.mod_eq_of_lt hrem]
  rw [hm]
  omega

/-- All e high cuts above the half power can be summed by Kummer. -/
theorem oddHalfBand {p k e m : ℕ} (hp : p.Prime) (hodd : Odd p)
    (he : 0 < e) (hek : e ≤ k)
    (hlo : p^k ≤ 2*m) (hhi : 2*m < p^k + p^(k-e+1)) :
    e ≤ m.centralBinom.factorization p := by
  let B := max (Nat.log p (m+m)) k + 1
  have hbound : Nat.log p (m+m) < B := by dsimp [B]; omega
  rw [Nat.centralBinom, two_mul, Nat.factorization_choose' hp hbound]
  let S := Icc (k-e+1) k
  have hcard : S.card = e := by
    simp only [S, Nat.card_Icc]
    omega
  rw [← hcard]
  apply card_le_card
  intro j hj
  obtain ⟨hjlo, hjhi⟩ := mem_Icc.mp hj
  apply mem_filter.mpr
  constructor
  · apply mem_Ico.mpr
    dsimp [B]
    omega
  · have hfac : p^(k-j)*p^j = p^k := by
      rw [← pow_add]
      congr 1
      omega
    obtain ⟨a, ha⟩ := hodd.pow (n := k-j)
    have hmul : (2*a+1)*p^j = p^k := by
      simpa [ha, two_mul] using hfac
    apply aboveHalfMultiple (a := a) (pow_pos hp.pos _)
    · rwa [hmul]
    · have hlowpow : p^(k-e+1) ≤ p^j := Nat.pow_le_pow_right hp.pos hjlo
      nlinarith [hhi, hlowpow, hmul]

#print axioms complementaryCuts
#print axioms oddHalfBand
end Erdos396.IntervalCuts
