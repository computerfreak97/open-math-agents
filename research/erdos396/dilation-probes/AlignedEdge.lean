import Mathlib

namespace Erdos396.AlignedEdge

private theorem valuationBalance {p : ℕ} [Fact p.Prime] (x y : ℕ) :
    padicValNat p ((x+y).choose y) + padicValNat p x.factorial + padicValNat p y.factorial =
      padicValNat p (x+y).factorial := by
  have hz := (Nat.choose_pos (Nat.le_add_left y x)).ne'
  rw [← Nat.add_choose_mul_factorial_mul_factorial x y,
      padicValNat.mul (Nat.mul_ne_zero hz (Nat.factorial_ne_zero _)) (Nat.factorial_ne_zero _),
      padicValNat.mul hz (Nat.factorial_ne_zero _)]

/-- Removing one trailing zero digit of an addend preserves every carry above it. -/
theorem removeAlignedDigit {p : ℕ} [Fact p.Prime] (x y : ℕ) :
    padicValNat p ((x+p*y).choose (p*y)) = padicValNat p ((x/p+y).choose y) := by
  have hp : p.Prime := Fact.out
  have a := valuationBalance (p := p) x (p*y)
  have b := valuationBalance (p := p) (x/p) y
  rw [← padicValNat_mul_div_factorial (p := p) (x+p*y),
    Nat.add_mul_div_left _ _ hp.pos, padicValNat_factorial_mul] at a
  rw [← padicValNat_mul_div_factorial (p := p) x, padicValNat_factorial_mul,
      padicValNat_factorial_mul] at a
  omega

/-- Repeated alignment evaluates the edge binomial solely on the two high quotients. -/
theorem removeAlignedPower {p : ℕ} [Fact p.Prime] (x y k : ℕ) :
    padicValNat p ((x+p^k*y).choose (p^k*y)) =
      padicValNat p ((x/p^k+y).choose y) := by
  induction k generalizing x with
  | zero => simp
  | succ k ih =>
    rw [pow_succ', Nat.mul_assoc, removeAlignedDigit, ih, Nat.div_div_eq_div_mul]

/-- The diagonal neighbor differs from its boundary-edge coefficient by exactly two. -/
theorem diagonalNeighbor (m : ℕ) :
    (m+1).centralBinom = 2*((m+1+m).choose m) := by
  have hs : (m+1+m).choose (m+1) = (m+1+m).choose m := by
    rw [← Nat.choose_symm (show m ≤ m+1+m by omega)]
    congr 1; omega
  change (2*(m+1)).choose (m+1) = _
  rw [show 2*(m+1)=m+1+m+1 by omega, Nat.choose_succ_succ, hs]
  omega

#print axioms removeAlignedPower
#print axioms diagonalNeighbor
end Erdos396.AlignedEdge
