import Mathlib

namespace PropagationMatrix

theorem normProduct (a b u v d : ℤ) :
    (a*u+d*b*v)^2 - d*(a*v+b*u)^2 = (a^2-d*b^2)*(u^2-d*v^2) := by ring

theorem directionIdentity (a b s t d : ℤ) :
    (a*s+d*b*t)^2-(s^2-d*t^2)*(a^2-d*b^2) = d*(a*t+b*s)^2 := by ring

theorem balancedFactors (a b s t d : ℚ) :
    ((2*a+s)^2-d*(-2*b+t)^2)/2-2*(a^2-d*b^2) =
      2*(a*s+d*b*t)+(s^2-d*t^2)/2 := by ring

theorem freeTrace (a b s t d w : ℤ) :
    let aa := a+s*w
    let bb := b-t*w
    let A := a^2-d*b^2
    let L := a*s+d*b*t
    let H := s^2-d*t^2
    aa*(2*aa+s)+d*bb*(-2*bb+t) = 2*A+L+(4*L+H)*w+2*H*w^2 := by
  dsimp
  ring

theorem seedMatrix :
    (-20 : ℤ)*4554854313375+91097086267501 = 1 ∧
    (-20 : ℤ)*91097086267501+409*4554854313375 = 40993688820355 ∧
    (40993688820355 : ℤ)^2+23 = 24*70020105129170771310930252 := by norm_num

#print axioms freeTrace
#print axioms seedMatrix

end PropagationMatrix
