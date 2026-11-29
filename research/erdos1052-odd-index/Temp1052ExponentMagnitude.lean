import Temp1052GlobalIndexBudgets
import Temp1052TwoSidedLog
/-! Many prime factors force the exponent or a power of it below the
quantity 3^s supplied by the binary seed. -/
namespace Erdos1052.ConcreteForest.PerturbedCharge.StrongIndices
set_option maxHeartbeats 4000000
set_option maxRecDepth 15000

theorem magnitude_constraint {nodes:ℕ→Forest} (hn:Expansion nodes) {n k:ℕ} (h:IsUnitaryPerfect n)
    (only:∀q:ℕ,q.Prime ∧ q≠2 ∧ q^2∣n ↔ q=3) (oe:Odd (n.factorization 3)) :
    let e:=n.factorization 3
    let r:=e.primeFactorsList.length
    let s:=physical nodes 3 (2^(n.factorization 2)+1)
    let t:=(3^s).size
    3^s≤e^k → 64*(r-1)*(t-1)+260*k≤(130*t+654*r)*k := by
  intro e r s t large
  have cross:=two_sided_log hn oe
  rw [(physical_supply hn h only).2] at cross
  change 2^260*e^(64*(r-1))≤2^(130*t+654*r) at cross
  have pos : 0<t := Nat.size_pos.mpr (by positivity)
  have lo : 2^(t-1)≤3^s := Nat.lt_size.mp (show t-1<t by omega)
  have power:=Nat.pow_le_pow_left (lo.trans large) (64*(r-1))
  have up:=Nat.pow_le_pow_left cross k
  rw [←pow_mul,←pow_mul] at power
  rw [mul_pow,←pow_mul,←pow_mul,←pow_mul,Nat.mul_comm (64*(r-1)) k] at up
  have full:=(Nat.mul_le_mul_left (2^(260*k)) power).trans up
  rw [←pow_add] at full
  have cmp:=(pow_le_pow_iff_right₀ (by decide : 1<(2:ℕ))).mp full
  rwa [Nat.mul_comm (t-1),Nat.add_comm] at cmp

def power_threshold (i:Fin 7) : ℕ := ([4,6,9,11,13,15,17]:List ℕ)[i.val]?.getD 0

private theorem polynomial_margin (k:Fin 7) {r t:ℕ} (hr:power_threshold k≤r)
    (ht:prefix_cost (power_threshold k)≤t) :
    (130*t+654*r)*(k.val+1)<64*(r-1)*(t-1)+260*(k.val+1) := by
  obtain ⟨i,ri⟩:=Nat.exists_eq_add_of_le hr
  obtain ⟨j,tj⟩:=Nat.exists_eq_add_of_le ht
  subst r
  subst t
  fin_cases k <;> norm_num [power_threshold,prefix_cost,required] <;>
    nlinarith only [Nat.zero_le i,Nat.zero_le j,Nat.zero_le (i*j)]

theorem powers_below_supply {nodes:ℕ→Forest} (hn:Expansion nodes) {n:ℕ} (h:IsUnitaryPerfect n)
    (only:∀q:ℕ,q.Prime ∧ q≠2 ∧ q^2∣n ↔ q=3) (oe:Odd (n.factorization 3)) (k:Fin 7)
    (many:power_threshold k≤(n.factorization 3).primeFactorsList.length) :
    (n.factorization 3)^(k.val+1)<3^physical nodes 3 (2^(n.factorization 2)+1) := by
  have base:=global_prefix_cost hn h only oe
  rw [(physical_supply hn h only).2] at base
  have mono : Monotone prefix_cost := monotone_nat_of_le_succ (fun i => by simp [prefix_cost])
  have margin:=polynomial_margin k many ((mono many).trans base)
  by_contra! large
  exact margin.not_ge (magnitude_constraint (k:=k.val+1) hn h only oe large)

#print axioms magnitude_constraint
#print axioms powers_below_supply
end Erdos1052.ConcreteForest.PerturbedCharge.StrongIndices
