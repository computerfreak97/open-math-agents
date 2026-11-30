import Mathlib

namespace Erdos396.DivisorInput

open Finset

/-- Consume one whole width-`w` input window at each eligible divisor of a row. -/
def inputProduct (row w y : ℕ) : ℕ :=
  ∏ v ∈ row.divisors.filter (fun v => w ≤ v ∧ v ≤ y), v.descFactorial w

private theorem self_dvd_descFactorial {v w : ℕ} (hw : 0 < w) :
    v ∣ v.descFactorial w := by
  induction w with
  | zero => omega
  | succ w ih =>
    cases w with
    | zero => simp [Nat.descFactorial]
    | succ k =>
      rw [Nat.descFactorial_succ]
      exact dvd_mul_of_dvd_right (ih (by omega)) _

/-- Each distinct divisor input of the form `p*d` contributes another copy of `p`. -/
theorem pow_card_dvd_inputProduct {row w y p : ℕ} (D : Finset ℕ)
    (hp : 0 < p) (hw : 0 < w)
    (hinput : ∀ d ∈ D, p*d ∈ row.divisors ∧ w ≤ p*d ∧ p*d ≤ y) :
    p^D.card ∣ inputProduct row w y := by
  let S := D.image (fun d => p*d)
  have hinj : Function.Injective (fun d : ℕ => p*d) := by
    intro x z h
    exact Nat.eq_of_mul_eq_mul_left hp h
  have hcard : S.card = D.card := Finset.card_image_of_injective _ hinj
  have hsub : S ⊆ row.divisors.filter (fun v => w ≤ v ∧ v ≤ y) := by
    intro v hv
    obtain ⟨d,hd,rfl⟩ := Finset.mem_image.mp hv
    exact Finset.mem_filter.mpr (hinput d hd)
  have hlocal : ∀ v ∈ S, p ∣ v.descFactorial w := by
    intro v hv
    obtain ⟨d,hd,rfl⟩ := Finset.mem_image.mp hv
    exact dvd_trans (dvd_mul_right p d) (self_dvd_descFactorial hw)
  have hpower : p^D.card ∣ ∏ v ∈ S, v.descFactorial w := by
    simpa [hcard] using
      (Finset.prod_dvd_prod_of_dvd (s := S) (fun _ => p) (fun v => v.descFactorial w) hlocal)
  exact hpower.trans (Finset.prod_dvd_prod_of_subset _ _ _ hsub)

/-- Every divisor of a small cofactor produces one distinct scaled input. -/
theorem cofactor_dvd_inputProduct {row w y p m : ℕ}
    (hp : 0 < p) (hw : 0 < w) (hwp : w ≤ p) (hrow : 0 < row)
    (hm : p*m ∣ row) (hy : p*m ≤ y) :
    p^m.divisors.card ∣ inputProduct row w y := by
  apply pow_card_dvd_inputProduct m.divisors hp hw
  intro d hd
  have hdm := Nat.dvd_of_mem_divisors hd
  have hdp := Nat.pos_of_mem_divisors hd
  have hmpos := (Nat.mem_divisors.mp hd).2
  have hle := Nat.le_of_dvd (Nat.pos_of_ne_zero hmpos) hdm
  exact ⟨Nat.mem_divisors.mpr ⟨dvd_trans (Nat.mul_dvd_mul_left p hdm) hm, hrow.ne'⟩,
    hwp.trans (by simpa using Nat.mul_le_mul_left p hdp),
    (Nat.mul_le_mul_left p hle).trans hy⟩

/-- Kummer's digit cap rules out the full auxiliary product. -/
theorem cofactor_obstruction {n row w y p m : ℕ}
    (hp : p.Prime) (hw : 0 < w) (hwp : w ≤ p) (hrow : 0 < row)
    (hm : p*m ∣ row) (hy : p*m ≤ y) (hcap : Nat.log p (2*n) < m.divisors.card) :
    ¬ inputProduct row w y ∣ n.centralBinom := by
  intro h
  have hpow := (cofactor_dvd_inputProduct hp.pos hw hwp hrow hm hy).trans h
  have hval := (hp.pow_dvd_iff_le_factorization (Nat.centralBinom_pos n).ne').mp hpow
  have hlog : n.centralBinom.factorization p ≤ Nat.log p (2*n) := by
    simpa [Nat.centralBinom, two_mul] using
      (Nat.factorization_choose_le_log (n := n+n) (k := n) (p := p))
  omega

#print axioms cofactor_obstruction

end Erdos396.DivisorInput
