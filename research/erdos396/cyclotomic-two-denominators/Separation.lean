import Mathlib

open Polynomial
open scoped BigOperators

namespace Erdos396.CyclotomicSeparation

variable {F : Type*} [Field F]

/-- The two arguments are in the same twice-odd cyclotomic order when they are
the negatives of an odd-order root of unity and its square. -/
noncomputable def conjugateDifference (f : F[X]) : F[X] := f - f.comp (-(X ^ 2))

theorem degree_conjugateDifference {f : F[X]} (hf : 0 < f.natDegree) :
    (conjugateDifference f).natDegree = 2 * f.natDegree := by
  have hcomp : (f.comp (-(X ^ 2))).natDegree = 2 * f.natDegree := by
    simp [Polynomial.natDegree_comp, Nat.mul_comm]
  have hbig : f.natDegree < (f.comp (-(X ^ 2))).natDegree := by omega
  exact (Polynomial.natDegree_sub_eq_right_of_natDegree_lt hbig).trans hcomp

/-- One point in the supplied root set avoids the top factor and separates all
listed quotient values from the values at its conjugate. -/
theorem exists_common_separating_root {ι : Type*} (s : Finset ι)
    (roots : Finset F) (top : F[X]) (p : ι → F[X])
    (htop : top ≠ 0) (hpos : ∀ i ∈ s, 0 < (p i).natDegree)
    (hsize : top.natDegree + ∑ i ∈ s, 2*(p i).natDegree < roots.card) :
    ∃ z ∈ roots, top.eval z ≠ 0 ∧ ∀ i ∈ s, (p i).eval z ≠ (p i).eval (-(z^2)) := by
  classical
  let q := fun i => conjugateDifference (p i)
  have qdeg (i) (hi : i ∈ s) : (q i).natDegree = 2*(p i).natDegree :=
    degree_conjugateDifference (hpos i hi)
  have qne (i) (hi : i ∈ s) : q i ≠ 0 := by
    intro h
    have h1 := qdeg i hi
    rw [h, natDegree_zero] at h1
    have := hpos i hi
    omega
  let bad := top * ∏ i ∈ s, q i
  have hprod : ∏ i ∈ s, q i ≠ 0 := Finset.prod_ne_zero_iff.mpr qne
  have hbad : bad ≠ 0 := mul_ne_zero htop hprod
  have hdeg : bad.natDegree < roots.card := by
    dsimp [bad]
    rw [natDegree_mul htop hprod, natDegree_prod s q qne,
      Finset.sum_congr rfl qdeg]
    exact hsize
  by_contra! h
  apply (not_le_of_gt hdeg)
  apply Polynomial.card_le_degree_of_subset_roots
  intro z hz
  apply (Polynomial.mem_roots hbad).mpr
  change bad.eval z = 0
  dsimp [bad]
  rw [eval_mul, eval_prod]
  by_cases h0 : top.eval z = 0
  · simp [h0]
  · obtain ⟨i, hi, he⟩ := h z hz h0
    have hzq : (q i).eval z = 0 := by
      simpa [q, conjugateDifference, eval_comp] using sub_eq_zero.mpr he
    rw [Finset.prod_eq_zero hi hzq, mul_zero]

/-- Changing just one argument creates a nonzero Fourier coefficient at one
of the two tuples, provided its weight is nonzero. -/
theorem one_coordinate_detects {ι : Type*} [DecidableEq ι] (s : Finset ι) (i : ι)
    (hi : i ∈ s) (x y : ι → F) (w : ι → F) (hw : w i ≠ 0) (hd : x i ≠ y i) :
    (∑ a ∈ s, w a * x a) ≠ 0 ∨
    (∑ a ∈ s, w a * Function.update x i (y i) a) ≠ 0 := by
  classical
  by_contra! h
  have hfirst := Finset.add_sum_erase s (fun a => w a * x a) hi
  have hsecond := Finset.add_sum_erase s (fun a => w a * Function.update x i (y i) a) hi
  have heq : (∑ a ∈ s.erase i, w a * Function.update x i (y i) a) =
      ∑ a ∈ s.erase i, w a * x a := by
    apply Finset.sum_congr rfl
    intro a ha
    rw [Function.update_of_ne (Finset.mem_erase.mp ha).1]
  rw [Function.update_self, heq, h.2] at hsecond
  rw [h.1] at hfirst
  exact hd (mul_left_cancel₀ hw (by linear_combination hfirst - hsecond))

#print axioms exists_common_separating_root
#print axioms one_coordinate_detects
end Erdos396.CyclotomicSeparation
