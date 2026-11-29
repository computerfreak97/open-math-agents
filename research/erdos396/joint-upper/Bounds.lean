import Mathlib

namespace JointUpper

theorem exponents : 36*(41:ℚ)/250<6 ∧
    3*(41:ℚ)/250<1-6*41/250+3*4/25 ∧
    (2-(4:ℚ)/25)/6=23/75 := by norm_num

theorem mass :
    1-6*(6:ℚ)/32+15*(6/32:ℚ)^2-20*(6/32:ℚ)^3=277/1024 := by norm_num

theorem first_three_bonferroni (n : ℕ) (hn : n≤6) :
    (if n=0 then (1:ℤ) else 0) ≥
      1-(n:ℤ)+(n.choose 2:ℤ)-(n.choose 3:ℤ) := by
  interval_cases n <;> decide

theorem upper_count : 35-6+1=30 ∧ 30+2=32 := by decide

#print axioms exponents
#print axioms mass
#print axioms first_three_bonferroni
#print axioms upper_count
end JointUpper
