import Temp1052GlobalIndexOrder
import Temp1052Upper1259S788
import Temp1052Upper1412S884
import Temp1052Upper1433S898
import Temp1052FastUpper776
/-! Terminal-three supply required by the number of prime factors in every odd ternary exponent. -/
namespace Erdos1052.ConcreteForest.PerturbedCharge.StrongIndices
set_option maxHeartbeats 4000000
set_option maxRecDepth 20000
set_option exponentiation.threshold 5000

def supply_by_factors (r:Fin 19) : ℕ :=
  ([1,3,8,19,35,58,86,121,161,208,261,320,385,456,533,616,706,801,903]:List ℕ)[r.val]?.getD 0

theorem global_supply_by_factors {nodes:ℕ→Forest} (hn:Expansion nodes) {n:ℕ} (h:IsUnitaryPerfect n)
    (only:∀q:ℕ,q.Prime ∧ q≠2 ∧ q^2∣n ↔ q=3) (oe:Odd (n.factorization 3)) (k:Fin 19)
    (low:k.val≤(n.factorization 3).primeFactorsList.length) :
    supply_by_factors k ≤ physical nodes 3 (2^(n.factorization 2)+1) := by
  let s:=physical nodes 3 (2^(n.factorization 2)+1)
  have bound:=global_prefix_cost hn h only oe
  rw [(physical_supply hn h only).2] at bound
  have mono : Monotone prefix_cost := monotone_nat_of_le_succ (fun i => by simp [prefix_cost])
  have need:= (mono low).trans bound
  change prefix_cost k.val ≤ (3^s).size at need
  have tab : ∀k:Fin 19, (3^(supply_by_factors k-1)).size < prefix_cost k.val := by decide +kernel
  by_contra! small_s
  change s<supply_by_factors k at small_s
  have upper:=Nat.size_le_size (Nat.pow_le_pow_right (by decide : 0<3) (show s ≤ supply_by_factors k-1 by omega))
  exact (Nat.not_lt_of_ge need) (upper.trans_lt (tab k))

theorem four_binary_counts {nodes:ℕ→Forest} (hn:Expansion nodes) {n:ℕ} (h:IsUnitaryPerfect n)
    (only:∀q:ℕ,q.Prime ∧ q≠2 ∧ q^2∣n ↔ q=3) (oe:Odd (n.factorization 3)) :
    let a:=n.factorization 2
    let r:=(n.factorization 3).primeFactorsList.length
    (a=1259 → r≤16) ∧ (a=1268 → r≤16) ∧ (a=1412 → r≤17) ∧ (a=1433 → r≤17) := by
  let a:=n.factorization 2
  let r:=(n.factorization 3).primeFactorsList.length
  have at17 (z:17≤r):801≤physical nodes 3 (2^a+1) := global_supply_by_factors hn h only oe ⟨17,by decide⟩ z
  have at18 (z:18≤r):903≤physical nodes 3 (2^a+1) := global_supply_by_factors hn h only oe ⟨18,by decide⟩ z
  refine ⟨?_,?_,?_,?_⟩
  · intro eq
    change a=1259 at eq
    have up:=UnrestrictedRoot.upper1259Supply hn h only eq
    by_contra! many
    have val:=at17 many
    rw [eq] at val
    omega
  · intro eq
    change a=1268 at eq
    have up:=Reverse.supply_1268_le_776 hn h only eq
    by_contra! many
    have val:=at17 many
    rw [eq] at val
    omega
  · intro eq
    change a=1412 at eq
    have up:=UnrestrictedRoot.upper1412Supply hn h only eq
    by_contra! many
    have val:=at18 many
    rw [eq] at val
    omega
  · intro eq
    change a=1433 at eq
    have up:=UnrestrictedRoot.upper1433Supply hn h only eq
    by_contra! many
    have val:=at18 many
    rw [eq] at val
    omega

#print axioms global_supply_by_factors
#print axioms four_binary_counts
end Erdos1052.ConcreteForest.PerturbedCharge.StrongIndices
