import Temp1052SmallABudget
namespace Erdos1052.SmallABudget

theorem weight_bound {P F ban : Finset ℕ} {K a : ℕ} (hK : 0 < K) (hF : F ⊆ P)
    (hp : ∀ p ∈ P, p.Prime ∧ 3 < p) (hban : ∀ p ∈ P \ F, ∀ r ∈ ban, ¬ r ∣ p+1)
    (hbudget : ∑ p ∈ P, cost p ≤ a) :
    ∏ p ∈ P, wt p ≤ (∏ p ∈ F, wt p)*base K^(a-∑p∈F,cost p)*∏p∈small K F ban,corr K p := by
  let Q := P \ F
  let X := small K F ban
  have hkQ : (0:ℚ) < K := by exact_mod_cast hK
  have hb : 1 ≤ base K := by unfold base; apply (le_div_iff₀ hkQ).2; linarith
  have hbpos : 0 < base K := by linarith
  have hcpos : ∀ p, 0 ≤ corr K p := fun p => le_trans (by decide : (0:ℚ) ≤ 1) (le_max_left _ _)
  have hlocal (p : ℕ) (h : p ∈ Q) : wt p ≤ base K ^ cost p * (if p ∈ X then corr K p else 1) := by
    obtain ⟨hP,hn⟩ := Finset.mem_sdiff.mp h
    obtain ⟨hprime,hbig⟩ := hp p hP
    by_cases hx : p ∈ X
    · rw [if_pos hx,mul_comm]
      apply (div_le_iff₀ (pow_pos hbpos _)).mp
      exact le_max_right _ _
    · rw [if_neg hx,mul_one]
      have hKp : K ≤ p := by
        by_contra! hlt
        apply hx
        exact Finset.mem_filter.mpr ⟨Finset.mem_range.mpr hlt,hprime,hbig,hn,hban p h⟩
      have hpQ : (0:ℚ) < p := by exact_mod_cast hprime.pos
      have hW : wt p ≤ base K := by
        unfold wt base
        apply (div_le_div_iff₀ hpQ hkQ).2
        have hle : (K:ℚ) ≤ p := by exact_mod_cast hKp
        nlinarith
      have hcost : 1 ≤ cost p := by
        apply (Nat.prime_two.dvd_iff_one_le_factorization (by omega : p+1 ≠ 0)).mp
        exact (hprime.odd_of_ne_two (by omega)).add_one.two_dvd
      exact hW.trans (by simpa using pow_le_pow_right₀ hb hcost)
  have upper := Finset.prod_le_prod (fun p (_ : p ∈ Q) => by unfold wt; positivity) hlocal
  rw [Finset.prod_mul_distrib, Finset.prod_pow_eq_pow_sum, ← Finset.prod_filter] at upper
  have hxs : Q.filter (·∈X) ⊆ X := fun _ h => (Finset.mem_filter.mp h).2
  have hc := Finset.prod_le_prod_of_subset_of_one_le hxs (f := corr K) (fun p _ => hcpos p)
    (fun _ _ _ => le_max_left _ _)
  have hsum : ∑p∈Q,cost p ≤ a-∑p∈F,cost p := by
    have h := Finset.sum_sdiff hF (f:=cost)
    dsimp [Q]; omega
  have hpow := pow_le_pow_right₀ hb hsum
  have hQ : ∏p∈Q,wt p ≤ base K^(a-∑p∈F,cost p)*∏p∈X,corr K p :=
    upper.trans (mul_le_mul hpow hc (Finset.prod_nonneg fun p _ => hcpos p) (pow_nonneg hbpos.le _))
  rw [←Finset.prod_sdiff hF (f:=wt)]
  calc
    (∏p∈Q,wt p)*(∏p∈F,wt p) ≤ (base K^(a-∑p∈F,cost p)*∏p∈X,corr K p)*(∏p∈F,wt p) :=
      mul_le_mul_of_nonneg_right hQ (Finset.prod_nonneg fun p _ => by unfold wt; positivity)
    _ = _ := by ring

theorem small_a_kill {P F ban : Finset ℕ} {K a e : ℕ} (hK : 0 < K) (hF : F ⊆ P)
    (hp : ∀ p ∈ P, p.Prime ∧ p ≠ 2) (h3 : 3 ∉ P) (he : 4 ≤ e)
    (E : (2^a+1)*(1+3^e)*∏ p ∈ P, (p+1) = 2^(a+1)*3^e*∏ p ∈ P, p)
    (hban : ∀ p ∈ P \ F, ∀ r ∈ ban, ¬ r ∣ p+1)
    (certificate : base (2^a)*(82/81)*((∏ p ∈ F, wt p)*base K^(a-∑p∈F,cost p)*
      ∏p∈small K F ban,corr K p) < 2) : False := by
  have hpg : ∀ p ∈ P, p.Prime ∧ 3 < p := by
    intro p h
    obtain ⟨hpr,h2⟩ := hp p h
    refine ⟨hpr,?_⟩
    have := hpr.two_le
    rcases eq_or_ne p 3 with rfl|h3'; · contradiction
    omega
  have h := weight_bound hK hF hpg hban (two_budget hp E)
  have hratio : ((1+(3:ℚ)^e)/3^e) ≤ 82/81 := by
    apply (div_le_iff₀ (by positivity)).2
    have hg : (3:ℚ)^4 ≤ 3^e := pow_le_pow_right₀ (by norm_num) he
    norm_num at hg; linarith
  have h0 : 0 ≤ base (2^a) := by unfold base; positivity
  have hW : 0 ≤ ∏p∈P,wt p := Finset.prod_nonneg (fun p _ => by unfold wt; positivity)
  have hab := abundance_eq hp E
  have h2 : base (2^a)*((1+(3:ℚ)^e)/3^e)*∏p∈P,wt p = 2 := by simpa [base] using hab
  have hbound := mul_le_mul (mul_le_mul_of_nonneg_left hratio h0) h hW (mul_nonneg h0 (by norm_num))
  linarith

#print axioms small_a_kill
end Erdos1052.SmallABudget
