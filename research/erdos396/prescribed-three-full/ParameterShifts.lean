import Mathlib

namespace PrescribedThreeRows

/-- A translated quadratic row is the product of two old signed factors at opposite shifts. -/
theorem mirrored_factors (x m r h : ℤ) :
    (x - m*h - r) * (x + m*h + r) = x^2 - (r+m*h)^2 := by ring

/-- The numerator difference for the endpoint is linear in the original parameter. -/
theorem shift_numerator (x m h : ℤ) :
    (x+m*h)^2 - x^2 = m*(2*h*x+m*h^2) := by ring

/-- At a new offset the residue-class numerator differs from the old by a multiple of m. -/
theorem residue_translation (x m r h u : ℤ) :
    ((x-(r+m*h))*u)^2-((x-r)*u)^2 = m*(h*u^2*(m*h-2*(x-r))) := by ring

/-- Translating all the added offsets preserves the chosen original three at h=0. -/
theorem offset_growth (r m h : ℤ) :
    (r+m*h)^2 - r^2 = m*(2*r*h+m*h^2) := by ring

end PrescribedThreeRows
