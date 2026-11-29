import Mathlib.Data.Nat.Prime.Basic

/-! Two different primes in a factor bound all of its prime-power divisors. -/
namespace OMA.Erdos396.TwoPrimeBounds

theorem limit_prime_power {N T p q r v : ℕ} (hN : 0<N)
    (hp : p.Prime) (hq : q.Prime) (hr : r.Prime) (hd : q≠r)
    (htq : T≤q) (htr : T≤r) (hqd : q∣N) (hrd : r∣N) (hpd : p^v∣N) :
    T*p^v≤N := by
  have bound {s : ℕ} (hs : s.Prime) (hps : p≠s) (hts : T≤s) (hsd : s∣N) :
      T*p^v≤N := by
    have hc := ((Nat.coprime_primes hp hs).mpr hps).pow_left v
    have h := Nat.le_of_dvd hN (hc.mul_dvd_of_dvd_of_dvd hpd hsd)
    rw [Nat.mul_comm] at h
    exact (Nat.mul_le_mul_right _ hts).trans h
  by_cases h : p=q
  · subst p
    exact bound hr hd htr hrd
  · exact bound hq h htq hqd

#print axioms limit_prime_power
end OMA.Erdos396.TwoPrimeBounds
