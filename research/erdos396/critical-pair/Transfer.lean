import Mathlib
namespace CriticalPair

theorem complement_carry {n a d r : ℕ} (hr : 0<r) (hd : 0<d)
    (hsmall : d+d < r^2) (hsum : n+d=2*a^2) (hdiv : r∣a) :
    r^2 ≤ n%r^2+n%r^2 := by
  obtain ⟨t,rfl⟩ := hdiv
  have hmod : (n+d)%r^2=0 := by
    apply Nat.mod_eq_zero_of_dvd
    refine ⟨2*t^2, ?_⟩
    rw [hsum]
    ring
  have hpos : 0<r^2 := pow_pos hr _
  have hn := Nat.mod_lt n hpos
  have hdm : d%r^2=d := Nat.mod_eq_of_lt (by omega)
  rw [Nat.add_mod, hdm] at hmod
  by_cases hl : n%r^2+d < r^2
  · rw [Nat.mod_eq_of_lt hl] at hmod
    exact False.elim ((Nat.ne_of_gt (Nat.add_pos_right _ hd)) hmod)
  · rw [Nat.mod_eq_sub_mod (by omega),Nat.mod_eq_of_lt (by omega : n%r^2+d-r^2<r^2)] at hmod
    omega

theorem absolute_slack : (4:ℚ)/200+(21:ℚ)/10/500<1/40 := by norm_num
theorem marginal_slack : (21:ℚ)/10/85<1/40 := by norm_num
theorem upper_exponent : (2*(17:ℚ)/20+1/4)*(20/39)=1 := by norm_num
#print axioms complement_carry
#print axioms absolute_slack
end CriticalPair
