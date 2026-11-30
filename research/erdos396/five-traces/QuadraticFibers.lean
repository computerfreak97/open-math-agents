import Mathlib

namespace QuadraticFibers

theorem extreme_fibers {R : Type*} [CommRing R] (x : R) :
    (x^2-x = x*(x-1)) ∧ (x^2-x-2=(x+1)*(x-2)) ∧ (x^2-x-6=(x+2)*(x-3)) := by
  constructor
  · ring
  constructor <;> ring

theorem fifth_root_trace {R : Type*} [CommRing R] (x y : R) (h : x*y=1) :
    x^2*((x+y)^2-(x+y)-1)=x^4-x^3+x^2-x+1 := by
  linear_combination (2*x^2 + x*y - x + 1)*h

theorem tenth_root_factor {R : Type*} [CommRing R] (x : R) :
    (x+1)*(x^4-x^3+x^2-x+1)=x^5+1 := by ring

theorem nonreal_product {R : Type*} [CommRing R] (z z' w w' : R) :
    (z+z')*(w+w') = (z*w+z'*w')+(z*w'+z'*w) := by ring

theorem nonreal_sum_square {R : Type*} [CommRing R] (z z' w w' : R)
    (h : z*z'=1) (h' : w*w'=1) :
    (z+z'+w+w')^2=(2+z*w'+z'*w)*(2+z*w+z'*w') := by
  linear_combination (2-w^2-w'^2)*h + (2-z^2-z'^2)*h'

#print axioms extreme_fibers
#print axioms fifth_root_trace
#print axioms tenth_root_factor
#print axioms nonreal_product
#print axioms nonreal_sum_square
end QuadraticFibers
