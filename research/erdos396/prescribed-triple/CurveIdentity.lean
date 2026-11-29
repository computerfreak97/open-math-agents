import Mathlib

namespace PrescribedTriple396

theorem diagonalPoint (u v z : ℚ) :
    (u*v*z)^2 = (u*v)*(u*z)*(v*z) := by ring

theorem doubleCoordinate (u v z : ℚ) :
    ((u+v+z)/2)^2-(u*v+u*z+v*z) = (z-u-v)^2/4-u*v := by ring

theorem quadraticBranch (a i t r y : ℚ) (ht : t ≠ 0)
    (hr : r^2=1+t*(i-a)) :
    (a+(y^2-1)/t)-i=(y-r)*(y+r)/t := by
  field_simp
  nlinarith [hr]

theorem phaseGap (u v t i j : ℚ) (ht : t ≠ 0)
    (h : v^2-u^2 = t*(j-i)) :
    ((u-v)^2/t)*((u+v)^2/t)=(j-i)^2 := by
  field_simp
  nlinarith [congrArg (fun x : ℚ => x^2) h]

#print axioms doubleCoordinate
#print axioms phaseGap

end PrescribedTriple396
