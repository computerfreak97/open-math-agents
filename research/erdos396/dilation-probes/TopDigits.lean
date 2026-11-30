import Mathlib

namespace Erdos396.Dilation
open Finset

private theorem upperRemainder {q r y d : ℕ} (hr : r+y=q) (hy : 0<y)
    (hd : 0<d) (hdy : d*y ≤ q) : (d*r) % q=q-d*y := by
  have eq1 : q-d*y+d*y=q := Nat.sub_add_cancel hdy
  have eq2 : d-1+1=d := by omega
  have eq3 : d*q=(d-1)*q+q := by
    calc
      d*q=(d-1+1)*q := congrArg (fun x => x*q) eq2.symm
      _ = _ := by rw [Nat.add_mul, one_mul]
  have e : d*r=(q-d*y)+(d-1)*q := by
    have eq4 : d*r+d*y=d*q := by rw [← Nat.mul_add, hr]
    omega
  have lt : q-d*y<q := by have := Nat.mul_pos hd hy; omega
  rw [e, Nat.add_mul_mod_self_right, Nat.mod_eq_of_lt lt]

/-- Exact one-coordinate Kummer condition across every multiplier up to H. -/
theorem allUpperIff {q r H : ℕ} (hr : r<q) (hH : 0<H) :
    (∀ d, 0<d → d ≤ H → q ≤ 2*((d*r) % q)) ↔ 2*(H*(q-r)) ≤ q := by
  let y := q-r
  have hy : 0<y := by dsimp [y]; omega
  have split : r+y=q := by dsimp [y]; omega
  change _ ↔ 2*(H*y) ≤ q
  constructor
  · intro hall
    have h1 := hall 1 (by decide) (by omega)
    simp only [one_mul, Nat.mod_eq_of_lt hr] at h1
    have ind : ∀ d, d ≤ H → 2*(d*y) ≤ q := by
      intro d
      induction d with
      | zero => simp
      | succ d ih =>
        intro bound
        have prev := ih (by omega)
        have fits : (d+1)*y ≤ q := by rw [Nat.add_mul, one_mul]; omega
        have high := hall (d+1) (by omega) bound
        rw [upperRemainder split hy (by omega) fits] at high
        omega
    exact ind H le_rfl
  · intro h d pos lim
    have sm := Nat.mul_le_mul_right y lim
    have fits : d*y ≤ q := by omega
    rw [upperRemainder split hy pos fits]
    omega

/-- At top rank, payment requires a carry at every available level above the first. -/
theorem allTopLevels {m p b : ℕ} (hp : p.Prime) (hpm : p ∣ m)
    (cap : m+m<p^(b+2)) (paid : p^b ∣ m.centralBinom) :
    ∀ j, 2 ≤ j → j<b+2 → p^j ≤ 2*(m % p^j) := by
  have supply := (hp.pow_dvd_iff_le_factorization (Nat.centralBinom_ne_zero m)).mp paid
  rw [Nat.centralBinom, two_mul, Nat.factorization_choose' hp (Nat.log_lt_of_lt_pow' (by omega) cap)] at supply
  let cuts := (Ico 1 (b+2)).filter fun j => p^j ≤ m % p^j + m % p^j
  have sub : cuts ⊆ Ico 2 (b+2) := by
    intro j hj
    rcases mem_filter.mp hj with ⟨hjk, upper⟩
    rcases mem_Ico.mp hjk with ⟨hj, bound⟩
    refine mem_Ico.mpr ⟨?_,bound⟩
    by_contra! h
    have e : j=1 := by omega
    rw [e,pow_one,Nat.mod_eq_zero_of_dvd hpm] at upper
    have := hp.pos
    omega
  have eq : cuts = Ico 2 (b+2) := by
    apply eq_of_subset_of_card_le sub
    simpa [cuts, Nat.card_Ico] using supply
  intro j hj bound
  have mem : j∈cuts := eq ▸ mem_Ico.mpr ⟨hj,bound⟩
  have := (mem_filter.mp mem).2
  omega

/-- A saturated prime at every dilated binomial forces a short terminal residue
    interval in every one of the b free digits of the original endpoint. -/
theorem saturatedRun {n p b H : ℕ} (hp : p.Prime) (hpn : p ∣ n) (hH : 0<H)
    (cap : 2*(H*n)<p^(b+2))
    (paid : ∀ d, 0<d → d ≤ H → p^b ∣ (d*n).centralBinom) :
    ∀ j, 2 ≤ j → j<b+2 → 2*(H*(p^j - n % p^j)) ≤ p^j := by
  intro j hj bound
  have pm : 0<p^j := pow_pos hp.pos _
  apply (allUpperIff (Nat.mod_lt _ pm) hH).mp
  intro d hd hdH
  have dcap : d*n+d*n<p^(b+2) := by
    have := Nat.mul_le_mul_right n hdH
    omega
  have cut := allTopLevels hp (dvd_mul_of_dvd_right hpn d) dcap (paid d hd hdH) j hj bound
  simpa only [Nat.mul_mod_mod] using cut

/-- Every short terminal residue supplies its full prime power at every dilate. -/
theorem saturatedRunIff {n p b H : ℕ} (hp : p.Prime) (hpn : p ∣ n) (hH : 0 < H)
    (cap : 2*(H*n) < p^(b+2)) :
    (∀ d, 0 < d → d ≤ H → p^b ∣ (d*n).centralBinom) ↔
      ∀ j, 2 ≤ j → j < b+2 → 2*(H*(p^j - n % p^j)) ≤ p^j := by
  refine ⟨saturatedRun hp hpn hH cap, ?_⟩
  intro short d hd hdH
  have lim : d*n+d*n < p^(b+2) := by
    have := Nat.mul_le_mul_right n hdH
    omega
  apply (hp.pow_dvd_iff_le_factorization (Nat.centralBinom_ne_zero (d*n))).mpr
  rw [Nat.centralBinom, two_mul, Nat.factorization_choose' hp (Nat.log_lt_of_lt_pow' (by omega) lim)]
  have sub : Ico 2 (b+2) ⊆ ((Ico 1 (b+2)).filter fun j =>
      p^j ≤ (d*n) % p^j + (d*n) % p^j) := by
    intro j mem
    rcases mem_Ico.mp mem with ⟨lo,hi⟩
    have cut := (allUpperIff (Nat.mod_lt n (pow_pos hp.pos j)) hH).mpr (short j lo hi) d hd hdH
    refine mem_filter.mpr ⟨mem_Ico.mpr ⟨by omega,hi⟩,?_⟩
    simpa only [Nat.mul_mod_mod,two_mul] using cut
  simpa only [Nat.card_Ico, Nat.add_sub_cancel] using card_le_card sub

#print axioms allUpperIff
#print axioms allTopLevels
#print axioms saturatedRun
#print axioms saturatedRunIff
end Erdos396.Dilation
