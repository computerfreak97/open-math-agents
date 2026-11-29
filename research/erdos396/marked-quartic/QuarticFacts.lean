import Mathlib

namespace QuarticMovingMarks

def num (t : ℤ) : ℤ := (t^2 - 77)^2 + 1136

theorem row8 (t : ℤ) :
    num t - 384 * 8 = (t-11)*(t+11)*(t^2-33) := by unfold num; ring

theorem row10 (t : ℤ) :
    num t - 384 * 10 = (t-5)*(t+5)*(t^2-129) := by unfold num; ring

theorem taylor (t v : ℤ) :
    num (t+v) = num t + 4*t*(t^2-77)*v + (6*t^2-154)*v^2 + 4*t*v^3 + v^4 := by
  unfold num
  ring

theorem centeredSecond (t : ℤ) :
    6*t^2-154 = 6*(t^2-33)+44 ∧ 6*t^2-154 = 6*(t^2-129)+620 := by
  constructor <;> ring

def signed (a : ℤ) : Bool := (List.range 24).all fun u =>
  let r : ℤ := ((11-a)*(u:ℤ))^2 % 24
  decide (Nat.gcd u 24 ≠ 1 ∨ 2*r > 24 ∨ (2*r=24 ∧ a>0) ∨ (r=0 ∧ a<0))

theorem signedCenteredClasses :
    ([-1,5,-5,7,17,19] : List ℤ).map signed = List.replicate 6 true ∧
    ([-11,13] : List ℤ).map signed = List.replicate 2 false := by decide

def tailCount (n r : ℕ) : ℕ :=
  ((List.range (n+1)).filter fun j => r ≤ j).foldl (fun v j => v + n.choose j) 0

def oppositeCount (n r : ℕ) : ℕ :=
  (List.range 4).foldl (fun v j =>
    v + (3:ℕ).choose j * tailCount n (r-j) * tailCount n (r-(3-j))) 0

theorem sevenLevelCounts :
    (List.range 4).map (fun j => oppositeCount 4 (3+j)) = [1150,360,30,0] ∧
      (tailCount 6 6)^2 = 1 := by decide

theorem eightLevelCounts : oppositeCount 5 6 = 36 ∧ (tailCount 7 7)^2 = 1 := by decide

end QuarticMovingMarks

#print axioms QuarticMovingMarks.sevenLevelCounts
#print axioms QuarticMovingMarks.eightLevelCounts
#print axioms QuarticMovingMarks.signedCenteredClasses
