import Mathlib

namespace PrescribedPair396

def endpoint (i e r K u : ℤ) : ℤ := i + u*(3*K*u+3*e-K*r)

theorem secondRow (i e r K u : ℤ) :
    endpoint i e r K u-(i+e*r) = (3*u-r)*(K*u+e) := by
  unfold endpoint
  ring

theorem discriminantGap (r e K h : ℤ) :
    r^2*((K*r-3*e)^2+12*K*h) =
      (K*r^2+6*h-3*e*r)^2+36*h*(e*r-h) := by ring

theorem highFirst (i e r K k p : ℤ) :
    endpoint i e r K (p*k) =
      3*K*k^2*p^2 + (3*e-K*r)*k*p+i := by
  unfold endpoint
  ring

theorem highSecond (i e r K k p u : ℤ) (he : 3*u-r=p*k) :
    3*endpoint i e r K u =
      K*k^2*p^2+(K*r+3*e)*k*p+3*(i+e*r) := by
  calc
    3*endpoint i e r K u =
        K*(3*u-r)^2+(K*r+3*e)*(3*u-r)+3*(i+e*r) := by
            unfold endpoint
            ring
    _ = _ := by rw [he]; ring

#print axioms secondRow
#print axioms discriminantGap

end PrescribedPair396
