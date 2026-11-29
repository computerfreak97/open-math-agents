import Temp1052RepeatedLinear
/-! Pair each divisor with its complement and sum the unrestricted cost of
all repeated occurrences. -/
namespace Erdos1052.ConcreteForest.TernaryBlocks
open Finset
set_option maxHeartbeats 4000000

theorem repeat_count_identity (d:ℕ): repeatCount d+d.primeFactors.card=d.primeFactorsList.length :=by
  have total:(∑p∈d.primeFactors,d.factorization p)=d.primeFactorsList.length:=by
    simpa only [Nat.primeFactorsList_count_eq,Nat.toFinset_factors] using List.sum_toFinset_count_eq_length d.primeFactorsList
  rw [←total,repeatCount,show d.primeFactors.card=(∑_p∈d.primeFactors,(1:ℕ)) by simp,←Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro p pm
  have v:0 < d.factorization p:=(Nat.prime_of_mem_primeFactors pm).factorization_pos_of_dvd
    (Nat.mem_primeFactors.mp pm).2.2 (Nat.dvd_of_mem_primeFactors pm)
  omega

theorem divisor_multiplicity (e:ℕ) (nz:e≠0):
    e.divisors.card*e.primeFactorsList.length=2*(∑d∈e.divisors,d.primeFactorsList.length):=by
  have each:∀d∈e.divisors,d.primeFactorsList.length+(e/d).primeFactorsList.length=e.primeFactorsList.length:=by
    intro d dm
    have dd:=Nat.dvd_of_mem_divisors dm
    have eq:=Nat.mul_div_cancel' dd
    have q:e/d≠0:=by intro z;rw [z,mul_zero] at eq;exact nz eq.symm
    have sizes:=ArithmeticFunction.cardFactors_mul (Nat.pos_of_mem_divisors dm).ne' q
    rw [eq] at sizes
    exact sizes.symm
  have sum:=Finset.sum_congr rfl each
  rw [Finset.sum_add_distrib,Nat.sum_div_divisors e (fun x=>x.primeFactorsList.length)] at sum
  simpa [two_mul] using sum.symm

theorem weighted_shape {nodes:ℕ→Forest} (hn:Expansion nodes) {n:ℕ} (h:IsUnitaryPerfect n)
    (only:∀q:ℕ,q.Prime ∧ q≠2 ∧ q^2∣n ↔ q=3) (oe:Odd (n.factorization 3)):
    let e:=n.factorization 3
    let s:=physical nodes 3 (2^(n.factorization 2)+1)
    9*e.primeFactorsList.length*e.divisors.card ≤
      2*(3^s).size+(18*e.primeFactors.card+2)*e.divisors.card := by
  let e:=n.factorization 3
  let s:=physical nodes 3 (2^(n.factorization 2)+1)
  have cost:=repeat_sum hn h only oe
  change 9*(∑d∈e.divisors,repeatCount d)≤(3^s).size+e.divisors.card at cost
  have tot:=divisor_multiplicity e oe.pos.ne'
  have sum:=Finset.sum_congr (s₁:=e.divisors) rfl (fun d _=>repeat_count_identity d)
  rw [Finset.sum_add_distrib] at sum
  have upper:=Finset.sum_le_sum (s:=e.divisors) (fun d dm=>Finset.card_le_card (Nat.primeFactors_mono (Nat.dvd_of_mem_divisors dm) oe.pos.ne'))
  simp only [Finset.sum_const,smul_eq_mul] at upper
  change 9*e.primeFactorsList.length*e.divisors.card ≤ 2*(3^s).size+(18*e.primeFactors.card+2)*e.divisors.card
  nlinarith only [cost,tot,sum,upper]

#print axioms divisor_multiplicity
#print axioms weighted_shape
end Erdos1052.ConcreteForest.TernaryBlocks
