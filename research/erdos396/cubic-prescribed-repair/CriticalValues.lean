import Mathlib

namespace CubicCriticalValues

theorem discriminant_identity (r s : ℚ) :
    ((r-s)*(2*r+s)*(r+2*s))^2 =
      4*(r^2+r*s+s^2)^3-27*(r*s*(r+s))^2 := by ring

theorem critical_product (P D τ i h : ℚ) (hh : h^2*D^2=4*P^3) :
    27*(4*P^3-D^2*(τ+i)^2) = -27*D^2*((-τ+h)-i)*((-τ-h)-i) := by
  linear_combination 27 * hh.symm

theorem normalized_shape (P D : ℚ) (hP : P ≠ 0) (hD : D ≠ 0) :
    let K := 4*P^3/D^2
    P/(D/P)^2 = K/4 ∧ D/(D/P)^3 = K/4 := by
  dsimp
  constructor <;> field_simp

theorem two_poles (k H : ℚ) (hH : 2 ≤ H) :
    (k/2-2)*H ≤ (k/2-1)*H-2 := by linarith

theorem one_pole (k n b : ℚ) (hn : 2 ≤ n) (hb : 2 ≤ b) :
    (k/2-2)*n ≤ (k/2-1)*n+b/2-2 := by linarith

theorem primitive_collision (r s c : ℤ) :
    c^2 ∣ (c*r)^2+(c*r)*(c*s)+(c*s)^2 ∧
    c^3 ∣ (c*r)*(c*s)*(c*r+c*s) := by
  constructor
  · exact ⟨r^2+r*s+s^2, by ring⟩
  · exact ⟨r*s*(r+s), by ring⟩

#print axioms discriminant_identity
#print axioms critical_product
#print axioms normalized_shape
#print axioms two_poles
#print axioms one_pole
#print axioms primitive_collision
end CubicCriticalValues
