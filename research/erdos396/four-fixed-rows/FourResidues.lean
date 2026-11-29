import Mathlib

namespace FourFixedRows

/-- For a signed root a, the infinitesimal correction has the sign of a. -/
def bad (M x r u : ℕ) (pos : Bool) : Bool :=
  let v := if pos then (x+M-r)%M else (x+r)%M
  let z := (v*u)^2 % M
  !((M < z+z) || (z+z == M && pos) || (z == 0 && !pos))

def units (M : ℕ) : List ℕ := (List.range M).filter (fun u => Nat.gcd u M == 1)
def loss (M x r : ℕ) (pos : Bool) : ℕ := (units M).countP (fun u => bad M x r u pos)
def counts (M x : ℕ) (rs : List ℕ) : List ℕ :=
  rs.flatMap fun r => [loss M x r true, loss M x r false]

set_option maxRecDepth 3500
set_option maxHeartbeats 2500000
theorem num_units : (units 264).length = 80 ∧ (units 840).length = 192 := by decide +kernel
theorem first : counts 264 215 [17,49,61,71] = [0,32,48,0,0,16,16,0] := by decide +kernel
theorem second : counts 264 221 [23,43,65,67] = [0,32,48,0,16,0,0,16] := by decide +kernel
theorem third : counts 264 95 [29,37,59,73] = [0,32,48,0,16,0,0,16] := by decide +kernel
theorem fourth : counts 840 727 [43,83,97,113] = [32,0,0,64,0,128,64,0] := by decide +kernel
theorem fifth : counts 840 751 [19,61,89,121] = [32,0,64,0,64,0,0,128] := by decide +kernel
theorem sixth : counts 840 739 [11,31,101,109] = [0,64,32,0,64,0,0,128] := by decide +kernel

theorem row_factor (x r : ℤ) : x^2-r^2 = (x-r)*(x+r) := by ring

#print axioms num_units
#print axioms first
#print axioms fourth
#print axioms sixth
end FourFixedRows
