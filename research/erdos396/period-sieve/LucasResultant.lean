import Mathlib

namespace PropagationPeriod

variable {R : Type*} [CommRing R]

/-- Sum of equal powers of the roots of a monic quadratic. -/
def lucas (trace norm : R) : ℕ → R
  | 0 => 2
  | 1 => trace
  | n + 2 => trace * lucas trace norm (n + 1) - norm * lucas trace norm n

theorem lucas_roots (a b : R) (n : ℕ) :
    lucas (a+b) (a*b) n = a^n + b^n := by
  induction n using Nat.twoStepInduction with
  | zero => simp [lucas]; ring
  | one => simp [lucas]
  | more n h₀ h₁ =>
    rw [lucas, h₀, h₁]
    simp only [pow_succ]
    ring

theorem lucas_squared_trace (a b : R) (n : ℕ) :
    lucas ((a+b)^2-2*(a*b)) ((a*b)^2) n = (a^n)^2 + (b^n)^2 := by
  have h₁ : (a+b)^2-2*(a*b) = a^2+b^2 := by ring
  rw [h₁, mul_pow, lucas_roots, ← pow_mul, ← pow_mul, Nat.mul_comm 2 n]
  simp only [pow_mul]

/-- A hit on a displacement whose order divides n gives the same squared Lucas value. -/
theorem displacement_resultant (a b u v : R) (n : ℕ) (huv : u*v = 1)
    (hu : u^n = 1) (hv : v^n = 1) :
    lucas ((a*u+b*v)^2-2*(a*b)) ((a*b)^2) n =
      lucas ((a+b)^2-2*(a*b)) ((a*b)^2) n := by
  have h : (a*u)*(b*v) = a*b := by calc
    (a*u)*(b*v) = (a*b)*(u*v) := by ring
    _ = _ := by rw [huv, mul_one]
  rw [← h, lucas_squared_trace, h, lucas_squared_trace]
  simp only [mul_pow, hu, hv, mul_one]

#print axioms displacement_resultant

end PropagationPeriod
