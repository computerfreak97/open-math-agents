import MixedCarries
import Mathlib

namespace MixedWindow

private theorem single_position_bound {c w p target : ℕ} (hp : p.Prime) (hw : w ≤ c)
    (hsep : w ≤ p) (hterm : ∀ i < w, (c-i).factorization p ≤ target) :
    (c.descFactorial w).factorization p ≤ target := by
  rw [Nat.descFactorial_eq_prod_range, Nat.factorization_prod_apply (by
    intro i hi; have := Finset.mem_range.mp hi;omega)]
  by_cases h : ∃ i < w, p ∣ (c-i)
  · obtain ⟨i,hi,hdi⟩ := h
    rw [Finset.sum_eq_single i]
    · exact hterm i hi
    · intro j hj hne
      apply Nat.factorization_eq_zero_of_not_dvd
      intro hdj
      have hj' := Finset.mem_range.mp hj
      rcases lt_or_gt_of_ne hne with hlt|hgt
      · have hv := Nat.dvd_sub hdj hdi
        rw [show (c-j)-(c-i)=i-j by omega] at hv
        have hpos : 0 < i-j := Nat.sub_pos_of_lt hlt
        have hle : p ≤ i-j := Nat.le_of_dvd hpos hv
        omega
      · have hv := Nat.dvd_sub hdi hdj
        rw [show (c-i)-(c-j)=j-i by omega] at hv
        have hpos : 0 < j-i := Nat.sub_pos_of_lt hgt
        have hle : p ≤ j-i := Nat.le_of_dvd hpos hv
        omega
    · intro hh
      exact (hh (Finset.mem_range.mpr hi)).elim
  · have hz : (∑ x ∈ Finset.range w, (c-x).factorization p)=0 :=
      Finset.sum_eq_zero (fun i hi => Nat.factorization_eq_zero_of_not_dvd
        (fun hd => h ⟨i,Finset.mem_range.mp hi,hd⟩))
    omega

/-- After a downward witness is known, only these finite primes can obstruct
adding h consecutive positive shifts while keeping the same central binomial. -/
theorem mixed_by_small_primes {n w h : ℕ} (hw : w ≤ n)
    (old : n.descFactorial w ∣ n.centralBinom)
    (small : ∀ p, p.Prime → p ≤ max (w+h) (2*h) →
      ((n+h).descFactorial (w+h)).factorization p ≤ n.centralBinom.factorization p) :
    (n+h).descFactorial (w+h) ∣ n.centralBinom := by
  apply (Nat.factorization_le_iff_dvd (Nat.descFactorial_pos.mpr (by omega)).ne'
    (Nat.centralBinom_ne_zero _)).mp
  intro p
  by_cases hp : p.Prime
  · by_cases hs : p ≤ max (w+h) (2*h)
    · exact small p hp hs
    apply single_position_bound hp (by omega) (by omega)
    intro i hi
    by_cases hk : i < h
    · let z := h-i-1
      have hm : n+h-i=n+z+1 := by dsimp [z];omega
      have hh : 2*z+1 < p := by dsimp [z];omega
      rw [hm]
      have b := MixedCarries.forward_prime_power (n:=n) (z:=z) hp
        (Nat.ordProj_dvd (n+z+1) p)
      rw [Nat.factorization_centralBinom_eq_zero_of_two_mul_lt (n:=z) (by omega),
        Nat.factorization_eq_zero_of_not_dvd (Nat.not_dvd_of_pos_of_lt (by omega) hh)] at b
      simpa using b
    · have hm : n+h-i=n-(i-h) := by omega
      have hfac : n-(i-h) ∣ n.descFactorial w := by
        rw [Nat.descFactorial_eq_prod_range]
        exact Finset.dvd_prod_of_mem (fun t : ℕ => n-t) (Finset.mem_range.mpr (by omega))
      rw [hm]
      exact (Nat.factorization_le_iff_dvd (by omega) (Nat.centralBinom_ne_zero _)).mpr
        (hfac.trans old) p
  · simp [Nat.factorization_eq_zero_of_not_prime _ hp]

private theorem numerical_budget {p n P e cap : ℕ} (hp : p.Prime) (hP : P≠0)
    (hno : ¬ p^(e+1) ∣ P) (T : Finset ℕ) (hcard : e=T.card)
    (hc : ∀ j∈T, 0<j ∧ j≤cap ∧ p^j≤n%p^j+n%p^j) :
    P.factorization p ≤ n.centralBinom.factorization p := by
  have he : P.factorization p ≤ e := by
    by_contra h
    exact hno ((hp.pow_dvd_iff_le_factorization hP).mpr (by omega))
  apply he.trans
  rw [hcard, Nat.centralBinom_eq_two_mul_choose, two_mul]
  let bound := cap+Nat.log p (n+n)+1
  rw [Nat.factorization_choose' (n:=n) (k:=n) hp (show Nat.log p (n+n)<bound by dsimp [bound];omega)]
  apply Finset.card_le_card
  intro j hj
  obtain ⟨hj0,hjcap,hgood⟩ := hc j hj
  exact Finset.mem_filter.mpr ⟨Finset.mem_Ico.mpr ⟨hj0,by dsimp [bound];omega⟩,hgood⟩
-- GENERATED small-prime certificates
private abbrev seed : ℕ := 70020105129170771310930252
private abbrev window : ℕ := (seed+25).descFactorial 43
private theorem budget2 : window.factorization 2 ≤ seed.centralBinom.factorization 2 := by
  exact numerical_budget (e:=43) (cap:=86) (by norm_num) (by decide +kernel)
    (by decide +kernel) ({3,4,7,9,12,14,15,16,17,19,20,21,23,24,25,27,30,31,32,39,43,45,46,47,49,50,55,57,64,65,67,69,71,73,74,76,78,79,80,81,84,85,86} : Finset ℕ) (by decide +kernel) (by decide +kernel)
private theorem budget3 : window.factorization 3 ≤ seed.centralBinom.factorization 3 := by
  exact numerical_budget (e:=22) (cap:=43) (by norm_num) (by decide +kernel)
    (by decide +kernel) ({4,5,6,11,12,13,14,16,17,20,21,22,23,24,25,29,30,31,32,33,34,43} : Finset ℕ) (by decide +kernel) (by decide +kernel)
private theorem budget5 : window.factorization 5 ≤ seed.centralBinom.factorization 5 := by
  exact numerical_budget (e:=12) (cap:=29) (by norm_num) (by decide +kernel)
    (by decide +kernel) ({5,6,7,8,13,15,16,17,21,25,28,29} : Finset ℕ) (by decide +kernel) (by decide +kernel)
private theorem budget7 : window.factorization 7 ≤ seed.centralBinom.factorization 7 := by
  exact numerical_budget (e:=7) (cap:=22) (by norm_num) (by decide +kernel)
    (by decide +kernel) ({2,9,12,17,19,20,22} : Finset ℕ) (by decide +kernel) (by decide +kernel)
private theorem budget11 : window.factorization 11 ≤ seed.centralBinom.factorization 11 := by
  exact numerical_budget (e:=4) (cap:=7) (by norm_num) (by decide +kernel)
    (by decide +kernel) ({2,3,5,7} : Finset ℕ) (by decide +kernel) (by decide +kernel)
private theorem budget13 : window.factorization 13 ≤ seed.centralBinom.factorization 13 := by
  exact numerical_budget (e:=3) (cap:=7) (by norm_num) (by decide +kernel)
    (by decide +kernel) ({4,6,7} : Finset ℕ) (by decide +kernel) (by decide +kernel)
private theorem budget17 : window.factorization 17 ≤ seed.centralBinom.factorization 17 := by
  exact numerical_budget (e:=3) (cap:=6) (by norm_num) (by decide +kernel)
    (by decide +kernel) ({1,3,6} : Finset ℕ) (by decide +kernel) (by decide +kernel)
private theorem budget19 : window.factorization 19 ≤ seed.centralBinom.factorization 19 := by
  exact numerical_budget (e:=2) (cap:=5) (by norm_num) (by decide +kernel)
    (by decide +kernel) ({2,5} : Finset ℕ) (by decide +kernel) (by decide +kernel)
private theorem budget23 : window.factorization 23 ≤ seed.centralBinom.factorization 23 := by
  exact numerical_budget (e:=2) (cap:=3) (by norm_num) (by decide +kernel)
    (by decide +kernel) ({1,3} : Finset ℕ) (by decide +kernel) (by decide +kernel)
private theorem budget29 : window.factorization 29 ≤ seed.centralBinom.factorization 29 := by
  exact numerical_budget (e:=1) (cap:=2) (by norm_num) (by decide +kernel)
    (by decide +kernel) ({2} : Finset ℕ) (by decide +kernel) (by decide +kernel)
private theorem budget31 : window.factorization 31 ≤ seed.centralBinom.factorization 31 := by
  exact numerical_budget (e:=1) (cap:=1) (by norm_num) (by decide +kernel)
    (by decide +kernel) ({1} : Finset ℕ) (by decide +kernel) (by decide +kernel)
private theorem budget37 : window.factorization 37 ≤ seed.centralBinom.factorization 37 := by
  exact numerical_budget (e:=1) (cap:=1) (by norm_num) (by decide +kernel)
    (by decide +kernel) ({1} : Finset ℕ) (by decide +kernel) (by decide +kernel)
private theorem budget41 : window.factorization 41 ≤ seed.centralBinom.factorization 41 := by
  exact numerical_budget (e:=1) (cap:=4) (by norm_num) (by decide +kernel)
    (by decide +kernel) ({4} : Finset ℕ) (by decide +kernel) (by decide +kernel)
private theorem budget43 : window.factorization 43 ≤ seed.centralBinom.factorization 43 := by
  exact numerical_budget (e:=2) (cap:=9) (by norm_num) (by decide +kernel)
    (by decide +kernel) ({6,9} : Finset ℕ) (by decide +kernel) (by decide +kernel)
private theorem budget47 : window.factorization 47 ≤ seed.centralBinom.factorization 47 := by
  exact numerical_budget (e:=1) (cap:=3) (by norm_num) (by decide +kernel)
    (by decide +kernel) ({3} : Finset ℕ) (by decide +kernel) (by decide +kernel)
/-- Salofe's exact base certificate supplies the single hypothesis. -/
theorem forty_three (old : seed.descFactorial 18 ∣ seed.centralBinom) :
    (seed+25).descFactorial 43 ∣ seed.centralBinom := by
  apply mixed_by_small_primes (w:=18) (h:=25) (by decide) old
  intro p hp hsmall
  have hle : p ≤ 50 := by simpa using hsmall
  have cases : p=2 ∨ p=3 ∨ p=5 ∨ p=7 ∨ p=11 ∨ p=13 ∨ p=17 ∨ p=19 ∨ p=23 ∨ p=29 ∨ p=31 ∨ p=37 ∨ p=41 ∨ p=43 ∨ p=47 := by
    have cert : ∀ t ∈ Finset.range 51, t.Prime → t=2 ∨ t=3 ∨ t=5 ∨ t=7 ∨ t=11 ∨ t=13 ∨ t=17 ∨ t=19 ∨ t=23 ∨ t=29 ∨ t=31 ∨ t=37 ∨ t=41 ∨ t=43 ∨ t=47 := by decide +kernel
    exact cert p (Finset.mem_range.mpr (by omega)) hp
  rcases cases with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact budget2
  · exact budget3
  · exact budget5
  · exact budget7
  · exact budget11
  · exact budget13
  · exact budget17
  · exact budget19
  · exact budget23
  · exact budget29
  · exact budget31
  · exact budget37
  · exact budget41
  · exact budget43
  · exact budget47
#print axioms mixed_by_small_primes
#print axioms forty_three
end MixedWindow
