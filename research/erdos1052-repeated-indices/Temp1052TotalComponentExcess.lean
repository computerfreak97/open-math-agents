import Temp1052ForestSubtree
import Temp1052CyclotomicBlocks
/-! Disjoint ternary components share a strict total ordinary-abundance excess
of less than one. -/
namespace Erdos1052.ConcreteForest
open Finset
set_option maxRecDepth 16000
set_option maxHeartbeats 3000000

theorem sum_excess_le_product {nodes:ℕ→Forest} (hn:Expansion nodes) (f:ℕ→ℕ) (S:Finset ℕ)
    (nz:∀i∈S,f i≠0): (∑i∈S,(abundance (nodes (f i))-1))≤abundance (nodes (∏i∈S,f i))-1 :=by
  classical
  have ge (x:ℕ) (xz:x≠0):1≤abundance (nodes x):=abundance_ge_one (fun q qm=>(node_range hn x xz q qm).1.pos)
  induction S using Finset.induction_on with
  | empty => simpa using (sub_nonneg.mpr (ge 1 (by decide)))
  | @insert a S no ih =>
    have nza:=nz a (Finset.mem_insert_self ..)
    have rest:∀i∈S,f i≠0:=fun i im=>nz i (Finset.mem_insert_of_mem im)
    have prodnz:(∏i∈S,f i)≠0:=Finset.prod_ne_zero_iff.mpr rest
    have ga:=ge (f a) nza
    have gb:=ge (∏i∈S,f i) prodnz
    have tail:=ih rest
    rw [Finset.sum_insert no,Finset.prod_insert no,hn.mul _ _ nza prodnz,
       show abundance (nodes (f a)+nodes (∏i∈S,f i))=abundance (nodes (f a))*abundance (nodes (∏i∈S,f i)) by simp [abundance]]
    nlinarith only [tail, mul_nonneg (sub_nonneg.mpr ga) (sub_nonneg.mpr gb)]

theorem seed_component_excess {nodes:ℕ→Forest} (hn:Expansion nodes) {n:ℕ} (h:IsUnitaryPerfect n)
    (only:∀p:ℕ,p.Prime ∧ p≠2 ∧ p^2∣n ↔ p=3) (f:ℕ→ℕ) (S:Finset ℕ)
    (nz:∀i∈S,f i≠0) (div:(∏i∈S,f i)∣3^(n.factorization 3)+1):
    (∑i∈S,(abundance (nodes (f i))-1))<1 :=by
  let N:=3^(n.factorization 3)+1
  have sn:N≠0:=by dsimp [N];positivity
  have pos:∀q∈nodes N,0<q:=(seed_positive hn h only).2
  have ub:=abundance_mono (subtree_of_dvd hn sn div) pos
  obtain ⟨s,t,ter,_,_,cap⟩:=supply hn h only
  have A:=abundance_ge_one pos
  have add:0<(1:ℚ)/3^(n.factorization 3):=by positivity
  change (2:ℚ)^t/3^s=(1+1/(3:ℚ)^(n.factorization 3))*abundance (nodes N) at ter
  have gt:abundance (nodes N)<2:=by
    change (2:ℚ)^t/3^s<2 at cap
    nlinarith only [cap,ter,mul_pos add (lt_of_lt_of_le (by norm_num : (0:ℚ)<1) A)]
  have lower:=sum_excess_le_product hn f S nz
  linarith

#print axioms sum_excess_le_product
#print axioms seed_component_excess
end Erdos1052.ConcreteForest
