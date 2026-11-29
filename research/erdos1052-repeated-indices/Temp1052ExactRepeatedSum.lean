import Temp1052DivisorMultiplicity
/-! The exact total excess multiplicity summed over all divisors. -/
namespace Erdos1052.ConcreteForest.TernaryBlocks
open Finset
set_option maxHeartbeats 4500000

theorem triangular (h:ℕ):2*(∑i∈Finset.range (h+1),(i-1))=h*(h-1):=by
  induction h with
  | zero => decide
  | succ h ih =>
    rw [Finset.sum_range_succ,Nat.mul_add,ih]
    cases h <;> simp <;> ring

theorem summed_repeat_identity {e:ℕ} (nz:e≠0):
    2*(∑d∈e.divisors,repeatCount d)=
      ∑p∈e.primeFactors,((ordCompl[p] e).divisors.card*(e.factorization p)*(e.factorization p-1)):=by
  classical
  have ext (d:ℕ) (dm:d∈e.divisors):
      repeatCount d=∑p∈e.primeFactors,(d.factorization p-1):=by
    apply Finset.sum_subset (Nat.primeFactors_mono (Nat.dvd_of_mem_divisors dm) nz)
    intro p pm off
    have nd:¬p∣d:=fun dd=>off (Nat.mem_primeFactors.mpr ⟨Nat.prime_of_mem_primeFactors pm,dd,(Nat.pos_of_mem_divisors dm).ne'⟩)
    simp [Nat.factorization_eq_zero_of_not_dvd nd]
  rw [Finset.sum_congr rfl ext,Finset.sum_comm,Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro p pm
  have eq:=divisor_layers nz (Nat.prime_of_mem_primeFactors pm) (fun i=>i-1)
  dsimp only at eq
  rw [eq]
  have tri:=triangular (e.factorization p)
  nlinarith only [congrArg (fun z=>(ordCompl[p] e).divisors.card*z) tri]

theorem exact_repeated_budget {nodes:ℕ→Forest} (hn:Expansion nodes) {n:ℕ} (h:IsUnitaryPerfect n)
    (only:∀q:ℕ,q.Prime ∧ q≠2 ∧ q^2∣n ↔ q=3) (oe:Odd (n.factorization 3)):
    let e:=n.factorization 3
    let s:=physical nodes 3 (2^(n.factorization 2)+1)
    9*(∑p∈e.primeFactors,((ordCompl[p] e).divisors.card*(e.factorization p)*(e.factorization p-1)))≤
      2*((3^s).size+e.divisors.card) :=by
  let e:=n.factorization 3
  have eq:=summed_repeat_identity (e:=e) oe.pos.ne'
  have b:=repeat_sum hn h only oe
  change 9*(∑d∈e.divisors,repeatCount d)≤_ at b
  dsimp only
  change 9*(∑p∈e.primeFactors,((ordCompl[p] e).divisors.card*(e.factorization p)*(e.factorization p-1)))≤_
  rw [←eq]
  omega

#print axioms summed_repeat_identity
#print axioms exact_repeated_budget
end Erdos1052.ConcreteForest.TernaryBlocks
