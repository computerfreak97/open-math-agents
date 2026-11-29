import Mathlib

/-! A sufficient second-position Kummer test and three exact signed remainder criteria. -/
namespace LinkedPell

theorem second_cut {p N : ℕ} (hp : Nat.Prime p)
    (h : p^2 ≤ N % p^2 + N % p^2) : p ∣ N.centralBinom := by
  let bound := Nat.log p (N+N) + 3
  have hh : 0 < N.centralBinom.factorization p := by
    rw [Nat.centralBinom_eq_two_mul_choose, two_mul,
      Nat.factorization_choose' (n := N) (k := N) hp
        (show Nat.log p (N+N) < bound by dsimp [bound]; omega)]
    exact Finset.card_pos.mpr ⟨2, Finset.mem_filter.mpr
      ⟨Finset.mem_Ico.mpr ⟨by decide, by dsimp [bound]; omega⟩, h⟩⟩
  exact hp.dvd_iff_one_le_factorization (Nat.centralBinom_ne_zero N) |>.mpr hh

theorem cut_of_strip {m N p : ℕ} (hp : Nat.Prime p)
    (lo : (2*m+1)*p^2 ≤ 2*N) (hi : 2*N < 2*((m+1)*p^2)) : p ∣ N.centralBinom := by
  apply second_cut hp
  have hp' : 0 < p^2 := pow_pos hp.pos _
  rw [Nat.add_mul] at hi
  rw [Nat.add_mul,Nat.mul_assoc] at lo
  have hd : N / p^2 = m := Nat.div_eq_of_lt_le (by omega) (by rw [Nat.add_mul]; omega)
  have he := Nat.mod_add_div N (p^2)
  rw [hd,Nat.mul_comm (p^2) m] at he
  omega

theorem below_whole {m p N e : ℕ} (hp : Nat.Prime p)
    (he : 0 < e) (hs : 2*e ≤ p^2) (h : N+e = (m+1)*p^2) : p ∣ N.centralBinom := by
  apply cut_of_strip (m := m) hp
  · rw [Nat.add_mul,Nat.mul_assoc]
    rw [Nat.add_mul] at h
    omega
  · omega

theorem above_half {m p N e : ℕ} (hp : Nat.Prime p)
    (hs : e < p^2) (h : 2*N = (2*m+1)*p^2+e) : p ∣ N.centralBinom := by
  apply cut_of_strip (m := m) hp
  · omega
  · rw [Nat.add_mul,Nat.mul_assoc] at h
    rw [Nat.add_mul]
    omega

theorem below_twothirds {m p N e : ℕ} (hp : Nat.Prime p)
    (hs : 2*e ≤ p^2) (h : 3*N+e = (3*m+2)*p^2) : p ∣ N.centralBinom := by
  apply cut_of_strip (m := m) hp
  · rw [Nat.add_mul,Nat.mul_assoc] at h ⊢
    omega
  · rw [Nat.add_mul,Nat.mul_assoc] at h
    rw [Nat.add_mul]
    have hp' : 0 < p^2 := pow_pos hp.pos _
    omega

theorem salofe_pentagonal : 24*70020105129170771310930252-23 =
    (40993688820355:ℕ)^2 := by decide +kernel

theorem salofe_bottom : 70020105129170771310930252-18 =
    (15579892918807067794:ℕ)*4494261 := by decide +kernel

theorem salofe_pell : (40993688820355:ℤ)^2-3*(4*15579892918807067794-31159785837609641327)^2 =
    409-3*31159785837609641327^2 := by decide +kernel

#print axioms second_cut
#print axioms cut_of_strip
#print axioms below_whole
#print axioms above_half
#print axioms below_twothirds
#print axioms salofe_pell
end LinkedPell
