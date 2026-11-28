import Temp1052SupportTail
/-! A rational upper bound for the tail of the 2,3-smooth terminal factors. -/
namespace Erdos1052.Support35Tail
set_option maxRecDepth 12000
set_option maxHeartbeats 2000000
open Erdos1052.SupportTail

theorem rectangle_bound (S : Finset (ℕ×ℕ)) : ∑ x∈S,weight x ≤ 3/2 := by
  let I := S.sup Prod.fst+1
  let J := S.sup Prod.snd+1
  have hsub : S ⊆ (Finset.range I) ×ˢ (Finset.range J) := by
    intro x hx; apply Finset.mem_product.mpr
    exact ⟨Finset.mem_range.mpr (Nat.lt_succ_of_le (Finset.le_sup (f:=Prod.fst) hx)),
      Finset.mem_range.mpr (Nat.lt_succ_of_le (Finset.le_sup (f:=Prod.snd) hx))⟩
  have hu := Finset.sum_le_sum_of_subset_of_nonneg hsub (f:=weight) (fun _ _ _ => by unfold weight; positivity)
  have h1 (n : ℕ) : ∑i∈Finset.range n,(1/2:ℚ)^(i+1) = 1-(1/2:ℚ)^n := by
    induction n with
    | zero => norm_num
    | succ n ih => rw [Finset.sum_range_succ,ih,pow_succ]; ring
  have h2 (n : ℕ) : ∑i∈Finset.range n,(1/3:ℚ)^i = (3/2)*(1-(1/3:ℚ)^n) := by
    induction n with
    | zero => norm_num
    | succ n ih => rw [Finset.sum_range_succ,ih,pow_succ]; ring
  have hrow (i : ℕ) : ∑ j∈Finset.range J, weight (i,j) = (1/2:ℚ)^(i+1)*(∑j∈Finset.range J,(1/3:ℚ)^j) := by
    simp [weight,Finset.mul_sum]
  rw [Finset.sum_product] at hu
  simp only [hrow,← Finset.sum_mul] at hu
  apply hu.trans
  apply (mul_le_mul (show ∑i∈Finset.range I,(1/2:ℚ)^(i+1) ≤ 1 by rw [h1]; linarith [show 0≤(1/2:ℚ)^I by positivity])
    (show ∑j∈Finset.range J,(1/3:ℚ)^j ≤ 3/2 by rw [h2]; linarith [show 0≤(1/3:ℚ)^J by positivity])
    (by positivity) (by norm_num)).trans
  norm_num

def extraList : List (ℕ×ℕ) := [(0, 6), (1, 6), (2, 5), (3, 4), (3, 5), (5, 3), (6, 3), (7, 2), (8, 1), (8, 2), (9, 0), (9, 1), (10, 0), (11, 0)]

def extra := extraList.toFinset

theorem extraInfo (x : ℕ×ℕ) (hx : x∈extra) : 1001<size x ∧ ¬(size x-1).Prime := by
  have cert : extraList.all (fun y => decide (1001<size y ∧ ¬(size y-1).Prime)) := by decide +kernel
  exact of_decide_eq_true (List.all_eq_true.mp cert x (List.mem_toFinset.mp hx))

def excluded := low ∪ extra

theorem large_weight_sum (S : Finset (ℕ×ℕ)) (hs : ∀x∈S,1001<size x) (hpr : ∀x∈S,(size x-1).Prime) :
    ∑x∈S, weight x ≤ 3/2 - ∑x∈excluded,weight x := by
  have hd : Disjoint S excluded := by
    apply Finset.disjoint_left.mpr
    intro x hS hbase
    rcases Finset.mem_union.mp hbase with hl | he
    · exact (not_lt_of_ge (Finset.mem_filter.mp hl).2) (hs x hS)
    · exact (extraInfo _ he).2 (hpr x hS)
  have hu := rectangle_bound (S∪excluded)
  rw [Finset.sum_union hd] at hu
  linarith

private theorem weight_eq (x : ℕ×ℕ) : weight x = 1/(size x:ℚ) := by
  simp [weight,size]
  ring

theorem terminal_product (Q : Finset ℕ) (hl : ∀ q∈Q,1000<q)
    (hprime : ∀q∈Q,q.Prime) (hrep : ∀ q∈Q,∃ x, size x=q+1) :
    ∏ q∈Q,((q:ℚ)+1)/((q:ℚ)-1) ≤ 1/(1-(665161/82944000:ℚ)) := by
  classical
  let f (q : ℕ) := if h:q∈Q then Classical.choose (hrep q h) else (0,0)
  have hsize (q : ℕ) (h : q∈Q) : size (f q)=q+1 := by
    simp only [f,dif_pos h]; exact Classical.choose_spec (hrep q h)
  have inj : ∀ q∈Q,∀ p∈Q,f q=f p → q=p := by
    intro q hq p hp heq; have h:=congrArg size heq; rw [hsize q hq,hsize p hp] at h; omega
  have hs : ∀x∈Q.image f,1001<size x := by
    intro x hx; obtain ⟨q,hq,rfl⟩ := Finset.mem_image.mp hx
    rw [hsize q hq]; have := hl q hq; omega
  have hsum := large_weight_sum (Q.image f) hs (by
    intro x hx; obtain ⟨q,hq,rfl⟩ := Finset.mem_image.mp hx
    simpa [hsize q hq] using hprime q hq)
  rw [Finset.sum_image inj] at hsum
  have hone (q : ℕ) (h : q∈Q) : 2/((q:ℚ)-1) ≤ (2+4/1000)*weight (f q) := by
    rw [weight_eq,hsize q h,Nat.cast_add_one,mul_one_div]
    have hhN : 1001 ≤ q := hl q h
    have hh : (1001:ℚ) ≤ q := by exact_mod_cast hhN
    rw [div_le_div_iff₀ (by linarith) (by linarith)]
    norm_num; linarith
  have hb := Finset.sum_le_sum hone
  rw [←Finset.mul_sum] at hb
  have numeric : (2+(4/1000:ℚ))*(3/2-∑x∈excluded,weight x)=(665161/82944000:ℚ) := by decide +kernel
  have hfinal : ∑q∈Q,2/((q:ℚ)-1) ≤ (665161/82944000:ℚ) :=
    hb.trans (numeric ▸ mul_le_mul_of_nonneg_left hsum (by norm_num))
  have hnon : ∀q∈Q,0 ≤ 2/((q:ℚ)-1) := by
    intro q hq;have h : (1000:ℚ)<q := by exact_mod_cast hl q hq
    exact div_nonneg (by norm_num) (by linarith)
  have hprod := product_bound Q (fun q => 2/((q:ℚ)-1)) hnon (by linarith)
  have eq : ∏q∈Q,((q:ℚ)+1)/(q-1) = ∏q∈Q,(1+2/((q:ℚ)-1)) := by
    apply Finset.prod_congr rfl; intro q hq; have h : (1000:ℚ)<q := by exact_mod_cast hl q hq
    field_simp [show (q:ℚ)-1≠0 by linarith]; ring
  rw [eq]
  exact hprod.trans (one_div_le_one_div_of_le (by norm_num) (by linarith))

#print axioms terminal_product
end Erdos1052.Support35Tail
