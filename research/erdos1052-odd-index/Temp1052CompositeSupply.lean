import Temp1052BaseIndexRank
import Temp1052NearSixteen
import Temp1052GlobalIndexOrder
/-! Every composite odd exponent carries a large-index initial cofactor and
a proper companion. Their charges are disjoint and additive. -/
namespace Erdos1052.ConcreteForest.PerturbedCharge.StrongIndices
set_option maxHeartbeats 3000000
set_option exponentiation.threshold 3000

theorem initial_eight {nodes:ℕ→Forest} (hn: Expansion nodes) {d C:ℕ}
    (od:Odd d) (high:877≤d) (eq:3^d+1=4*C) : 8≤physical nodes 2 C := by
  let u:=physical nodes 2 C
  by_contra! bad
  change u<8 at bad
  have ctrl:=(base_index_rank hn od (by omega : 3≤d) eq).2
  have bpow : 2^(u+2)≤3^6 := (Nat.pow_le_pow_right (by decide : 0<2) (by omega : u+2≤9)).trans (by decide)
  have low:=ctrl 4 6 (by change 5*u+1≤3^4;norm_num;omega) bpow
  change d-1+4≤(6+4)*2^(u-1) at low
  have up:=Nat.pow_le_pow_right (by decide : 0<2) (by omega : u-1≤6)
  norm_num at low up
  omega

theorem composite_supply {nodes:ℕ→Forest} (hn:Expansion nodes) {n:ℕ} (h:IsUnitaryPerfect n)
    (only:∀q:ℕ,q.Prime ∧ q≠2 ∧ q^2∣n ↔ q=3) (oe:Odd (n.factorization 3))
    (many:2≤(n.factorization 3).primeFactorsList.length) :
    16≤physical nodes 3 (2^(n.factorization 2)+1) := by
  let e:=n.factorization 3
  obtain ⟨d,pr,high,proper,dv⟩:=composite_large_divisor h only oe many
  have od:=pr.odd_of_ne_two (by omega)
  have phase:=BinaryRoot.odd_divisor_phase oe pr.pos dv
  have divides : 3^d+1∣3^e+1 := by
    simpa [Nat.add_comm] using OMA.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1.one_add_pow_dvd_of_odd_mul (z:=3) phase
  obtain ⟨W,fac⟩:=divides
  have nz : W≠0 := fun z=>Nat.succ_ne_zero (3^e) (by simpa [z] using fac)
  have div4 : 4∣3^d+1 := by
    have old:=od.nat_add_dvd_pow_add_pow 3 1
    simpa using old
  obtain ⟨C,eq⟩:=div4
  have cn : C≠0 := fun z=>Nat.succ_ne_zero (3^d) (by simpa [z] using eq)
  have base:=initial_eight hn od high eq
  have tail:=NearSearch.sixteen hn h only od oe high proper dv fac
  have two : physical nodes 2 2=1 := by norm_num [physical,shifts,hn.two,Nat.prime_two.factorization]
  have four : physical nodes 2 4=2 := by rw [show 4=2*2 by decide,physical_mul hn 2 _ _ (by decide) (by decide),two]
  have split:=congrArg (physical nodes 2) fac
  rw [physical_mul hn 2 _ _ (Nat.succ_ne_zero _) nz] at split
  change physical nodes 2 (3^e+1)=physical nodes 2 (3^d+1)+physical nodes 2 W at split
  rw [eq,physical_mul hn 2 _ _ (by decide) cn,four] at split
  have width:= (physical_supply hn h only).2
  let s:=physical nodes 3 (2^(n.factorization 2)+1)
  change physical nodes 2 (3^e+1)=(3^s).size at width
  change 16 ≤ s
  by_contra! lo
  have up:=Nat.size_le_size (Nat.pow_le_pow_right (by decide : 0<3) (by omega : s≤15))
  have smallv : (3^15).size=24 := by decide +kernel
  omega

#print axioms initial_eight
#print axioms composite_supply
end Erdos1052.ConcreteForest.PerturbedCharge.StrongIndices
