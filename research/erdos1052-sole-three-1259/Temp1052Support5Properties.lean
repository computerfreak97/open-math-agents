import Temp1052Support5Split
import OMAReductions.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1
/-! Implications of the finite prime-support certificate. -/
namespace Erdos1052.Support5
open OMA.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1

theorem good_info {p : ℕ} (h : p∈good) : p.Prime ∧ 3<p ∧ p≤1000 ∧ W p≤β p ∧ β p≤B p ∧ W p*B (firstAfter p)≤β p :=
  of_decide_eq_true (List.all_eq_true.mp small_data p h)

theorem eligible {a e : ℕ} {P : Finset ℕ} (hp : ∀ p ∈ P, p.Prime ∧ p ≠ 2) (h3 : 3 ∉ P)
    (E : (2^a+1)*(1+3^e)*∏p∈P,(p+1) = 2^(a+1)*3^e*∏p∈P,p)
    (habs : 5 ∉ P) : ∀ p∈P, p≤1000 → p∈good := by
  obtain ⟨st,_,same,_,_,sq,seed,dis⟩ := facts hp (@prime_dvd_three_pow e) E
  intro p
  induction p using Nat.strong_induction_on with
  | h p ih =>
    intro hP hle
    obtain ⟨hpr,h2⟩ := hp p hP
    have hgt : 3 < p := by
      have := hpr.two_le
      have h3' : p ≠ 3 := fun eq => h3 (eq ▸ hP)
      omega
    have h := List.all_eq_true.mp cover p (List.mem_range.mpr (by omega))
    simp only [Bool.or_eq_true,List.contains_iff_mem,invalid,decide_eq_true_eq] at h
    rcases h with ok | hs | ⟨hlt,hc,hc3,hd,hbad⟩
    · exact ok
    · rcases hs with h|h|rfl
      · contradiction
      · omega
      · contradiction
    · let c := badChild p
      change c < p at hlt
      change c.Prime at hc
      change 3 < c at hc3
      change c ∣ p+1 at hd
      change c*c ∣ p+1 ∨ c ∉ good at hbad
      have h2c : c ≠ 2 := by omega
      have hn : c ∉ ({3}:Finset ℕ) := by simp; omega
      rcases hbad with hs|hnc
      · exact False.elim (sq c hc h2c hn p hP hs)
      · exact False.elim (hnc (ih c hlt (st c hc h2c hn p hP hd) (by omega)))

private theorem first_le {c p : ℕ} (hc : c.Prime) (hc2 : c ≠ 2) (hp : p.Prime) (hp2 : p ≠ 2)
    (hd : c ∣ p+1) (hlarge : 1000 < p) : baseAfter c ≤ p := by
  have hc0 : 0<2*c := by have := hc.pos; omega
  have hd2 := (hp.odd_of_ne_two hp2).add_one.two_dvd
  have hcop : Nat.Coprime 2 c := (Nat.coprime_primes Nat.prime_two hc).mpr hc2.symm
  obtain ⟨k,hk⟩ := Nat.Coprime.mul_dvd_of_dvd_of_dvd hcop hd2 hd
  have hlt : 1001/(2*c) < k := (Nat.div_lt_iff_lt_mul hc0).mpr (by rw [Nat.mul_comm k,← hk]; omega)
  have hmul := Nat.mul_le_mul_left (2*c) (Nat.succ_le_of_lt hlt)
  unfold baseAfter
  have eq : 2*(1001/(2*c)+1)*c=(2*c)*(1001/(2*c)+1) := by ring
  rw [eq]
  have hbound : (2*c)*(1001/(2*c)+1) ≤ p+1 := hmul.trans_eq hk.symm
  omega


private theorem first_le_actual {c p : ℕ} (hc : c.Prime) (hc2 : c ≠ 2) (hp : p.Prime) (hp2 : p ≠ 2)
    (hd : c ∣ p+1) (hl : 1000<p) : firstAfter c ≤ p := by
  have hbase := first_le hc hc2 hp hp2 hd hl
  have hd2 := (hp.odd_of_ne_two hp2).add_one.two_dvd
  simpa [firstAfter] using hbase

theorem potential_props {P : Finset ℕ} (hp : ∀ p ∈ P, p.Prime ∧ p ≠ 2)
    (hgood : ∀p∈P,p≤1000 → p∈good) :
    (∀ p∈P, W p ≤ β p ∧ β p ≤ B p) ∧
    (∀ p∈P, ∀ c∈P, c∣p+1 → β c≠B c → W c * β p ≤ β c) := by
  constructor
  · intro p hP
    by_cases h : p ∈ good
    · have info := good_info h
      exact ⟨info.2.2.2.1,info.2.2.2.2.1⟩
    · simp only [β,if_neg h,le_refl,and_true]
      exact one_add_le_B (hp p hP).1.two_le
  · intro p hP c hC hd hne
    have hcg : c ∈ good := by contrapose! hne; simp [β,hne]
    by_cases h : p∈good
    · exact (of_decide_eq_true (List.all_eq_true.mp (List.all_eq_true.mp transitions c hcg) p h)) hd
    · have hl : 1000 < p := by by_contra! hle; exact h (hgood p hP hle)
      have hfirst := first_le_actual (hp c hC).1 (hp c hC).2 (hp p hP).1 (hp p hP).2 hd hl
      have hbge : 2 ≤ baseAfter c := by
        unfold baseAfter
        have hc := (hp c hC).1.two_le
        have hmul : 2*1*2 ≤ 2*(1001/(2*c)+1)*c := Nat.mul_le_mul (Nat.mul_le_mul_left 2 (Nat.le_add_left 1 _)) hc
        omega
      have hge : 2 ≤ firstAfter c := by
        unfold firstAfter
        exact hbge
      have hb := B_anti hge hfirst
      have hβ : β p = B p := by simp [β,h]
      rw [hβ]
      exact (mul_le_mul_of_nonneg_left hb (by unfold W; positivity)).trans (good_info hcg).2.2.2.2.2

#print axioms potential_props
end Erdos1052.Support5
