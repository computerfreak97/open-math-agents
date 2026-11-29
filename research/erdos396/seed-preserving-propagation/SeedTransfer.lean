import Mathlib.Data.Nat.Choose.Central
import Mathlib.Data.Nat.Choose.Factorization
import Mathlib.Data.Nat.ModEq
import Mathlib.Tactic

/-! Arithmetic progressions retaining fixed Kummer cuts in a central binomial coefficient. -/
namespace SeedTransfer

def cuts (c p height : ℕ) : Finset ℕ :=
  (Finset.Ico 1 (height+1)).filter fun k => p^k ≤ c % p^k + c % p^k

theorem cuts_modEq {c n p height : ℕ} (hc : n ≡ c [MOD p^height]) :
    cuts n p height = cuts c p height := by
  ext k
  simp only [cuts, Finset.mem_filter]
  by_cases hk : k ∈ Finset.Ico 1 (height+1)
  · have hle : k ≤ height := by
      have := Finset.mem_Ico.mp hk; omega
    have hk' : n % p^k = c % p^k := hc.of_dvd (pow_dvd_pow p hle)
    rw [hk']
  · simp [hk]

theorem forced_carries {c n p height : ℕ} (hp : p.Prime)
    (hc : n ≡ c [MOD p^height]) :
    (cuts c p height).card ≤ n.centralBinom.factorization p := by
  rw [← cuts_modEq hc]
  let bound := height + Nat.log p (n+n) + 1
  rw [Nat.centralBinom_eq_two_mul_choose, two_mul,
    Nat.factorization_choose' (n := n) (k := n) hp
      (show Nat.log p (n+n) < bound by dsimp [bound]; omega)]
  apply Finset.card_le_card
  intro k hk
  obtain ⟨hk, hcut⟩ := Finset.mem_filter.mp hk
  obtain ⟨h1, hh⟩ := Finset.mem_Ico.mp hk
  exact Finset.mem_filter.mpr ⟨Finset.mem_Ico.mpr ⟨h1, by dsimp [bound]; omega⟩, hcut⟩

theorem fixed_prime_power {c n p height exponent : ℕ} (hp : p.Prime)
    (hc : n ≡ c [MOD p^height]) (hfit : exponent ≤ (cuts c p height).card) :
    p^exponent ∣ n.centralBinom :=
  (hp.pow_dvd_iff_le_factorization (Nat.centralBinom_ne_zero n)).mpr
    (hfit.trans (forced_carries hp hc))

theorem fixed_divisor {c n d : ℕ} (hd : d ≠ 0)
    (h : ∀ p, p.Prime → p ∣ d → ∃ height,
      n ≡ c [MOD p^height] ∧ d.factorization p ≤ (cuts c p height).card) :
    d ∣ n.centralBinom := by
  apply (Nat.factorization_le_iff_dvd hd (Nat.centralBinom_ne_zero n)).mp
  intro p
  by_cases hp : p.Prime
  · by_cases hpd : p ∣ d
    · obtain ⟨height, hc, hfit⟩ := h p hp hpd
      exact hfit.trans (forced_carries hp hc)
    · simp [Nat.factorization_eq_zero_of_not_dvd hpd]
  · simp [Nat.factorization_eq_zero_of_not_prime d hp]

#print axioms cuts_modEq
#print axioms fixed_prime_power
#print axioms fixed_divisor
end SeedTransfer
