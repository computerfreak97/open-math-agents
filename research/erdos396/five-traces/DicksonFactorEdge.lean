import Mathlib

namespace DicksonFactorEdge

def trace (x : ℤ) : ℕ → ℤ
  | 0 => 2
  | 1 => x
  | n + 2 => x * trace x (n+1) - trace x n

lemma consecutive {x : ℤ} (hx : 3 ≤ x) (n : ℕ) :
    2 ≤ trace x n ∧ trace x n ≤ trace x (n+1) := by
  induction n with
  | zero => change 2 ≤ (2 : ℤ) ∧ 2 ≤ x; omega
  | succ n ih =>
    obtain ⟨hlo, hstep⟩ := ih
    have hpos : 0 ≤ trace x (n+1) := by omega
    constructor
    · omega
    · change trace x (n+1) ≤ x * trace x (n+1) - trace x n
      nlinarith [mul_nonneg (show 0 ≤ x-2 by omega) hpos]

theorem outside_bound {x : ℤ} (hx : 3 ≤ x) {m : ℕ} (hm : 3 ≤ m) :
    18 ≤ trace x m := by
  have hmono := monotone_nat_of_le_succ (fun n => (consecutive hx n).2)
  have hthird : 18 ≤ trace x 3 := by
    change 18 ≤ x * (x*x-2)-x
    nlinarith [mul_nonneg (show 0 ≤ x-3 by omega)
      (show 0 ≤ x*x + 3*x + 6 by nlinarith [sq_nonneg x])]
  exact hthird.trans (hmono hm)

#print axioms outside_bound
end DicksonFactorEdge
