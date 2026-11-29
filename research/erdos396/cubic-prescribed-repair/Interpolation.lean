import Mathlib

namespace CubicFiberInterpolation

/-- The section has square equivalent to minus three times a square. -/
theorem anti_section (t d e : ℚ) :
    (-3*t^2)*(-3*t^2-3*d*(2*t+d))*(-3*t^2-3*e*(2*t+e)) =
      -3*(3*t*(t+d)*(t+e))^2 := by ring

/-- The three rational branch lines are precisely those in the Weierstrass discriminant. -/
theorem difference (t d e : ℚ) :
    3*e*(2*t+e)-3*d*(2*t+d)=3*(e-d)*(2*t+d+e) := by ring

theorem square_to_section (x y z t d e : ℚ) (hy : y^2=x^2-3*d*(2*t+d))
    (hz : z^2=x^2-3*e*(2*t+e)) :
    (x*y*z)^2=x^2*(x^2-3*d*(2*t+d))*(x^2-3*e*(2*t+e)) := by
  rw [← hy, ← hz]
  ring

theorem middle_curve (x u : ℚ) :
    x*(x+3*(u-1))*(x-3*(u+1))=x^3-6*x^2+9*(1-u^2)*x := by ring

/-- Simultaneous discriminants in the static double-amplitude test. -/
theorem double_curve (q a b : ℚ) (ha : a^2=4-27*q^2) (hb : b^2=4-108*q^2) :
    (27*q*a*b/2)^2=(81*q^2)*(81*q^2-3)*(81*q^2-12) := by
  calc (27*q*a*b/2)^2=(729/4)*q^2*a^2*b^2 := by ring
       _=(81*q^2)*(81*q^2-3)*(81*q^2-12) := by rw [ha,hb]; ring

end CubicFiberInterpolation
