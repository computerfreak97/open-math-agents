import Mathlib

namespace ConsecutiveFourRepair

/-- On a failure at the central branch, a convex discount can remove other counted failures. -/
theorem charged_failure (c other discount : ℝ) (hc : 1 ≤ c) (ho : 0 ≤ other)
    (hd : discount ≤ 1) : 1 ≤ c + other - discount*other := by nlinarith [mul_nonneg (sub_nonneg.mpr hd) ho]

/-- If three divisors all exceed a cube-root cutoff, they cannot fit on one linear factor. -/
theorem cannot_fit_three {p q r y : ℕ} (hp : y < p) (hq : y < q) (hr : y < r) :
    y^3 < p*q*r := by
  calc y^3 < (y+1)^3 := by nlinarith [Nat.zero_le (y^2)]
       _ = (y+1)*(y+1)*(y+1) := by ring
       _ ≤ p*q*r := by gcongr <;> omega

def bad (r : ℤ) (u : ℕ) : Bool :=
  let z := (((391-r)*u)^2 % 840)
  !((2*z>840) || (2*z==840 && r>0) || (z==0 && r<0))

def units : List ℕ := (List.range 840).filter fun u => Nat.gcd u 840 == 1

theorem counts : ([1,-1,29,-29,41,-41] : List ℤ).map (fun r => units.countP (bad r)) =
    [64,0,64,0,0,32] ∧ units.length=192 := by decide +kernel

end ConsecutiveFourRepair
