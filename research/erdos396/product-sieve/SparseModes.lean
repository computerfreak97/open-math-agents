import Mathlib

/- Exact identities underlying the fixed-character digit test. -/
namespace SiftedProduct

theorem second_mode_displacement (A u p h delta q : ℤ)
    (hroot : A*u = delta + p*q) :
    A*(u*(1+p*h)) - A*u = p*h*delta + p^2*(h*q) := by
  calc
    _ = p*h*(A*u) := by ring
    _ = _ := by rw [hroot]; ring

theorem powered_root_displacement (D : ℕ) (p h : ℤ) :
    ∃ q : ℤ, (1+p*h)^D = 1 + (D : ℤ)*p*h + p^2*q := by
  induction D with
  | zero => exact ⟨0, by simp⟩
  | succ D ih =>
    obtain ⟨q, hq⟩ := ih
    exact ⟨D*h^2 + q*(1+p*h), by rw [pow_succ, hq]; push_cast; ring⟩

#print axioms second_mode_displacement
#print axioms powered_root_displacement
end SiftedProduct
