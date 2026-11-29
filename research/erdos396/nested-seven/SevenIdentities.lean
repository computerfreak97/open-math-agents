import Mathlib
namespace SevenIdentities

theorem two_fibers (z : ℤ) :
    (z^2-133)^2-16*33 = (z^2+2*z-131)*(z^2-2*z-131) ∧
    (z^2-133)^2-16*129 = (z^2+4*z-125)*(z^2-4*z-125) := by
  constructor <;> ring

def oct (z : ℤ) : ℤ := ((z^2-133)^2-1232)^2+71*4096

theorem row_ten (z : ℤ) : oct z-98304*10 =
  (z^2-4*z-125)*(z^2+4*z-125)*(z^2-153)*(z^2-113) := by
  unfold oct
  ring

def coeffs (r : ℤ) : List ℤ :=
  -- Ascending Taylor coefficients of oct(r+y)-oct(r) through degree seven.
  [8*r^7-3192*r^5+414680*r^3-17510248*r,
   28*r^6-7980*r^4+622020*r^2-8755124,
   56*r^5-10640*r^3+414680*r,
   70*r^4-7980*r^2+103670,
   56*r^3-3192*r,
   28*r^2-532,
   8*r]

def fails (v r z : ℤ) (levels : Nat) : Bool := Id.run do
  let mut acc := 0
  let mut exp := 1
  for c in (coeffs r).take levels do
    acc := acc+c*(v-r)^exp
    let h := (-acc*z^(exp+1))%98304
    if 2*h>98304 || (2*h==98304 && c>0) || (h==0 && c<0) then return false
    exp := exp+1
  return true

def loss (v : ℤ) (levels : Nat) : Nat :=
  ([11,-11,13,-13] : List ℤ).foldl (fun n r => n + ((List.range 384).filter
    (fun z => Nat.gcd z 384 == 1 && fails v r z levels)).length) 0

set_option maxRecDepth 10000
set_option maxHeartbeats 12000000
theorem table69 : [1,2,3].map (loss 69) = [128,64,0] := by decide +kernel
theorem table123 : [1,2,3].map (loss 123) = [384,192,0] := by decide +kernel
#print axioms two_fibers
#print axioms table69
#print axioms table123
end SevenIdentities
