import Mathlib

namespace Erdos396.OrdinaryProducts

theorem seedCongruence (j c u Q : ℤ) (D : ℕ) (h : Q ∣ u - 1) :
    Q ∣ (j + (c - j)*u^D) - c := by
  have hp : Q ∣ u^D-1 := dvd_trans h (by simpa only [one_pow] using sub_dvd_pow_sub_pow u (1 : ℤ) D)
  rw [show j+(c-j)*u^D-c=(c-j)*(u^D-1) by ring]
  exact dvd_mul_of_dvd_right hp (c-j)

theorem oldFactor (j c i u Q : ℤ) (D : ℕ) (h : Q ∣ u-1) (hold : c-i ∣ Q) :
    c-i ∣ (j+(c-j)*u^D)-i := by
  have hz := dvd_trans hold (seedCongruence j c u Q D h)
  rw [show j+(c-j)*u^D-i = (j+(c-j)*u^D-c) + (c-i) by ring]
  exact dvd_add hz (dvd_refl (c-i))

#print axioms seedCongruence
#print axioms oldFactor
end Erdos396.OrdinaryProducts
