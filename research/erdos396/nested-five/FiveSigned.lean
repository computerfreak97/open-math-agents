import Mathlib
namespace FiveSigned

def fails (D v B r z : ℤ) (levels : Nat) : Bool := Id.run do
  let y := v-r
  let coeffs := [4*r*(r^2-B), 6*r^2-2*B, 4*r]
  let mut acc := 0
  let mut exp := 1
  for c in coeffs.take levels do
    acc := acc + c*y^exp
    let s := (-acc*z^(exp+1))%D
    if 2*s>D || (2*s==D && c>0) || (s==0 && c<0) then return false
    exp := exp+1
  return true

def sumLoss (D reduced v B : Nat) (roots : List ℤ) (levels : Nat) : Nat :=
  roots.foldl (fun n r => n + ((List.range reduced).filter
    (fun z => (Nat.gcd z reduced == 1) && fails D v B r z levels)).length) 0

set_option maxRecDepth 10000
set_option maxHeartbeats 8000000
def roots12 : List ℤ := [17,-17,13,-13,19,-19,5,-5,1,-1]
def roots28 : List ℤ := [31,-31,39,-39,25,-25]
theorem table12 : [1,2,3].map (sumLoss 3456 216 23 229 roots12) = [264,132,84] := by decide +kernel
theorem table28 : [1,2,3].map (sumLoss 18816 1176 59 1157 roots28) = [672,336,96] := by decide +kernel
#print axioms table12
#print axioms table28
end FiveSigned
