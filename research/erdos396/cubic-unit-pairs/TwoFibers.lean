import Mathlib

namespace TwoSplitCubicFibers

def r (x t : ℚ) := -x-(1-x)*t
def s (x t : ℚ) := x*t-1
def step (x t : ℚ) := -x*(1-x)*t*(1-t)

theorem split_identity (x t X : ℚ) :
    X*(X-r x t)*(X-s x t)-step x t =
      (X+1)*(X+(1-x)*t)*(X-x*(t-1)) := by
  unfold r s step
  ring

theorem opposite_sums (x t : ℚ) :
    (r x t + (1-x)*t = -x) ∧
    (s x t - x*(t-1) = -(1-x)) ∧
    (r x t+1 = (1-x)*(1-t)) := by
  unfold r s
  constructor
  · ring
  constructor <;> ring

theorem unique_last_root (x t v : ℚ) (hx : 1-x≠0)
    (h : r x t * v =
      (-1)*(-(1-x)*t) + (-1-(1-x)*t)*(v+(1-x))) :
    v=s x t := by
  apply (mul_left_cancel₀ hx)
  unfold r s at *
  linear_combination h

theorem sparse_control :
    ((13:ℤ)^3-589*13 = -5460) ∧ ((15:ℤ)^3-589*15 = -5460) ∧
    ((-28:ℤ)^3-589*(-28) = -5460) ∧ ((7:ℤ)^3-589*7 = -3780) ∧
    ((20:ℤ)^3-589*20 = -3780) ∧ ((-27:ℤ)^3-589*(-27) = -3780) := by
  norm_num

#print axioms split_identity
#print axioms opposite_sums
#print axioms unique_last_root
#print axioms sparse_control
end TwoSplitCubicFibers
