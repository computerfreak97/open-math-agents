import Mathlib

namespace Erdos396.UniformSeeds

theorem compatibleRow (n k i u z : ℤ) (l d : ℕ) :
    (k-n+(n-i)*u^d*z^(l*d))-(k-i) =
      (n-i)*((u*z^l)^d-1) := by
  rw [pow_mul, mul_pow]
  ring

/-- A square-window translation preserves the unit cofactor at every old prime. -/
theorem shiftedRow (n k i h z M t : ℤ) (hM : M = (n-i)*h) :
    (k-n+M^2*z + t*M^2)-(k-i) = (n-i)*(M*h*(z+t)-1) := by
  rw [hM]
  ring

theorem exactPrimePower (x M v : ℤ) (e : ℕ) {p : ℤ} (hp : Prime p) (hM : p ∣ M) :
    p^e ∣ x*(M*v-1) ↔ p^e ∣ x := by
  have hunit : ¬ p ∣ M*v-1 := by
    intro h
    have h1 := dvd_sub (dvd_mul_of_dvd_left hM v) h
    rw [show M*v-(M*v-1)=1 by ring] at h1
    exact hp.not_dvd_one h1
  have hc : IsCoprime (p^e) (M*v-1) :=
    (hp.irreducible.coprime_iff_not_dvd.mpr hunit).pow_left
  exact ⟨hc.dvd_of_dvd_mul_right, fun h => dvd_mul_of_dvd_left h _⟩

#print axioms compatibleRow
#print axioms shiftedRow
#print axioms exactPrimePower
end Erdos396.UniformSeeds
