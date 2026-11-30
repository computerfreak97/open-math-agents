import Mathlib
open Finset
namespace Erdos1052.SubstochasticEscape
variable {ι : Type*} [Fintype ι]
def step (B : ι → ι → ℝ) (f : ι → ℝ) (x : ι) : ℝ := ∑ y, B x y*f y
def survival (B : ι → ι → ℝ) : ℕ → ι → ℝ
  | 0 => fun _ => 1
  | n+1 => step B (survival B n)

def escape (B : ι → ι → ℝ) : ℕ → ι → Prop
  | 0,x => step B (fun _ => 1) x < 1
  | n+1,x => step B (fun _ => 1) x < 1 ∨ ∃ y, 0 < B x y ∧ escape B n y

theorem survival_le {B : ι → ι → ℝ} (pos : ∀ x y, 0 ≤ B x y)
    (rows:∀x, step B (fun _ => 1) x ≤ 1) (n : ℕ) (x : ι) :
    survival B n x ≤ 1 := by
  induction n generalizing x with
  | zero => exact le_rfl
  | succ n ih =>
    exact le_trans (Finset.sum_le_sum (fun y _ => mul_le_mul_of_nonneg_left (ih y) (pos x y))) (rows x)

theorem strict_of_escape {B : ι → ι → ℝ} (pos : ∀ x y, 0 ≤ B x y)
    (rows:∀x, step B (fun _ => 1) x ≤ 1) (n : ℕ) (x : ι) (path : escape B n x) :
    survival B (n+1) x < 1 := by
  induction n generalizing x with
  | zero => exact path
  | succ n ih =>
    rcases path with stop | ⟨y,edge,after⟩
    · exact lt_of_le_of_lt (Finset.sum_le_sum (fun a _ =>
        mul_le_mul_of_nonneg_left (survival_le pos rows _ a) (pos x a))) stop
    · exact lt_of_lt_of_le (Finset.sum_lt_sum
        (fun a _ => mul_le_mul_of_nonneg_left (survival_le pos rows _ a) (pos x a))
        ⟨y,Finset.mem_univ _,mul_lt_mul_of_pos_left (ih y after) edge⟩) (rows x)

def cap (B : ι → ι → ℝ) (n : ℕ) (x : ι) : ℝ := ∑ j ∈ range (n+1), survival B j x

theorem step_cap (B : ι → ι → ℝ) (n : ℕ) (x : ι) :
    step B (cap B n) x + 1 = cap B n x + survival B (n+1) x := by
  induction n with
  | zero => simp [cap,survival,step,add_comm]
  | succ n ih =>
    have h (y:ι) : cap B (n+1) y=cap B n y+survival B (n+1) y:=by
      exact sum_range_succ _ _
    simp only [step,h,mul_add,sum_add_distrib] at *
    linarith [show (∑ y, B x y*survival B (n+1) y)=survival B (n+2) x from rfl]

theorem contracting_cap {B : ι → ι → ℝ} (pos : ∀ x y, 0 ≤ B x y)
    (rows:∀x, step B (fun _ => 1) x ≤ 1) {n : ℕ} (paths : ∀ x,escape B n x) :
    ∀ x,step B (cap B n) x < cap B n x := by
  intro x
  linarith [step_cap B n x,strict_of_escape pos rows n x (paths x)]

#print axioms contracting_cap
end Erdos1052.SubstochasticEscape
