import Temp1052ThirtyFive
/-! Extract the simple-prime balance without carrying numerical sieve hypotheses. -/
namespace Erdos1052.BinarySieve
open OMA.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1
theorem only_three_balance {n : ℕ} (h : Erdos1052.IsUnitaryPerfect n)
    (hiff : ∀p,p.Prime ∧ p≠2 ∧ p^2∣n ↔ p=3) :
    ∃P : Finset ℕ,(∀p∈P,p.Prime ∧ p≠2) ∧
      (2^(n.factorization 2)+1)*(1+3^(n.factorization 3))*∏p∈P,(p+1) =
        2^(n.factorization 2+1)*3^(n.factorization 3)*∏p∈P,p := by
  have hn0 : n ≠ 0 := h.2.ne'
  have hs : ∀ r ∈ n.primeFactors, r ≠ 2 → r ≠ 3 → n.factorization r = 1 := by
    intro r hr hr2 hr3
    have hrp := Nat.prime_of_mem_primeFactors hr
    have hpos := hrp.factorization_pos_of_dvd hn0 (Nat.dvd_of_mem_primeFactors hr)
    have : ¬ 2 ≤ n.factorization r := fun he =>
      hr3 ((hiff r).mp ⟨hrp, hr2, (hrp.pow_dvd_iff_le_factorization hn0).mpr he⟩)
    omega
  have h3sq := (hiff 3).mpr rfl
  have he2 : 2 ≤ n.factorization 3 :=
    (Nat.prime_three.pow_dvd_iff_le_factorization hn0).mp h3sq.2.2
  have h3n : 3 ∣ n := Nat.dvd_of_factorization_pos (by omega)
  have h3pf : 3 ∈ n.primeFactors := Nat.mem_primeFactors.mpr ⟨Nat.prime_three, h3n, hn0⟩
  obtain ⟨hP, E⟩ := kernel_balance_one h h3pf (by norm_num) hs
  exact ⟨_,hP,E⟩
end Erdos1052.BinarySieve
