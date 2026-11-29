import Mathlib

namespace Erdos396.QuarticTransfer

/-- Row 3 on the K=20 quartic contains its incoming parameter as a factor. -/
theorem triangularRow (z : ℤ) :
    (((11+3200*z)^2-221)^2-400)-3200*3 =
      (3200*z)*(22+3200*z)*((11+3200*z)^2-321) := by ring

theorem pentagonal28 (t : ℤ) :
    ((t^2-1157)^2+71*28^2)-24*28^2*18 =
      (t-25)*(t+25)*(t^2-1689) := by ring

theorem pentagonal12 (t : ℤ) :
    ((t^2-229)^2+71*12^2)-24*12^2*18 =
      (t-1)*(t+1)*(t^2-457) := by ring

theorem inverseCoordinate (a b c f u v w : ℤ) (h : a*f-b*c=1) :
    c*(u*a*c+v*(a*f+b*c)+w*b*f) =
      a*(u*c^2+2*v*c*f+w*f^2)-v*c-w*f := by
  linear_combination -(v*c+w*f)*h

#print axioms triangularRow
#print axioms pentagonal28
#print axioms pentagonal12
#print axioms inverseCoordinate
end Erdos396.QuarticTransfer
