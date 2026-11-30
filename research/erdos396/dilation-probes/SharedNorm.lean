import Mathlib

namespace Erdos396.SharedNorm

/-- Opposite square cuts with two small residues force a bounded nonzero norm. -/
theorem normBound {p s d A B h u : ℤ} (hh : 0 < h)
    (hsize : B^2 < A^2*d) (hs : s^2 - d = p*h)
    (hu : p ∣ u-A*s*h) (hlo : -(B*h) ≤ u) (hhi : u ≤ B*h) :
    p ≤ A^2*d*h^2 := by
  have hprod := mul_nonneg (sub_nonneg.mpr hhi) (show 0 ≤ B*h+u by linarith)
  have hpos : 0 < A^2*d*h^2-u^2 := by
    nlinarith only [hprod,mul_pos (sub_pos.mpr hsize) (sq_pos_of_pos hh)]
  obtain ⟨v,hv⟩ := hu
  have hdiv : p ∣ A^2*d*h^2-u^2 := by
    use -(A^2*h^3+2*A*s*h*v+p*v^2)
    rw [show d = s^2-p*h by linarith, show u=A*s*h+p*v by linarith]
    ring
  have := Int.le_of_dvd hpos hdiv
  nlinarith only [this,sq_nonneg u]

/-- Convert small complementary residue quotients into the signed norm inequality. -/
theorem pairedBound {p s d a h D k l : ℤ} (hh : 0 < h) (ha : 0 < a)
    (hd : a^2 < d) (hD : 0 < D) (hk : 0 ≤ k) (hl : 0 ≤ l)
    (hSum : D*(k+l)=8*a^2*h) (hcong : p ∣ D*k-4*a^2*h-4*a*s*h)
    (hs : s^2-d=p*h) : p^3 ≤ 16*a^2*d*(s^2-d)^2 := by
  have hx := normBound (p:=p) (s:=s) (d:=d) (A:=4*a) (B:=4*a^2)
    (h:=h) (u:=D*k-4*a^2*h) hh
    (by nlinarith only [mul_pos (sub_pos.mpr hd) (sq_pos_of_pos ha)])
    hs (by simpa only [mul_assoc] using hcong)
    (by nlinarith only [mul_nonneg (le_of_lt hD) hk])
    (by nlinarith only [hSum,mul_nonneg (le_of_lt hD) hl])
  rw [hs]
  nlinarith only [mul_nonneg (sub_nonneg.mpr hx) (sq_nonneg p)]

#print axioms normBound
#print axioms pairedBound
end Erdos396.SharedNorm
