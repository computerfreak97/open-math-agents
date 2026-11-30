import Mathlib

namespace BremnerOrbit

theorem factor {R : Type*} [CommRing R] (a b d i x y z : R)
    (hxy : x^2-d*y^2=1) (hz : z^2=b^2-4*d*i*(a-i)) :
    4*i*(y*(b*x-a*d*y)-i)=((b+z)*y-2*i*x)*(2*i*x-(b-z)*y) := by
  linear_combination (4*i^2)*hxy - y^2*hz

theorem unitSeed : (110385939091 : ℤ)^2-570570*146136698^2 = 1 := by norm_num

theorem eightSquares :
    ([5689,4321,3089,2231,2231,3089,4321,5689] : List ℤ).zipIdx.all
      (fun (z,i) => decide (z^2=5689^2-4*570570*(i:ℤ)*(7-(i:ℤ)))) = true := by decide +kernel

#print axioms factor
#print axioms unitSeed
#print axioms eightSquares
end BremnerOrbit
