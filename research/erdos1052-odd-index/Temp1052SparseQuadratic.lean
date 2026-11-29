import Temp1052GlobalIndexOrder
import Temp1052CompanionLogCost
/-! In the sole-repeated-3 family the large least possible nonexceptional
prime multiplier gives a uniform quadratic lower bound on terminal supply. -/
namespace Erdos1052.ConcreteForest.PerturbedCharge.StrongIndices
set_option maxHeartbeats 4000000
set_option maxRecDepth 15000
set_option exponentiation.threshold 5000
private theorem min_product (L:List ℕ) (all:∀q∈L,877≤q) : 877^L.length≤L.prod := by
  induction L with
  | nil => simp
  | cons q L ih =>
    simp only [List.length_cons,List.prod_cons,pow_succ]
    rw [Nat.mul_comm (877^L.length)]
    exact Nat.mul_le_mul (all q (by simp)) (ih (fun p pm=>all p (List.mem_cons_of_mem _ pm)))

theorem sparse_list {nodes : ℕ → Forest} (hn : Expansion nodes) (L : List ℕ)
    (ok : ∀q∈L,3≤q ∧ Odd q) (tailbig:∀q∈L.tail,877≤q) :
    625*L.length^2+260 ≤ 130*physical nodes 2 (3^L.prod+1)+1279*L.length := by
  induction L with
  | nil =>
    have two : physical nodes 2 2=1 := by norm_num [physical,shifts,hn.two,Nat.prime_two.factorization]
    have four : physical nodes 2 4=2 := by rw [show 4=2*2 by decide,physical_mul hn 2 _ _ (by decide) (by decide),two]
    norm_num [four]
  | cons q L ih =>
    let d:=L.prod
    let r:=L.length
    have older (p:ℕ) (pm:p∈L):3≤p ∧ Odd p := ok p (List.mem_cons_of_mem _ pm)
    have big (p:ℕ) (pm:p∈L):877≤p := tailbig p pm
    have prev:=ih older (fun p pm=>big p (List.mem_of_mem_tail pm))
    have od : Odd d := (odd_index_list hn L older).1
    have lo:877^r≤d := min_product L big
    have ⟨qbig,oq⟩:=ok q (by simp)
    change 625*r^2+260 ≤ 130*physical nodes 2 (3^d+1)+1279*r at prev
    have dp:=od.pos
    have proper : d<q*d := by nlinarith
    have large : d-1≤q*d-d := by have := Nat.mul_le_mul_right d qbig;omega
    have phase:=BinaryRoot.odd_divisor_phase (oq.mul od) dp (dvd_mul_left d q)
    have divides : 3^d+1 ∣ 3^(q*d)+1 := by
      simpa [Nat.add_comm] using OMA.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1.one_add_pow_dvd_of_odd_mul (z:=3) phase
    obtain ⟨W,fac⟩:=divides
    have nz : W≠0 := fun z => Nat.succ_ne_zero (3^(q*d)) (by simpa [z] using fac)
    let u:=physical nodes 2 W
    have bound:=logarithmic_index hn od (oq.mul od) proper fac large
    change d^64≤2^(65*u+327) at bound
    have smaller:=Nat.pow_le_pow_left lo 64
    have rad:=Nat.pow_le_pow_left (by decide +kernel : 2^625≤(877:ℕ)^64) r
    rw [←pow_mul,←pow_mul] at rad
    rw [←pow_mul,Nat.mul_comm r 64] at smaller
    have slope:625*r≤65*u+327 :=
      (pow_le_pow_iff_right₀ (by decide : 1<(2:ℕ))).mp ((rad.trans smaller).trans bound)
    have split:=congrArg (physical nodes 2) fac
    rw [physical_mul hn 2 _ _ (Nat.succ_ne_zero _) nz] at split
    change physical nodes 2 (3^(q*d)+1)=physical nodes 2 (3^d+1)+u at split
    change 625*(r+1)^2+260≤130*physical nodes 2 (3^(q*d)+1)+1279*(r+1)
    rw [split]
    nlinarith

theorem sparse_exponent_quadratic {nodes:ℕ→Forest} (hn:Expansion nodes) {n:ℕ} (h:IsUnitaryPerfect n)
    (only:∀q:ℕ,q.Prime ∧ q≠2 ∧ q^2∣n ↔ q=3) (oe:Odd (n.factorization 3)) :
    let r:=(n.factorization 3).primeFactorsList.length
    let s:=physical nodes 3 (2^(n.factorization 2)+1)
    625*r^2+260≤130*(3^s).size+1279*r := by
  let e:=n.factorization 3
  obtain ⟨L,perm,big⟩:=global_order h only oe
  have lp : L.prod=e := perm.prod_eq.symm.trans (Nat.prod_primeFactorsList oe.pos.ne')
  have ok (p:ℕ) (pm:p∈L) : 3≤p ∧ Odd p := by
    have orig:=perm.mem_iff.mpr pm
    have pr:=Nat.prime_of_mem_primeFactorsList orig
    have dv:=Nat.dvd_of_mem_primeFactorsList orig
    have ne : p≠2 := fun eq => oe.not_two_dvd_nat (eq ▸ dv)
    exact ⟨by have:=pr.two_le;omega,pr.odd_of_ne_two ne⟩
  have val:=sparse_list hn L ok big
  rw [lp,←perm.length_eq,(physical_supply hn h only).2] at val
  exact val

#print axioms sparse_list
#print axioms sparse_exponent_quadratic
end Erdos1052.ConcreteForest.PerturbedCharge.StrongIndices
