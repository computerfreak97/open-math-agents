import Mathlib
/-! Upper bounds on abundance under a fixed 2-adic valuation. -/
namespace Erdos1052.SmallABudget

def cost (p : ℕ) := (p+1).factorization 2
def wt (p : ℕ) : ℚ := (p+1 : ℚ)/p
def base (K : ℕ) : ℚ := (K+1 : ℚ)/K
def corr (K p : ℕ) : ℚ := max 1 (wt p / base K ^ cost p)
def small (K : ℕ) (F ban : Finset ℕ) : Finset ℕ :=
  (Finset.range K).filter (fun p => p.Prime ∧ 3<p ∧ p∉F ∧ ∀ r ∈ ban, ¬ r ∣ p+1)

theorem two_budget {a e : ℕ} {P : Finset ℕ} (hp : ∀ p ∈ P, p.Prime ∧ p ≠ 2)
    (E : (2^a+1)*(1+3^e)*∏ p ∈ P, (p+1) = 2^(a+1)*3^e*∏ p ∈ P, p) :
    ∑ p ∈ P, cost p ≤ a := by
  have hp0 : ∀ p ∈ P, p ≠ 0 := fun p h => (hp p h).1.ne_zero
  have hpn := Finset.prod_ne_zero_iff.mpr hp0
  have hp1 : ∀ p ∈ P, p+1 ≠ 0 := fun p _ => by omega
  have hpn1 := Finset.prod_ne_zero_iff.mpr hp1
  have ht := congrArg (fun n : ℕ => n.factorization 2) E
  rw [Nat.factorization_mul (by positivity) hpn1, Nat.factorization_mul (by positivity) (by positivity),
    Nat.factorization_prod hp1, Nat.factorization_mul (by positivity) hpn,
    Nat.factorization_mul (by positivity) (by positivity),Nat.factorization_prod hp0] at ht
  have hpf : ∀ p ∈ P, p.factorization 2 = 0 := by
    intro p h
    exact Nat.factorization_eq_zero_of_not_dvd (fun d => (hp p h).2 ((Nat.prime_dvd_prime_iff_eq Nat.prime_two (hp p h).1).mp d).symm)
  have hthree : (3^e).factorization 2 = 0 := Nat.factorization_eq_zero_of_not_dvd
    (fun h => by have := Nat.prime_two.dvd_of_dvd_pow h; omega)
  have htwo : (2^(a+1)).factorization 2 = a+1 := by simp [Nat.prime_two.factorization]
  have hpos : 1 ≤ (1+3^e).factorization 2 := by
    apply (Nat.prime_two.dvd_iff_one_le_factorization (by positivity)).mp
    exact Even.two_dvd (by simpa [add_comm] using (show Odd (3^e : ℕ) from (show Odd (3:ℕ) by decide).pow).add_one)
  simp only [Finsupp.add_apply,Finsupp.finsetSum_apply,htwo,hthree,Finset.sum_eq_zero hpf,add_zero] at ht
  unfold cost; omega

theorem abundance_eq {a e : ℕ} {P : Finset ℕ} (hp : ∀ p ∈ P, p.Prime ∧ p ≠ 2)
    (E : (2^a+1)*(1+3^e)*∏ p ∈ P, (p+1) = 2^(a+1)*3^e*∏ p ∈ P, p) :
    (((2:ℚ)^a+1)/2^a)*((1+3^e)/3^e)*∏ p ∈ P, wt p = 2 := by
  have hP : ∏ p ∈ P, (p:ℚ) ≠ 0 := Finset.prod_ne_zero_iff.mpr (fun p h => by exact_mod_cast (hp p h).1.ne_zero)
  have h : ((2:ℚ)^a+1)*(1+3^e)*∏p ∈ P,(p+1:ℚ) = 2^(a+1)*3^e*∏p ∈ P,(p:ℚ) := by
    have h := congrArg (fun n : ℕ => (n:ℚ)) E
    push_cast at h
    exact h
  simp_rw [wt]
  rw [Finset.prod_div_distrib]
  field_simp
  rw [pow_succ] at h
  linarith only [h]

#print axioms two_budget
end Erdos1052.SmallABudget
