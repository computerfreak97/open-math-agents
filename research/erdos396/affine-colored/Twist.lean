import Mathlib

namespace WindowAffineColour

/-- The coefficient characters cancel in the two conjugated edges. -/
theorem edge_twist {G : Type*} [CommGroup G] (a b c la lb : G) :
    a / b * ((c * lb) / (c * la)) = (a * lb) / (b * la) := by
  rw [mul_div_mul_left_eq_div, div_mul_div_comm]

/-- An additive shift ratio specifies the original local point. -/
theorem ratio_recovers {K : Type*} [Field K] {h t : K} (hh : h ≠ 0) (ht : t ≠ 0) :
    h / ((t + h) / t - 1) = t := by
  have eq1 : (t+h)/t-1 = h/t := by field_simp; ring
  rw [eq1, div_div_eq_mul_div, mul_div_cancel_left₀ _ hh]

theorem affine_shift {K : Type*} [CommRing K] (a b c d n : K) :
    c * (a*n+b) + (a*d-c*b) = a * (c*n+d) := by
  ring

end WindowAffineColour
