import Mathlib

/-! Prime certificates for the two adjacent rows of Salofe's 18-term witness.
The Lucas test is applied in Mathlib's ZMod with reduce_mod_char. -/
namespace SalofeNeighbors
set_option maxHeartbeats 1600000
set_option maxRecDepth 100000

private theorem prime2 : Nat.Prime 2 := by norm_num

private theorem prime37 : Nat.Prime 37 := by norm_num

private theorem prime2267 : Nat.Prime 2267 := by norm_num

private theorem prime59197 : Nat.Prime 59197 := by norm_num

private theorem prime3 : Nat.Prime 3 := by norm_num

private theorem prime47 : Nat.Prime 47 := by norm_num

private theorem prime137 : Nat.Prime 137 := by norm_num

private theorem prime1815799 : Nat.Prime 1815799 := by
  refine lucas_primality 1815799 (6 : ZMod 1815799) ?_ ?_
  · reduce_mod_char <;> decide
  · intro q hq hd
    have he : 1815799 - 1 = 2^1 * 3^1 * 47^2 * 137^1 := by decide +kernel
    rw [he] at hd
    simp only [hq.dvd_mul, or_assoc] at hd
    rcases hd with h | h | h | h
    · obtain rfl := (Nat.prime_dvd_prime_iff_eq hq prime2).mp (hq.dvd_of_dvd_pow h)
      norm_num1 <;> reduce_mod_char <;> decide
    · obtain rfl := (Nat.prime_dvd_prime_iff_eq hq prime3).mp (hq.dvd_of_dvd_pow h)
      norm_num1 <;> reduce_mod_char <;> decide
    · obtain rfl := (Nat.prime_dvd_prime_iff_eq hq prime47).mp (hq.dvd_of_dvd_pow h)
      norm_num1 <;> reduce_mod_char <;> decide
    · obtain rfl := (Nat.prime_dvd_prime_iff_eq hq prime137).mp (hq.dvd_of_dvd_pow h)
      norm_num1 <;> reduce_mod_char <;> decide

private theorem prime32684383 : Nat.Prime 32684383 := by
  refine lucas_primality 32684383 (5 : ZMod 32684383) ?_ ?_
  · reduce_mod_char <;> decide
  · intro q hq hd
    have he : 32684383 - 1 = 2^1 * 3^2 * 1815799^1 := by decide +kernel
    rw [he] at hd
    simp only [hq.dvd_mul, or_assoc] at hd
    rcases hd with h | h | h
    · obtain rfl := (Nat.prime_dvd_prime_iff_eq hq prime2).mp (hq.dvd_of_dvd_pow h)
      norm_num1 <;> reduce_mod_char <;> decide
    · obtain rfl := (Nat.prime_dvd_prime_iff_eq hq prime3).mp (hq.dvd_of_dvd_pow h)
      norm_num1 <;> reduce_mod_char <;> decide
    · obtain rfl := (Nat.prime_dvd_prime_iff_eq hq prime1815799).mp (hq.dvd_of_dvd_pow h)
      norm_num1 <;> reduce_mod_char <;> decide

private theorem prime196106299 : Nat.Prime 196106299 := by
  refine lucas_primality 196106299 (3 : ZMod 196106299) ?_ ?_
  · reduce_mod_char <;> decide
  · intro q hq hd
    have he : 196106299 - 1 = 2^1 * 3^1 * 32684383^1 := by decide +kernel
    rw [he] at hd
    simp only [hq.dvd_mul, or_assoc] at hd
    rcases hd with h | h | h
    · obtain rfl := (Nat.prime_dvd_prime_iff_eq hq prime2).mp (hq.dvd_of_dvd_pow h)
      norm_num1 <;> reduce_mod_char <;> decide
    · obtain rfl := (Nat.prime_dvd_prime_iff_eq hq prime3).mp (hq.dvd_of_dvd_pow h)
      norm_num1 <;> reduce_mod_char <;> decide
    · obtain rfl := (Nat.prime_dvd_prime_iff_eq hq prime32684383).mp (hq.dvd_of_dvd_pow h)
      norm_num1 <;> reduce_mod_char <;> decide

private theorem prime7789946459403533897 : Nat.Prime 7789946459403533897 := by
  refine lucas_primality 7789946459403533897 (3 : ZMod 7789946459403533897) ?_ ?_
  · reduce_mod_char <;> decide
  · intro q hq hd
    have he : 7789946459403533897 - 1 = 2^3 * 37^1 * 2267^1 * 59197^1 * 196106299^1 := by decide +kernel
    rw [he] at hd
    simp only [hq.dvd_mul, or_assoc] at hd
    rcases hd with h | h | h | h | h
    · obtain rfl := (Nat.prime_dvd_prime_iff_eq hq prime2).mp (hq.dvd_of_dvd_pow h)
      norm_num1 <;> reduce_mod_char <;> decide
    · obtain rfl := (Nat.prime_dvd_prime_iff_eq hq prime37).mp (hq.dvd_of_dvd_pow h)
      norm_num1 <;> reduce_mod_char <;> decide
    · obtain rfl := (Nat.prime_dvd_prime_iff_eq hq prime2267).mp (hq.dvd_of_dvd_pow h)
      norm_num1 <;> reduce_mod_char <;> decide
    · obtain rfl := (Nat.prime_dvd_prime_iff_eq hq prime59197).mp (hq.dvd_of_dvd_pow h)
      norm_num1 <;> reduce_mod_char <;> decide
    · obtain rfl := (Nat.prime_dvd_prime_iff_eq hq prime196106299).mp (hq.dvd_of_dvd_pow h)
      norm_num1 <;> reduce_mod_char <;> decide

private theorem prime7 : Nat.Prime 7 := by norm_num

private theorem prime19 : Nat.Prime 19 := by norm_num

private theorem prime7193 : Nat.Prime 7193 := by norm_num

private theorem prime227 : Nat.Prime 227 := by norm_num

private theorem prime397 : Nat.Prime 397 := by norm_num

private theorem prime180239 : Nat.Prime 180239 := by
  refine lucas_primality 180239 (11 : ZMod 180239) ?_ ?_
  · reduce_mod_char <;> decide
  · intro q hq hd
    have he : 180239 - 1 = 2^1 * 227^1 * 397^1 := by decide +kernel
    rw [he] at hd
    simp only [hq.dvd_mul, or_assoc] at hd
    rcases hd with h | h | h
    · obtain rfl := (Nat.prime_dvd_prime_iff_eq hq prime2).mp (hq.dvd_of_dvd_pow h)
      norm_num1 <;> reduce_mod_char <;> decide
    · obtain rfl := (Nat.prime_dvd_prime_iff_eq hq prime227).mp (hq.dvd_of_dvd_pow h)
      norm_num1 <;> reduce_mod_char <;> decide
    · obtain rfl := (Nat.prime_dvd_prime_iff_eq hq prime397).mp (hq.dvd_of_dvd_pow h)
      norm_num1 <;> reduce_mod_char <;> decide

private theorem prime2523347 : Nat.Prime 2523347 := by
  refine lucas_primality 2523347 (2 : ZMod 2523347) ?_ ?_
  · reduce_mod_char <;> decide
  · intro q hq hd
    have he : 2523347 - 1 = 2^1 * 7^1 * 180239^1 := by decide +kernel
    rw [he] at hd
    simp only [hq.dvd_mul, or_assoc] at hd
    rcases hd with h | h | h
    · obtain rfl := (Nat.prime_dvd_prime_iff_eq hq prime2).mp (hq.dvd_of_dvd_pow h)
      norm_num1 <;> reduce_mod_char <;> decide
    · obtain rfl := (Nat.prime_dvd_prime_iff_eq hq prime7).mp (hq.dvd_of_dvd_pow h)
      norm_num1 <;> reduce_mod_char <;> decide
    · obtain rfl := (Nat.prime_dvd_prime_iff_eq hq prime180239).mp (hq.dvd_of_dvd_pow h)
      norm_num1 <;> reduce_mod_char <;> decide

private theorem prime326707829479 : Nat.Prime 326707829479 := by
  refine lucas_primality 326707829479 (3 : ZMod 326707829479) ?_ ?_
  · reduce_mod_char <;> decide
  · intro q hq hd
    have he : 326707829479 - 1 = 2^1 * 3^2 * 7193^1 * 2523347^1 := by decide +kernel
    rw [he] at hd
    simp only [hq.dvd_mul, or_assoc] at hd
    rcases hd with h | h | h | h
    · obtain rfl := (Nat.prime_dvd_prime_iff_eq hq prime2).mp (hq.dvd_of_dvd_pow h)
      norm_num1 <;> reduce_mod_char <;> decide
    · obtain rfl := (Nat.prime_dvd_prime_iff_eq hq prime3).mp (hq.dvd_of_dvd_pow h)
      norm_num1 <;> reduce_mod_char <;> decide
    · obtain rfl := (Nat.prime_dvd_prime_iff_eq hq prime7193).mp (hq.dvd_of_dvd_pow h)
      norm_num1 <;> reduce_mod_char <;> decide
    · obtain rfl := (Nat.prime_dvd_prime_iff_eq hq prime2523347).mp (hq.dvd_of_dvd_pow h)
      norm_num1 <;> reduce_mod_char <;> decide

private theorem prime173808565282829 : Nat.Prime 173808565282829 := by
  refine lucas_primality 173808565282829 (3 : ZMod 173808565282829) ?_ ?_
  · reduce_mod_char <;> decide
  · intro q hq hd
    have he : 173808565282829 - 1 = 2^2 * 7^1 * 19^1 * 326707829479^1 := by decide +kernel
    rw [he] at hd
    simp only [hq.dvd_mul, or_assoc] at hd
    rcases hd with h | h | h | h
    · obtain rfl := (Nat.prime_dvd_prime_iff_eq hq prime2).mp (hq.dvd_of_dvd_pow h)
      norm_num1 <;> reduce_mod_char <;> decide
    · obtain rfl := (Nat.prime_dvd_prime_iff_eq hq prime7).mp (hq.dvd_of_dvd_pow h)
      norm_num1 <;> reduce_mod_char <;> decide
    · obtain rfl := (Nat.prime_dvd_prime_iff_eq hq prime19).mp (hq.dvd_of_dvd_pow h)
      norm_num1 <;> reduce_mod_char <;> decide
    · obtain rfl := (Nat.prime_dvd_prime_iff_eq hq prime326707829479).mp (hq.dvd_of_dvd_pow h)
      norm_num1 <;> reduce_mod_char <;> decide

/-- A row with such a large prime prevents the entire downward window at this center. -/
theorem barrier {r i w p : ℕ} (hp : p.Prime) (hrow : p ∣ r) (hi : i < w)
    (hlow : 2*i < p) (hhi : 2*(r+i) < p^2) :
    ¬ (r+i).descFactorial w ∣ (r+i).centralBinom := by
  intro h
  have hr : p ∣ (r+i).descFactorial w := by
    rw [Nat.descFactorial_eq_prod_range]
    apply hrow.trans
    have hterm := Finset.dvd_prod_of_mem (fun t : ℕ => r+i-t) (Finset.mem_range.mpr hi)
    simpa using hterm
  have hv := (hp.dvd_iff_one_le_factorization (Nat.centralBinom_ne_zero (r+i))).mp (hr.trans h)
  have hm : (r+i)%p=i := by
    rw [Nat.add_mod, Nat.mod_eq_zero_of_dvd hrow, zero_add, Nat.mod_mod,
        Nat.mod_eq_of_lt (by omega : i < p)]
  have hb : Nat.log p ((r+i)+(r+i)) < 2 :=
    Nat.log_lt_of_lt_pow' (by decide) (by omega)
  rw [Nat.centralBinom_eq_two_mul_choose, two_mul,
      Nat.factorization_choose' (n:=r+i) (k:=r+i) hp hb] at hv
  rw [show (Finset.Ico 1 2 : Finset ℕ) = {1} by decide] at hv
  obtain ⟨k,hk⟩ := Finset.card_pos.mp hv
  obtain ⟨hk,hc⟩ := Finset.mem_filter.mp hk
  have he : k=1 := Finset.mem_singleton.mp hk
  subst k
  simp only [pow_one, hm] at hc
  omega

def seed : ℕ := 70020105129170771310930252

/-- No 19-row witness has any row in common with the verified 18-row block.
The interval includes one extra center on each side. -/
theorem no_neighbor {m : ℕ} (hl : seed-18 ≤ m) (hu : m ≤ seed+19) :
    ¬ m.descFactorial 19 ∣ m.centralBinom := by
  by_cases left : m ≤ seed
  · let i := m-(seed-18)
    have hi : i < 19 := by dsimp [i,seed] at *; omega
    have hm : seed-18+i=m := by dsimp [i]; omega
    have hd : 7789946459403533897 ∣ seed-18 := by decide +kernel
    have bound : 2*(seed+19)<7789946459403533897^2 := by decide +kernel
    have h := barrier prime7789946459403533897 hd hi (by omega) (by rw [hm];omega)
    simpa [hm] using h
  · let i := m-(seed+1)
    have hi : i < 19 := by dsimp [i]; omega
    have hm : seed+1+i=m := by dsimp [i]; omega
    have hd : 173808565282829 ∣ seed+1 := by decide +kernel
    have bound : 2*(seed+19)<173808565282829^2 := by decide +kernel
    have h := barrier prime173808565282829 hd hi (by omega) (by rw [hm];omega)
    simpa [hm] using h

#print axioms no_neighbor
end SalofeNeighbors
