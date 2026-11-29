import Mathlib

namespace Erdos396.PentagonalThird

/-- The square residues leave a gap of eight below the half boundary. -/
theorem thirdCut {p q n : ℕ} (hp : 0 < p) (hodd : p % 2 = 1)
    (hsq : q^2 % 24 = 4)
    (hn : 24*n = p^2*q^2 + 2*p*q + 72)
    (he : 2*p*q+72 < 8*p^2) :
    (p^3 ≤ n % p^3 + n % p^3) ↔ 12*p ≤ q^2 % (24*p) := by
  let r := q^2 % (24*p)
  let d := q^2 / (24*p)
  change _ ↔ 12*p ≤ r
  have hd : q^2 = r + 24*(p*d) := by
    simpa [r,d,Nat.mul_assoc] using (Nat.mod_add_div (q^2) (24*p)).symm
  have hr24 : r % 24 = 4 := by omega
  have hrlt : r < 24*p := Nat.mod_lt _ (by omega)
  have hroom : r+8 ≤ 24*p := by omega
  have hshape : 24*n = 24*(p^3*d) + p^2*r + (2*p*q+72) := by
    calc
      24*n = p^2*(r+24*(p*d))+2*p*q+72 := by rw [← hd, hn]
      _ = _ := by ring
  have hb1 : p^3*d ≤ n := by omega
  have hb2 : n < p^3*d + p^3 := by
    nlinarith only [hshape,he,Nat.mul_le_mul_left (p^2) hroom]
  have hrem : n % p^3 = n - p^3*d := by
    conv_lhs => rw [show n = n-p^3*d+d*p^3 by rw [Nat.mul_comm d]; omega]
    simp [Nat.add_mod, Nat.mod_eq_of_lt (show n-p^3*d < p^3 by omega)]
  have hh : 24*(n % p^3) = p^2*r+(2*p*q+72) := by omega
  constructor
  · intro hc
    by_contra! h
    have gap : r+8 ≤ 12*p := by omega
    nlinarith only [hc,hh,he,Nat.mul_le_mul_left (p^2) gap]
  · intro h
    nlinarith only [hh,Nat.mul_le_mul_left (p^2) h,
      Nat.zero_le (2*p*q+72)]

/-- The second cut is below its half boundary on this branch. -/
theorem secondCut {p q n : ℕ} (_hp : 0 < p) (hsq : q^2 % 24 = 4)
    (hn : 24*n = p^2*q^2 + 2*p*q + 72)
    (he : 2*p*q+72 < 8*p^2) :
    n % p^2 + n % p^2 < p^2 := by
  let d := q^2 / 24
  have hd : q^2 = 4 + 24*d := by
    have hm := (Nat.mod_add_div (q^2) 24).symm
    rw [hsq] at hm
    exact hm
  have hshape : 24*n = 24*(p^2*d)+4*p^2+(2*p*q+72) := by
    calc
      24*n = p^2*(4+24*d)+2*p*q+72 := by rw [← hd, hn]
      _ = _ := by ring
  have h1 : p^2*d ≤ n := by omega
  have h2 : 2*n < 2*(p^2*d)+p^2 := by omega
  have hrem : n % p^2 = n-p^2*d := by
    conv_lhs => rw [show n = n-p^2*d+d*p^2 by rw [Nat.mul_comm d]; omega]
    simp [Nat.add_mod, Nat.mod_eq_of_lt (show n-p^2*d < p^2 by omega)]
  omega

/-- Absence of fourth and higher cuts bounds the Taylor error. -/
theorem errorBounds {p q n : ℕ} (hp : 11 ≤ p)
    (hn : 24*n = p^2*q^2 + 2*p*q + 72) (htop : 2*n < p^4) :
    2*p*q+72 < 8*p^2 := by
  have hsmall : 2*(p*q+1) < 7*p^2 := by
    by_contra! h
    nlinarith only [Nat.mul_self_le_mul_self h,hn,htop,Nat.zero_le (p^4)]
  have h121 : 121 ≤ p^2 := by nlinarith only [Nat.mul_self_le_mul_self hp]
  nlinarith only [hsmall,h121]

/-- For zero first and second carries only the square test can pay the row. -/
theorem primeSupply {p q n : ℕ} (hprime : p.Prime) (hp : 11 ≤ p)
    (hodd : p % 2 = 1) (hsq : q^2 % 24 = 4) (hrow : n%p = 3)
    (hn : 24*n = p^2*q^2 + 2*p*q + 72) (htop : 2*n < p^4) :
    n.centralBinom.factorization p =
      if 12*p ≤ q^2 % (24*p) then 1 else 0 := by
  have he := errorBounds hp hn htop
  have hfirst : ¬ p ≤ n%p + n%p := by omega
  have hsecond := Nat.not_le.mpr (secondCut hprime.pos hsq hn he)
  have hthird := thirdCut hprime.pos hodd hsq hn he
  have hN : n+n ≠ 0 := by omega
  have hlog : Nat.log p (n+n) < 4 :=
    (Nat.log_lt_iff_lt_pow hprime.one_lt hN).mpr (by omega)
  rw [Nat.centralBinom, two_mul, Nat.factorization_choose' hprime hlog,
    show Finset.Ico 1 4 = {1,2,3} by decide]
  by_cases h : 12*p ≤ q^2 % (24*p)
  · have h3 := hthird.mpr h
    simp only [Finset.filter_insert, pow_one, if_neg hfirst, if_neg hsecond, if_pos h]
    simp [Finset.filter_singleton, h3]
  · have h3 := fun hc => h (hthird.mp hc)
    simp only [Finset.filter_insert, pow_one, if_neg hfirst, if_neg hsecond, if_neg h]
    simp [Finset.filter_singleton]
    omega

#print axioms thirdCut
#print axioms secondCut
#print axioms errorBounds
#print axioms primeSupply
end Erdos396.PentagonalThird
