import Mathlib

namespace PositiveTraceDigits

def lowerHalf (p n : ℕ) : Prop := ∀ i : ℕ, 2 * (n % p ^ i) < p ^ i

private theorem pushDigit {p d n : ℕ} (_hp : 0 < p) (hd : 2*d < p)
    (hn : lowerHalf p n) : lowerHalf p (d+p*n) := by
  intro i
  cases i with
  | zero => rw [pow_zero, Nat.mod_one]; omega
  | succ i =>
    have hs := Nat.succ_le_of_lt (hn i)
    have hh : 2*(d+p*(n % p^i)) < p*p^i := by
      nlinarith [Nat.mul_le_mul_left p hs]
    have hmod : d+p*n = (d+p*(n % p^i)) + (p*p^i)*(n/p^i) := by
      have h := Nat.mod_add_div n (p^i)
      nlinarith [congrArg (fun y : ℕ => p*y) h]
    rw [hmod, pow_succ', Nat.add_mul_mod_self_left,
      Nat.mod_eq_of_lt (by omega : d+p*(n % p^i) < p*p^i)]
    exact hh

private theorem timesPower {p n : ℕ} (hp : 0 < p) (hn : lowerHalf p n) (s : ℕ) :
    lowerHalf p (p^s*n) := by
  induction s with
  | zero => simpa using hn
  | succ s ih =>
    simpa [pow_succ', mul_assoc] using (pushDigit hp (show 2*0 < p by omega) ih)

/-- Integers stored in blocks of a given radix, starting with the low block. -/
def value (b : ℕ) : List ℕ → ℕ
  | [] => 0
  | a :: as => a + b * value b as

theorem blocks {p : ℕ} (hp : 0 < p) (s : ℕ) (digits : List ℕ)
    (hd : ∀ d ∈ digits, 2*d < p) : lowerHalf p (value (p^(s+1)) digits) := by
  induction digits with
  | nil => intro i; simp [value, pow_pos hp]
  | cons d ds ih =>
    have h := ih (fun a ha => hd a (by simp [ha]))
    have hd' := hd d (by simp)
    simpa [value, pow_succ', mul_assoc] using pushDigit hp hd' (timesPower hp h s)

theorem zeroCentral {p n : ℕ} (hp : p.Prime) (hn : lowerHalf p n) :
    n.centralBinom.factorization p = 0 := by
  rw [Nat.centralBinom_eq_two_mul_choose, two_mul,
      Nat.factorization_choose' hp (Nat.lt_succ_self (Nat.log p (n+n)))]
  apply Finset.card_eq_zero.mpr
  apply Finset.filter_eq_empty_iff.mpr
  intro i _ hi
  have := hn i
  omega

theorem polynomialBlocks {p : ℕ} (hp : p.Prime) (s : ℕ) (digits : List ℕ)
    (hd : ∀ d ∈ digits, 2*d < p) :
    (value (p^(s+1)) digits).centralBinom.factorization p = 0 :=
  zeroCentral hp (blocks hp.pos s digits hd)

#print axioms polynomialBlocks

end PositiveTraceDigits
