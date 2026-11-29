import Mathlib

namespace Erdos396.ResidualDilations

/-- A simultaneous approximation to zero turns a deficient second cut into
an upper-half cut at all the reflected integer dilations. -/
theorem reflected_cut {a δ j D m : ℝ} (hleft : δ < a)
    (hright : a + δ < 1 / 2) (hj : 0 < j)
    (happrox : |D * a - m| < δ / j) :
    1 / 2 < (j * D - 1) * a - (j * m - 1) ∧
    (j * D - 1) * a - (j * m - 1) < 1 := by
  obtain ⟨hl, hu⟩ := abs_lt.mp happrox
  have hu' : j * (D * a - m) < δ := by
    have h := (lt_div_iff₀ hj).mp hu
    nlinarith
  have hl' : -δ < j * (D * a - m) := by
    have h : -(D * a - m) < δ / j := by linarith
    have h' := (lt_div_iff₀ hj).mp h
    nlinarith
  constructor <;> nlinarith

end Erdos396.ResidualDilations
