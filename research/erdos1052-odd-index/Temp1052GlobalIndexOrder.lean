import Temp1052Prefix877
/-! An odd exponent in the sole-repeated-3 family has at most one prime
factor smaller than 877, including multiplicity. -/
namespace Erdos1052.ConcreteForest.PerturbedCharge.StrongIndices
set_option maxHeartbeats 4000000
set_option maxRecDepth 15000

theorem global_order {n : ℕ} (h:IsUnitaryPerfect n)
    (only:∀q:ℕ,q.Prime ∧ q≠2 ∧ q^2∣n ↔ q=3) (oe:Odd (n.factorization 3)) :
    ∃L:List ℕ,(n.factorization 3).primeFactorsList.Perm L ∧ ∀q∈L.tail,877≤q := by
  let e:=n.factorization 3
  let F:=e.primeFactorsList
  have fe : F.prod=e := Nat.prod_primeFactorsList oe.pos.ne'
  have cls (p:ℕ) (pm:p∈F) := BinaryRoot.global_prime_floor h only oe
    (Nat.prime_of_mem_primeFactorsList pm) (Nat.dvd_of_mem_primeFactorsList pm)
  by_cases ex : ∃p∈F,p<877
  · obtain ⟨p,pm,smallP⟩:=ex
    let M:=F.erase p
    have perm : F.Perm (p::M) := List.perm_cons_erase pm
    have eq : p*M.prod=e := perm.prod_eq.symm.trans fe
    refine ⟨_,perm,?_⟩
    intro q qm
    change q∈M at qm
    by_contra! smallQ
    have mp: p∈BinaryRoot.small_prime_indices := (cls p pm).resolve_right (by omega)
    have mq: q∈BinaryRoot.small_prime_indices := (cls q (List.mem_of_mem_erase qm)).resolve_right (by omega)
    apply BinaryRoot.no_small_pair h only oe mp mq
    change p*q∣e
    rw [←eq]
    exact Nat.mul_dvd_mul_left p (List.dvd_prod qm)
  · exact ⟨F,List.Perm.refl _,fun q qm => by
      have orig:=List.mem_of_mem_tail qm
      by_contra! sm
      exact ex ⟨q,orig,sm⟩⟩

theorem global_prefix_cost {nodes:ℕ→Forest} (hn:Expansion nodes) {n:ℕ} (h:IsUnitaryPerfect n)
    (only:∀q:ℕ,q.Prime ∧ q≠2 ∧ q^2∣n ↔ q=3) (oe:Odd (n.factorization 3)) :
    prefix_cost (n.factorization 3).primeFactorsList.length ≤ physical nodes 2 (3^(n.factorization 3)+1) := by
  let e:=n.factorization 3
  let F:=e.primeFactorsList
  obtain ⟨L,perm,big⟩:=global_order h only oe
  have lp : L.prod=e := perm.prod_eq.symm.trans (Nat.prod_primeFactorsList oe.pos.ne')
  have ok (p:ℕ) (pm:p∈L) : 3≤p ∧ Odd p := by
    have orig : p∈F := perm.mem_iff.mpr pm
    have pr:=Nat.prime_of_mem_primeFactorsList orig
    have dv:=Nat.dvd_of_mem_primeFactorsList orig
    have ne : p≠2 := fun eq => oe.not_two_dvd_nat (eq ▸ dv)
    exact ⟨by have:=pr.two_le;omega,pr.odd_of_ne_two ne⟩
  have low:=prefix_weight hn L ok big
  rw [lp,←perm.length_eq] at low
  exact low

theorem composite_large_divisor {n : ℕ} (h:IsUnitaryPerfect n)
    (only:∀q:ℕ,q.Prime ∧ q≠2 ∧ q^2∣n ↔ q=3) (oe:Odd (n.factorization 3))
    (many:2≤(n.factorization 3).primeFactorsList.length) :
    ∃p,p.Prime ∧ 877≤p ∧ p<n.factorization 3 ∧ p∣n.factorization 3 := by
  let e:=n.factorization 3
  obtain ⟨L,perm,big⟩:=global_order h only oe
  have lp : L.prod=e := perm.prod_eq.symm.trans (Nat.prod_primeFactorsList oe.pos.ne')
  rw [perm.length_eq] at many
  cases L with
  | nil => simp at many
  | cons q L =>
    cases L with
    | nil => simp at many
    | cons p T =>
      have mem : p∈e.primeFactorsList := perm.mem_iff.mpr (by simp)
      have m0 : q∈e.primeFactorsList := perm.mem_iff.mpr (by simp)
      have pr:=Nat.prime_of_mem_primeFactorsList mem
      have qr:=(Nat.prime_of_mem_primeFactorsList m0).two_le
      have qb : 877≤p := big p (by simp)
      have eq : q*(p*T.prod)=e := lp
      have nz : 0<T.prod := by by_contra! z;simp [show T.prod=0 by omega] at eq;exact oe.pos.ne' eq.symm
      refine ⟨p,pr,qb,?_,Nat.dvd_of_mem_primeFactorsList mem⟩
      have div : p≤p*T.prod := (Nat.le_mul_of_pos_right p nz)
      nlinarith

#print axioms global_order
#print axioms global_prefix_cost
#print axioms composite_large_divisor
end Erdos1052.ConcreteForest.PerturbedCharge.StrongIndices
