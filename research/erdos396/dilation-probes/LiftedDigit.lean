import Mathlib

namespace Erdos396LiftedDigit

theorem mixedSlope {p r k s d m : ℤ} (hp : p ≠ 0)
    (hr : r ^ 2 = d + p * s) (hlift : (r + p*k)^2 = d + p^2*m) :
    r*s + 2*d*k = p*(r*(m - k^2) - 2*s*k) := by
  have h : p*(s + 2*r*k) = p*(p*(m-k^2)) := by
    linear_combination hlift - hr
  have h' := mul_left_cancel₀ hp h
  linear_combination r*h' - 2*k*hr

theorem quarticExpansion (r p z d s c b : ℤ) (hr : r^2 = d+p*s) :
    ((r+p*z)^2-c)^2+b = (r^2-c)^2+b + 4*r*(d-c)*p*z
      + 4*r*s*p^2*z + (6*d-2*c)*p^2*z^2 + 6*s*p^3*z^2
      + 4*r*p^3*z^3+p^4*z^4 := by
  linear_combination (4*r*p*z+6*p^2*z^2)*hr

theorem reciprocalError (a b d k p : ℤ) (hnorm : a^2-d*b^2=k*p) :
    (k*p)^2-a^2*(a^2+d*b^2) = d*b^2*(d*b^2-3*a^2) := by
  rw [← hnorm]
  ring

#print axioms mixedSlope
#print axioms quarticExpansion
#print axioms reciprocalError

end Erdos396LiftedDigit
