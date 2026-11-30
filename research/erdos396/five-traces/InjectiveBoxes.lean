import Mathlib

namespace InjectiveBoxes

theorem trace_gap {u v : ℝ} (hu : 2 ≤ u) (hv : 4 ≤ v) :
    2 * (u + u⁻¹) < u * v + (u * v)⁻¹ := by
  have hpos : 0 < u := by linarith
  have hi : 0 ≤ u⁻¹ := inv_nonneg.mpr hpos.le
  have hcancel : u * u⁻¹ = 1 := mul_inv_cancel₀ hpos.ne'
  have hi_le : u⁻¹ ≤ 1 := by nlinarith [mul_nonneg (show 0 ≤ u-1 by linarith) hi]
  have huv : 0 ≤ (u*v)⁻¹ := inv_nonneg.mpr (mul_nonneg hpos.le (by linarith))
  nlinarith [mul_nonneg hpos.le (show 0 ≤ v-4 by linarith)]

theorem translated_box {x x' X c : ℝ} (hlo : X ≤ x) (hhi : x' ≤ 2*X)
    (hc : 0 ≤ c) : x' + c ≤ 2 * (x + c) := by linarith

#print axioms trace_gap
#print axioms translated_box
end InjectiveBoxes
