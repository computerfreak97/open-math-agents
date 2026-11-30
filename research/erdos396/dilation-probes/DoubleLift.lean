import Mathlib

namespace Erdos396.CurioDoubleLift

theorem four_factors {d h u v x y : ℚ}
    (hx : x^2 = u^2 + 2*u*h + d) (hy : y^2 = v^2 + 2*v*h + d) :
    (v-u+x+y)*(v-u+x-y)*(v-u-x+y)*(v-u-x-y)
      = 4*(u-v)^2*(h^2-d) := by
  linear_combination (x^2 + (u^2 + 2*u*h + d) - 2*y^2 - 2*(v-u)^2)*hx
    + (y^2 + (v^2 + 2*v*h + d) - 2*(u^2 + 2*u*h + d) - 2*(v-u)^2)*hy

theorem second_point :
    (618113388:ℚ)^2=73*((8027:ℚ)^2-5813^2)^2+144*8027^2*5813^2 := by
  norm_num

theorem rational_lift (r u s : ℚ) (hu : u ≠ 0)
    (h : u^2*r^2*(r^2-1) + 24*u*r^2 = 73*(r^2-1)) :
    let t := 6 + (u^2*(s^2-1)-73)/(2*u)
    (u*r*s)^2 = (u*r^2)^2+2*(u*r^2)*(t+6)+73 := by
  dsimp
  field_simp [hu]
  linear_combination -h

#print axioms four_factors
#print axioms second_point
#print axioms rational_lift

end Erdos396.CurioDoubleLift
