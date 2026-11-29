import Mathlib

/-! The rank-one trace product and its specialization at any integral initial trace. -/
namespace FiveTraces

theorem five_product {R : Type*} [CommRing R] (x y d : R)
    (norm : x^2-d*y^2=4) :
    (x-2)*(x-1)*x*(x+1)*(x+2) = d*(x*y)*((x^2-1)*y) := by
  linear_combination (x^3-x)*norm

theorem fifth_difference {R : Type*} [CommRing R] (x : R) :
    x^5-5*x^3+5*x-x=(x-2)*(x-1)*x*(x+1)*(x+2) := by ring

theorem seed_specialization (c j : ℤ) :
    let a := c-j
    a+j=c ∧ (a^2-(a^2-4)*1^2=4) := by
  dsimp
  constructor <;> ring

theorem doubled_trace (x y d : ℤ) (norm : x^2-d*y^2=4) :
    (x^2-2)^2-d*(x*y)^2=4 := by
  linear_combination x^2*norm

theorem triple_trace (x y d : ℤ) (norm : x^2-d*y^2=4) :
    (x^3-3*x)^2-d*((x^2-1)*y)^2=4 := by
  linear_combination (x^2-1)^2*norm

#print axioms five_product
#print axioms fifth_difference
#print axioms seed_specialization
#print axioms doubled_trace
#print axioms triple_trace
end FiveTraces
