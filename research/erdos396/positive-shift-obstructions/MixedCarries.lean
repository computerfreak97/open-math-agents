import Mathlib.Data.Nat.Choose.Central
import Mathlib.Data.Nat.Choose.Factorization
import Mathlib.Data.Nat.ModEq
import Mathlib.Tactic

namespace MixedCarries

private def cuts (n p a : ℕ) : Finset ℕ :=
  (Finset.Ico 1 (a+1)).filter fun k => p^k ≤ n % p^k + n % p^k

private theorem cuts_le {n p a : ℕ} (hp : p.Prime) :
    (cuts n p a).card ≤ n.centralBinom.factorization p := by
  let bound := a + Nat.log p (n+n) + 1
  rw [Nat.centralBinom_eq_two_mul_choose, two_mul,
    Nat.factorization_choose' (n:=n) (k:=n) hp (show Nat.log p (n+n)<bound by dsimp [bound]; omega)]
  apply Finset.card_le_card
  intro k hk
  obtain ⟨hk,hc⟩ := Finset.mem_filter.mp hk
  obtain ⟨hk1,hka⟩ := Finset.mem_Ico.mp hk
  exact Finset.mem_filter.mpr ⟨Finset.mem_Ico.mpr ⟨hk1, by dsimp [bound];omega⟩,hc⟩

private theorem add_residues {n z q : ℕ} (hq : 0 < q) (hd : q ∣ n+z+1) :
    n%q + z%q + 1 = q := by
  have hm : n%q + z%q + 1 ≡ n+z+1 [MOD q] :=
    ((Nat.mod_modEq n q).add (Nat.mod_modEq z q)).add_right 1
  have hd' := Nat.modEq_zero_iff_dvd.mp (hm.trans (Nat.modEq_zero_iff_dvd.mpr hd))
  have hn := Nat.mod_lt n hq
  have hz := Nat.mod_lt z hq
  obtain ⟨t,ht⟩ := hd'
  rcases t with _|t
  · simp at ht
  rcases t with _|t
  · simpa using ht
  · have h : q*2 ≤ q*((t+1)+1) := Nat.mul_le_mul_left _ (by omega)
    omega

private theorem local_trichotomy {n z q : ℕ} (hq : 0 < q) (hd : q ∣ n+z+1) :
    q ≤ n%q+n%q ∨ q ≤ z%q+z%q ∨ q ∣ 2*z+1 := by
  have h := add_residues hq hd
  by_cases hn : q ≤ n%q+n%q
  · exact Or.inl hn
  by_cases hz : q ≤ z%q+z%q
  · exact Or.inr (Or.inl hz)
  have midpoint : 2*(z%q)+1 = q := by omega
  have hm : 2*(z%q)+1 ≡ 2*z+1 [MOD q] :=
    ((Nat.mod_modEq z q).mul_left 2).add_right 1
  exact Or.inr (Or.inr (Nat.modEq_zero_iff_dvd.mp (hm.symm.trans (by
    rw [midpoint]; exact Nat.modEq_zero_iff_dvd.mpr dvd_rfl))))

private theorem prime_power_budget {n z p a : ℕ} (hp : p.Prime)
    (hc : ∀ k, 0 < k → k ≤ a → p^k ≤ n%p^k+n%p^k ∨
      p^k ≤ z%p^k+z%p^k ∨ p^k ∣ 2*z+1) :
    a ≤ n.centralBinom.factorization p + z.centralBinom.factorization p +
      (2*z+1).factorization p := by
  let L := Finset.Ico 1 (a+1)
  let M := Finset.Ico 1 ((2*z+1).factorization p + 1)
  have hsub : L ⊆ (cuts n p a ∪ cuts z p a) ∪ M := by
    intro k hk
    obtain ⟨hk1,hka⟩ := Finset.mem_Ico.mp hk
    rcases hc k (by omega) (by omega) with hn|hz|hm
    · exact Finset.mem_union_left _ (Finset.mem_union_left _ (Finset.mem_filter.mpr ⟨hk,hn⟩))
    · exact Finset.mem_union_left _ (Finset.mem_union_right _ (Finset.mem_filter.mpr ⟨hk,hz⟩))
    · exact Finset.mem_union_right _ (Finset.mem_Ico.mpr
        ⟨hk1, Nat.lt_succ_of_le ((hp.pow_dvd_iff_le_factorization (by omega)).mp hm)⟩)
  have sub := Finset.card_le_card hsub
  have top := Finset.card_union_le (cuts n p a ∪ cuts z p a) M
  have base := Finset.card_union_le (cuts n p a) (cuts z p a)
  have ln := cuts_le (n:=n) (a:=a) hp
  have lz := cuts_le (n:=z) (a:=a) hp
  simp only [L,M,Nat.card_Ico] at sub top
  omega

/-- The prime-power shortage at a positive shift is bounded by its reflected small endpoint. -/
theorem forward_prime_power {n z p a : ℕ} (hp : p.Prime) (hd : p^a ∣ n+z+1) :
    a ≤ n.centralBinom.factorization p + z.centralBinom.factorization p +
      (2*z+1).factorization p := by
  apply prime_power_budget hp
  intro k hk hka
  exact local_trichotomy (pow_pos hp.pos k) ((pow_dvd_pow p hka).trans hd)

/-- The same carry budget holds for the odd factors 2n−(2z+1). -/
theorem half_shift_prime_power {n z p a : ℕ} (hp : p.Prime)
    (hd : 2*n ≡ 2*z+1 [MOD p^a]) :
    a ≤ n.centralBinom.factorization p + z.centralBinom.factorization p +
      (2*z+1).factorization p := by
  apply prime_power_budget hp
  intro k hk hka
  let q := p^k
  have hm : 2*(n%q) ≡ 2*(z%q)+1 [MOD q] :=
    ((Nat.mod_modEq n q).mul_left 2).trans ((hd.of_dvd (pow_dvd_pow p hka)).trans
      (((Nat.mod_modEq z q).mul_left 2).add_right 1).symm)
  change q ≤ n%q+n%q ∨ q ≤ z%q+z%q ∨ q ∣ 2*z+1
  by_cases hn : q ≤ n%q+n%q
  · exact Or.inl hn
  by_cases hz : q ≤ z%q+z%q
  · exact Or.inr (Or.inl hz)
  have mid : 2*(z%q)+1=q := by
    by_contra h
    have eq := hm.eq_of_lt_of_lt (by omega) (by omega)
    omega
  have hcon : 2*(z%q)+1 ≡ 2*z+1 [MOD q] :=
    ((Nat.mod_modEq z q).mul_left 2).add_right 1
  exact Or.inr (Or.inr (Nat.modEq_zero_iff_dvd.mp (hcon.symm.trans (by
    rw [mid]; exact Nat.modEq_zero_iff_dvd.mpr dvd_rfl))))

theorem forward_dvd (n z : ℕ) :
    n+z+1 ∣ n.centralBinom * z.centralBinom * (2*z+1) := by
  apply (Nat.factorization_le_iff_dvd (by omega) (Nat.mul_ne_zero
    (Nat.mul_ne_zero (Nat.centralBinom_ne_zero _) (Nat.centralBinom_ne_zero _)) (by omega))).mp
  intro p
  by_cases hp : p.Prime
  · have h := forward_prime_power (n:=n) (z:=z) hp (Nat.ordProj_dvd (n+z+1) p)
    simpa [Nat.factorization_mul, Nat.centralBinom_ne_zero, Finsupp.add_apply] using h
  · simp [Nat.factorization_eq_zero_of_not_prime _ hp]

#print axioms half_shift_prime_power
#print axioms forward_prime_power
#print axioms forward_dvd
end MixedCarries
