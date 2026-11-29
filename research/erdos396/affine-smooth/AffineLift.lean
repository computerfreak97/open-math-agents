import Mathlib

namespace AffineSmooth

/-- The normalized polynomial ((1+Mx)^d-1)/M, also defined at M=0. -/
def q (M x : ℤ) : ℕ → ℤ
  | 0 => 0
  | d + 1 => q M x d + x + M*x*q M x d

theorem normalized_pow (M x : ℤ) (d : ℕ) :
    1 + M * q M x d = (1+M*x)^d := by
  induction d with
  | zero => simp [q]
  | succ d ih =>
    rw [pow_succ, ← ih]
    simp only [q]
    ring

/-- Every chord slope is d modulo M, including at the origin. -/
theorem chord (M x y : ℤ) (d : ℕ) :
    ∃ k : ℤ, q M x d - q M y d = (x-y)*((d : ℤ)+M*k) := by
  induction d with
  | zero => exact ⟨0, by simp [q]⟩
  | succ d ih =>
    obtain ⟨k,hk⟩ := ih
    refine ⟨k + x*((d : ℤ)+M*k) + q M y d, ?_⟩
    have h := eq_add_of_sub_eq hk
    simp only [q, Nat.cast_succ]
    rw [h]
    ring

theorem normalized_endpoint (a m M x : ℤ) (d : ℕ) :
    1+M*((a+m+(1+M*m)*q M x d)-a) = (1+M*m)*(1+M*x)^d := by
  rw [← normalized_pow]
  ring

theorem endpoint_chord (a m M x y : ℤ) (d : ℕ) :
    ∃ k : ℤ, (a+m+(1+M*m)*q M x d) - (a+m+(1+M*m)*q M y d) =
      (x-y)*((d : ℤ)+M*k) := by
  obtain ⟨k,h⟩ := chord M x y d
  refine ⟨k + m*((d : ℤ)+M*k), ?_⟩
  linear_combination (1+M*m)*h

/-- The local distance is preserved at every prescribed prime and precision. -/
theorem prime_power_isometry (a m M x y : ℤ) (d k : ℕ) {p : ℤ}
    (hp : Prime p) (hM : p ∣ M) (hD : ¬ p ∣ (d : ℤ)) :
    p^k ∣ (a+m+(1+M*m)*q M x d) - (a+m+(1+M*m)*q M y d) ↔ p^k ∣ x-y := by
  obtain ⟨v, hv⟩ := endpoint_chord a m M x y d
  rw [hv]
  have hunit : ¬ p ∣ (d : ℤ)+M*v := by
    intro h
    apply hD
    have ht := dvd_sub h (dvd_mul_of_dvd_left hM v)
    simpa using ht
  have hc : IsCoprime (p^k) ((d : ℤ)+M*v) :=
    (hp.irreducible.coprime_iff_not_dvd.mpr hunit).pow_left
  exact ⟨hc.dvd_of_dvd_mul_right, fun h => dvd_mul_of_dvd_left h _⟩

#print axioms prime_power_isometry
#print axioms normalized_pow
#print axioms endpoint_chord
end AffineSmooth
