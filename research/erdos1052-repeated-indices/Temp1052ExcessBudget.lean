import Temp1052TotalComponentExcess
import Temp1052ExcessLayer
import Temp1052PureCoverage
/-! Summed abundance losses on nested pure prime indices bound the total
terminal supply for any odd ternary exponent containing a fifteenth power. -/
namespace Erdos1052.RepeatedRoots
open ConcreteForest ConcreteForest.TernaryBlocks Finset
set_option maxRecDepth 18000
set_option maxHeartbeats 4500000
set_option exponentiation.threshold 6000

def jointCost (i:ℕ):ℕ:=if i=0 then 2 else if i=1 then 15 else excessLayer i

theorem pure_excess_sum {nodes:ℕ→Forest} (hn:Expansion nodes) {n p r:ℕ} (hp:IsUnitaryPerfect n)
    (only:∀q:ℕ,q.Prime ∧ q≠2 ∧ q^2∣n ↔ q=3) (oe:Odd (n.factorization 3)) (pp:p.Prime)
    (big:3881 ≤ p) (rl:1 ≤ r) (rh:r ≤ 16) (dv:p^r∣n.factorization 3):
    (∑i∈Finset.range (r+1),jointCost i)<(3^physical nodes 3 (2^(n.factorization 2)+1)).size+26:=by
  let e:=n.factorization 3
  let s:=physical nodes 3 (2^(n.factorization 2)+1)
  let C (i:ℕ):=block (p^i)
  let U (i:ℕ):=physical nodes 2 (C i)
  let A (i:ℕ):=abundance (nodes (C i))
  have pd:p∣e:=(dvd_pow_self p (by omega : r≠0)).trans dv
  have op:=oe.of_dvd_nat pd
  have cn (i:ℕ):C i≠0:=(block_pos (op.pow (n:=i)) dvd_rfl).ne'
  have abund (i:ℕ):1 ≤ A i:=abundance_ge_one (fun q qm=>(node_range hn (C i) (cn i) q qm).1.pos)
  have rule (i:ℕ) (il:i∈Finset.range (r+1)):(jointCost i:ℚ) ≤ U i+26*(A i-1):=by
    have le:i ≤ r:=by simpa using il
    have part:p^i∣e:=(pow_dvd_pow p le).trans dv
    by_cases z:i=0
    · subst i
      have two:physical nodes 2 2=1:=by norm_num [physical,shifts,hn.two,Nat.prime_two.factorization]
      have four:physical nodes 2 4=2:=by rw [show 4=2*2 by decide,physical_mul hn 2 _ _ (by decide) (by decide),two]
      have w:U 0=2:=by simp [U,C,block_one,four]
      rw [w,show jointCost 0=2 by decide]
      have a:=abund 0
      norm_num
      linarith
    by_cases l:i=1
    · subst i
      have cost:=NearSearch.base_fifteen hn hp only op oe (by omega : 877 ≤ p) pd (prime_block pp op)
      have uq:(15:ℚ) ≤ U 1:=by exact_mod_cast (by simpa [U,C] using cost : 15 ≤ U 1)
      rw [show jointCost 1=15 by decide]
      have a:=abund 1
      push_cast
      linarith
    simpa only [jointCost,if_neg z,if_neg l,U,C,A] using layer_excess_cost hn hp only oe pp big (by omega : 2 ≤ i) (by omega : i ≤ 16) part
  have lift:3^(p^r)+1∣3^e+1:=by
    obtain ⟨q,hq⟩:=dv
    change e=p^r*q at hq
    have qq:q∣e:=by rw [hq]; exact dvd_mul_left q (p^r)
    have oq:Odd q:=oe.of_dvd_nat qq
    rw [hq,pow_mul]
    simpa using oq.nat_add_dvd_pow_add_pow (3^(p^r)) 1
  have blocks:=seed_blocks (op.pow (n:=r))
  rw [Nat.divisors_prime_pow pp,Finset.prod_map] at blocks
  change (∏i∈Finset.range (r+1),C i)=3^(p^r)+1 at blocks
  have ab:=seed_component_excess hn hp only C (Finset.range (r+1)) (fun i _=>cn i) (blocks ▸ lift)
  have us:=physical_blocks hn (op.pow (n:=r))
  rw [Nat.divisors_prime_pow pp,Finset.sum_map] at us
  change (∑i∈Finset.range (r+1),U i)=physical nodes 2 (3^(p^r)+1) at us
  have sub:=physical_of_dvd hn 2 (Nat.succ_ne_zero (3^e)) lift
  have balance:physical nodes 2 (3^e+1)=(3^s).size:=(physical_supply hn hp only).2
  have cap:(∑i∈Finset.range (r+1),U i) ≤ (3^s).size:=us.le.trans (sub.trans balance.le)
  have sum:=Finset.sum_le_sum rule
  rw [Finset.sum_add_distrib,←Finset.mul_sum] at sum
  change (∑i∈Finset.range (r+1),(A i-1))<1 at ab
  have realCap:(∑i∈Finset.range (r+1),(U i:ℚ)) ≤ (3^s).size:=by exact_mod_cast cap
  have realCost:(∑i∈Finset.range (r+1),(jointCost i:ℚ))<(3^s).size+26:=by linarith
  exact_mod_cast realCost

theorem supply_from_high_power {nodes:ℕ→Forest} (hn:Expansion nodes) {n p:ℕ} (hp:IsUnitaryPerfect n)
    (only:∀q:ℕ,q.Prime ∧ q≠2 ∧ q^2∣n ↔ q=3) (oe:Odd (n.factorization 3)) (pp:p.Prime):
    let t:=(3^physical nodes 3 (2^(n.factorization 2)+1)).size
    (p^15∣n.factorization 3 → 1275 ≤ t) ∧ (p^16∣n.factorization 3 → 1452 ≤ t):=by
  have high (d:p^15∣n.factorization 3):3881 ≤ p:=by
    rcases pure_window_remaining hp only oe pp d with mem|ub
    · simp only [livePure15,List.mem_cons,List.not_mem_nil,or_false] at mem
      omega
    · omega
  constructor
  · intro d
    have a:=pure_excess_sum hn hp only oe pp (high d) (by decide : 1 ≤ 15) (by decide) d
    rw [show (∑i∈Finset.range (15+1),jointCost i)=1300 by decide +kernel] at a
    omega
  · intro d
    have b:=high ((pow_dvd_pow p (by decide : 15 ≤ 16)).trans d)
    have a:=pure_excess_sum hn hp only oe pp b (by decide : 1 ≤ 16) (by decide) d
    rw [show (∑i∈Finset.range (16+1),jointCost i)=1477 by decide +kernel] at a
    omega

#print axioms pure_excess_sum
#print axioms supply_from_high_power
end Erdos1052.RepeatedRoots
