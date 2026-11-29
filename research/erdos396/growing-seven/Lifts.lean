import Mathlib

namespace Erdos396.SevenLifts

def octic (z : ℤ) : ℤ := ((z^2-133)^2-1232)^2+71*4096

def slope (z : ℤ) : ℤ := 8*z*(z^2-133)*((z^2-133)^2-1232)

def liftSix (z : ℤ) : ℤ := 84*z^2+149*z+25

theorem reflectedQuadratic (z : ℤ) :
    liftSix z ^ 2 - 1185 =
      (28*z^2+31*z-2)*(252*z^2+615*z+280) := by unfold liftSix; ring

theorem sixAnchors :
    liftSix 0 = 25 ∧ liftSix 4490 % 18816 = 59 ∧
    Nat.gcd (168*4490+149) 18816 = 1 := by decide

theorem rationalRoots :
    octic 11 = 15*98304 ∧ octic 13 = 3*98304 := by decide

theorem twoRoots :
    (octic 20421 / 98304) % 2048 = 18 ∧
    (octic 77883 / 98304) % 2048 = 18 ∧
    (slope 20421) % 4096 = 2048 ∧ (slope 77883) % 4096 = 2048 := by decide

theorem threeRoot :
    (octic 3 - 4*98304) % 27 = 0 ∧ (octic 3 - 4*98304) % 81 ≠ 0 ∧
    slope 3 % 3 = 0 ∧ slope 3 % 9 ≠ 0 := by decide

#print axioms reflectedQuadratic
#print axioms sixAnchors
#print axioms rationalRoots
#print axioms twoRoots
#print axioms threeRoot
end Erdos396.SevenLifts
