import Mathlib

namespace Erdos396.PentagonalThird

/-- A successful third cut survives an independently shifted square of radius p²/2. -/
theorem thirdCutMargin {p q n radius : ℕ} (hp : 0 < p) (hodd : p % 2 = 1)
    (hsq : q^2 % 24 = 4) (hn : 24*n = p^2*q^2 + 2*p*q+72)
    (he : 2*p*q+72 < 8*p^2) (hcarry : 12*p ≤ q^2 % (24*p))
    (hsize : 2*radius ≤ p^2) :
    p^3+2*radius ≤ 2*(n % p^3) ∧ n % p^3 + radius < p^3 := by
  let r := q^2 % (24*p)
  let d := q^2 / (24*p)
  change 12*p ≤ r at hcarry
  have hd : q^2 = r+24*(p*d) := by
    simpa [r,d,Nat.mul_assoc] using (Nat.mod_add_div (q^2) (24*p)).symm
  have hr24 : r%24=4 := by omega
  have hrlt : r<24*p := Nat.mod_lt _ (by omega)
  have hlow : 12*p+16 ≤ r := by omega
  have hhigh : r+20 ≤ 24*p := by omega
  have hs : 24*n = 24*(p^3*d) + p^2*r + (2*p*q+72) := by
    calc
      24*n = p^2*(r+24*(p*d))+2*p*q+72 := by rw [← hd, hn]
      _ = _ := by ring
  have hb : p^3*d ≤ n := by omega
  have ht : n < p^3*d+p^3 := by
    nlinarith only [hs,he,Nat.mul_le_mul_left (p^2) hhigh]
  have hr : n % p^3 = n-p^3*d := by
    conv_lhs => rw [show n=n-p^3*d+d*p^3 by rw [Nat.mul_comm d]; omega]
    simp [Nat.add_mod, Nat.mod_eq_of_lt (show n-p^3*d<p^3 by omega)]
  have hh : 24*(n % p^3)=p^2*r+(2*p*q+72) := by omega
  constructor
  · nlinarith only [hh,hsize,Nat.mul_le_mul_left (p^2) hlow,Nat.zero_le (2*p*q+72)]
  · nlinarith only [hh,hsize,he,Nat.mul_le_mul_left (p^2) hhigh]

#print axioms thirdCutMargin
end Erdos396.PentagonalThird
