import Mathlib

namespace Erdos396.Transport

private theorem squareFibreOrdered {p t u c : ℕ} (hp : p.Prime) (htu : t ≤ u)
    (hsum : t + u < p) (ht : t^2 ≡ c [MOD p]) (hu : u^2 ≡ c [MOD p]) : t = u := by
  by_contra hne
  have hlt : t < u := by omega
  have hsq : t^2 ≤ u^2 := by gcongr
  have hd : p ∣ u^2 - t^2 := (Nat.modEq_iff_dvd' hsq).mp (ht.trans hu.symm)
  have hfactor : u^2 - t^2 = (u-t)*(t+u) := by
    obtain ⟨v,rfl⟩ := Nat.exists_eq_add_of_le htu
    simp only [Nat.add_sub_cancel_left]
    apply Nat.sub_eq_of_eq_add
    ring
  rw [hfactor] at hd
  rcases hp.dvd_mul.mp hd with h | h
  · have := Nat.le_of_dvd (by omega : 0 < u-t) h
    omega
  · have := Nat.le_of_dvd (by omega : 0 < t+u) h
    omega

/-- A prime greater than the sum of two nonnegative quadratic parameters
cannot obstruct both at the same constant square residue. -/
theorem squareFibre {p t u c : ℕ} (hp : p.Prime) (hsum : t+u < p)
    (ht : t^2 ≡ c [MOD p]) (hu : u^2 ≡ c [MOD p]) : t=u := by
  rcases le_total t u with h | h
  · exact squareFibreOrdered hp h hsum ht hu
  · exact (squareFibreOrdered hp h (by omega) hu ht).symm

#print axioms squareFibre
end Erdos396.Transport
