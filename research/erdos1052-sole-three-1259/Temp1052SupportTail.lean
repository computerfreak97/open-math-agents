import Mathlib
/-! A rational upper bound for the tail of the 2,3-smooth terminal factors. -/
namespace Erdos1052.SupportTail

def size (x : ℕ × ℕ) := 2^(x.1+1)*3^x.2

def weight (x : ℕ × ℕ) : ℚ := ((1/2 : ℚ)^(x.1+1))*((1/3 : ℚ)^x.2)

private theorem rectangle_bound (S : Finset (ℕ×ℕ)) : ∑ x∈S,weight x ≤ 3/2 := by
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

def low : Finset (ℕ×ℕ) := ((Finset.range 10) ×ˢ (Finset.range 7)).filter (fun x => size x ≤ 1001)

theorem large_weight_sum (S : Finset (ℕ×ℕ)) (hs : ∀x∈S,1001 < size x) :
    ∑x∈S, weight x ≤ 3/2 - ∑x∈low,weight x := by
  have hd : Disjoint S low := Finset.disjoint_left.mpr fun x hS hL =>
    (not_lt_of_ge (Finset.mem_filter.mp hL).2) (hs x hS)
  have hu := rectangle_bound (S∪low)
  rw [Finset.sum_union hd] at hu
  linarith

theorem product_bound {ι : Type*} [DecidableEq ι] (S : Finset ι) (f : ι→ℚ) (hn : ∀x∈S,0≤f x)
    (hs : ∑x∈S,f x < 1) : ∏x∈S,(1+f x) ≤ 1/(1-∑x∈S,f x) := by
  induction S using Finset.induction_on with
  | empty => norm_num
  | @insert x S hx ih =>
    have hS : ∀ y∈S,0≤f y := fun y hy => hn y (Finset.mem_insert_of_mem hy)
    have hsum : 0≤∑y∈S,f y := Finset.sum_nonneg hS
    have hx0 := hn x (Finset.mem_insert_self _ _)
    rw [Finset.sum_insert hx] at hs
    have hpos : 0 < 1 - ∑y∈S,f y := by linarith
    have ht := ih hS (by linarith)
    rw [Finset.prod_insert hx,Finset.sum_insert hx]
    apply (mul_le_mul_of_nonneg_left ht (by linarith : 0≤1+f x)).trans
    rw [mul_one_div,div_le_div_iff₀ hpos (by linarith)]
    nlinarith [mul_nonneg hx0 hsum,sq_nonneg (f x)]

#print axioms large_weight_sum
#print axioms product_bound
end Erdos1052.SupportTail
