import Mathlib

/-! Finite boundary cases for the nineteen-slot quadratic trace calculation. -/
namespace NineteenSlots

def smallLucas : List Int := [-47,-18,-7,-3,-2,-1,0,1,2,3,7,18,47]

def countSlots (step left : Nat) : Nat :=
  (smallLucas.filter fun val =>
    let k : Int := left + val
    decide (0 ≤ k ∧ k ≤ 18 * (step : Int) ∧ k % (step : Int) = 0)).length

def boundaryOK (step left : Nat) : Bool :=
  let count := countSlots step left
  decide (count ≤ 9 ∧ (count = 9 ↔ step = 1 ∧ 7 ≤ left ∧ left ≤ 11))

set_option maxRecDepth 100000 in
set_option maxHeartbeats 2000000 in
theorem checkedBoundary :
    ([1,2,3,4,5,6] : List Nat).all (fun step =>
      (List.range (18 * step + 1)).all (boundaryOK step)) = true := by decide +kernel

theorem largeStepSpan {M : ℝ} (h : 7 ≤ M) :
    18*M < 2 * (7/3 : ℝ)^3 * (M-2) := by nlinarith

theorem nineGeometricSpan : (18 : ℝ) < (7/3 : ℝ)^3 + (7/3 : ℝ)^2 := by norm_num

theorem traceRatio {c a b : ℝ} (hc : 3 ≤ c) (ha : 0 < a) (hab : (7/3)*a ≤ b) :
    (7/3)*b ≤ c*b-a := by nlinarith [mul_nonneg (sub_nonneg.mpr hc) (show 0 ≤ b by linarith)]

#print axioms checkedBoundary
#print axioms largeStepSpan
#print axioms nineGeometricSpan
#print axioms traceRatio
end NineteenSlots
