import Temp1052Support5Balance
import Temp1052Support7Balance

namespace Erdos1052.SmallABudget
open OMA.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1

/-- Apart from 90, a unitary perfect number with 3 as its only repeated odd prime
is divisible by 35 as well as by the previously established power of 2. -/
theorem ninety_or_thirty_five_and_two_pow {n : ℕ} (h : Erdos1052.IsUnitaryPerfect n)
    (only_three : ∀ p, p.Prime ∧ p ≠ 2 ∧ p^2 ∣ n ↔ p=3) :
    n=90 ∨ (35 ∣ n ∧ 2^201 ∣ n) := by
  have hn0 : n ≠ 0 := h.2.ne'
  have h3sq := (only_three 3).mpr rfl
  have he2 : 2 ≤ n.factorization 3 :=
    (Nat.prime_three.pow_dvd_iff_le_factorization hn0).mp h3sq.2.2
  have hs : ∀ r ∈ n.primeFactors, r ≠ 2 → r ≠ 3 → n.factorization r = 1 := by
    intro r hr hr2 hr3
    have hrp := Nat.prime_of_mem_primeFactors hr
    have hpos := hrp.factorization_pos_of_dvd hn0 (Nat.dvd_of_mem_primeFactors hr)
    have : ¬2 ≤ n.factorization r := fun he =>
      hr3 ((only_three r).mp ⟨hrp,hr2,(hrp.pow_dvd_iff_le_factorization hn0).mpr he⟩)
    omega
  by_cases he : 5 ≤ n.factorization 3
  · right
    have h3n : 3 ∣ n := Nat.dvd_of_factorization_pos (by omega)
    have h3pf : 3 ∈ n.primeFactors := Nat.mem_primeFactors.mpr ⟨Nat.prime_three,h3n,hn0⟩
    obtain ⟨hP,E⟩ := kernel_balance_one h h3pf (by norm_num) hs
    have ha := lower_200 h only_three (by omega)
    have h5 := Erdos1052.Support5.support_balance hP (by simp) ha he E
    have h7 := Erdos1052.Support7.support_balance hP (by simp) ha he E
    have h5n := Nat.dvd_of_mem_primeFactors (Finset.mem_of_mem_erase (Finset.mem_filter.mp h5).1)
    have h7n := Nat.dvd_of_mem_primeFactors (Finset.mem_of_mem_erase (Finset.mem_filter.mp h7).1)
    exact ⟨Nat.Coprime.mul_dvd_of_dvd_of_dvd (by decide : Nat.Coprime 5 7) h5n h7n,
      (Nat.prime_two.pow_dvd_iff_le_factorization hn0).mpr ha⟩
  · exact Or.inl (eq_ninety_of_three_pow_le_four h he2 (by omega) hs)

#print axioms ninety_or_thirty_five_and_two_pow
end Erdos1052.SmallABudget
