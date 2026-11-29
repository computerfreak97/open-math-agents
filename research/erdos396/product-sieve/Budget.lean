import Mathlib

/-! Exact finite arithmetic for the first-moment budget. The analytic estimates are in README. -/
namespace ProductSieve

def logRatioUpper (h : ℕ) : ℚ :=
  let t : ℚ := 1/(2*(h:ℚ))
  2*t + 2*t^3/(3*(1-t^2))

def oneRow : ℚ :=
  (∑ h ∈ Finset.Ico 4 32, (1:ℚ)/2^(h-1)*logRatioUpper h) + 1/2^30

def margin : ℚ :=
  1 - 18*oneRow - 18*11/2^23 - 128*6/2^24 - 146/2^49

set_option maxRecDepth 100000
set_option maxHeartbeats 3000000

theorem one_row_upper : oneRow < 53187/1000000 := by decide +kernel
theorem full_margin : 425/10000 < margin := by decide +kernel

#print axioms one_row_upper
#print axioms full_margin
end ProductSieve
