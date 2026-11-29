import Mathlib

/-! Exact finite arithmetic for the first-moment budget. The analytic estimates are in README. -/
namespace ProductSieve

def logRatioUpper (h : ℕ) : ℚ :=
  let t : ℚ := 1/(2*(h:ℚ))
  2*t + 2*t^3/(3*(1-t^2))

def oneRow : ℚ :=
  (∑ h ∈ Finset.Ico (4:ℕ) 32, (1:ℚ)/2^(h-1)*logRatioUpper h) + 1/2^30

def margin : ℚ :=
  1 - 18*oneRow - 18*11/2^23 - 128*6/2^24 - 146/2^49

set_option maxRecDepth 100000
set_option maxHeartbeats 3000000

theorem one_row_upper : oneRow < 53187/1000000 := by decide +kernel
theorem full_margin : 425/10000 < margin := by decide +kernel

#print axioms one_row_upper
#print axioms full_margin
def logUpper (t : ℚ) : ℚ := 2*t + 2*t^3/(3*(1-t^2))

def quarterRow : ℚ :=
  (∑ h ∈ Finset.Ico (4:ℕ) 32, (1:ℚ)/2^(h-1)*logUpper (1/(2*(h:ℚ)+1))) + 1/2^30

def quarterMargin : ℚ :=
  1 - 18*quarterRow - 18*11/2^23 - 128*6/2^24 - 146/2^49

theorem quarter_row_upper : quarterRow < 47869/1000000 := by decide +kernel
theorem quarter_margin : 1382/10000 < quarterMargin := by decide +kernel
theorem extended_margin : 308/10000 < quarterMargin - 9*logUpper (3/503) :=
  by decide +kernel

#print axioms quarter_row_upper
#print axioms quarter_margin
#print axioms extended_margin
end ProductSieve
