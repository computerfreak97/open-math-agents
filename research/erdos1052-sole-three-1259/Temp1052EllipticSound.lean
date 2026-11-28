/-
Copyright (c) 2026 Lean FRO, LLC. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors of the original certified affine arithmetic and reduction: Kim Morrison
Adapted from kim-em/hex-dev commit 3a1b9813b1d1876ae0c89f5cfc20da05547bd854.
This version uses the elementary bound #E(F_p)≤2p+1 and a stronger size condition.
-/
import Temp1052EllipticReduction
namespace Hex.ECPP

open WeierstrassCurve

/-- Over a finite ring, the nonsingular affine points and infinity form a
finite type, via Mathlib's nonsingular-point equivalence. -/
noncomputable instance pointFintype {F : Type*} [CommRing F] [Fintype F]
    (W : WeierstrassCurve.Affine F) : Fintype W.Point := by
  classical
  letI : Fintype (WithZero {xy : F × F // W.Nonsingular xy.fst xy.snd}) :=
    Fintype.ofEquiv
      (Option {xy : F × F // W.Nonsingular xy.fst xy.snd}) (Equiv.refl _)
  exact Fintype.ofEquiv
    (WithZero {xy : F × F // W.Nonsingular xy.fst xy.snd})
    (W.nonsingularPointEquiv).symm

end Hex.ECPP
namespace Hex.ECPP

set_option linter.style.haveILetI false in
/-- A nonzero point annihilated by a prime has that order, which divides the
cardinality of its finite group. -/
theorem prime_order_dvd_card {G : Type*} [AddGroup G] [Fintype G]
    {q : ℕ} (hq : q.Prime) {Q : G} (hne : Q ≠ 0) (hzero : q • Q = 0) :
    q ∣ Fintype.card G := by
  letI : Fact q.Prime := ⟨hq⟩
  have hord : addOrderOf Q = q := addOrderOf_eq_prime hzero hne
  rw [← hord]
  exact addOrderOf_dvd_card

/-- A prime annihilating a nonzero point is at most the finite group order. -/
theorem prime_order_le_card {G : Type*} [AddGroup G] [Fintype G]
    {q : ℕ} (hq : q.Prime) {Q : G} (hne : Q ≠ 0) (hzero : q • Q = 0) :
    q ≤ Fintype.card G := by
  exact Nat.le_of_dvd Fintype.card_pos (prime_order_dvd_card hq hne hzero)

end Hex.ECPP
namespace Hex.ECPP

/-- The structurally recursive raw replay computes the canonical binary
prefix of the scalar in the actual elliptic-curve group. -/
theorem replayBits_rep {p n a b q : ℕ} [Fact p.Prime] (hp : p ∣ n) (hn : 0 < n)
    (Q : Point) (V : (shortCurve p a b).toAffine.Point)
    (hQ : Q.Rep p a b V) :
    ∀ (k : ℕ) {R S : Point} {ws rest : List ℕ}
      (U : (shortCurve p a b).toAffine.Point),
      R.Rep p a b U → replayBits n a b q Q k R ws = some (S, rest) →
      S.Rep p a b ((2 ^ k) • U + (q % 2 ^ k) • V)
  | 0, R, S, ws, rest, U, hR, h => by
      simp only [replayBits, Option.some.injEq, Prod.mk.injEq] at h
      rcases h with ⟨rfl, rfl⟩
      simpa [Nat.mod_one] using hR
  | k + 1, R, S, ws, rest, U, hR, h => by
      cases hD : checkedAdd? n a b R R ws with
      | none => simp [replayBits, hD] at h
      | some pair =>
        rcases pair with ⟨D, ws₁⟩
        have hDrep := add_rep hp hn hR hR (checkedAdd_facts hD).1
        cases hbit : q.testBit k with
        | false =>
          have hrec : replayBits n a b q Q k D ws₁ = some (S, rest) := by
            simpa [replayBits, hD, hbit] using h
          have hrecRep := replayBits_rep hp hn Q V hQ k (U + U) hDrep hrec
          have hscalar : (2 ^ k) • (U + U) + (q % 2 ^ k) • V =
              (2 ^ (k + 1)) • U + (q % 2 ^ (k + 1)) • V := by
            rw [bit_mod_succ]
            simp [hbit, pow_succ, mul_nsmul, nsmul_add, two_nsmul]
          rw [← hscalar]
          exact hrecRep
        | true =>
          cases hT : checkedAdd? n a b D Q ws₁ with
          | none => simp [replayBits, hD, hbit, hT] at h
          | some pair =>
            rcases pair with ⟨T, ws₂⟩
            have hrec : replayBits n a b q Q k T ws₂ = some (S, rest) := by
              simpa [replayBits, hD, hbit, hT] using h
            have hTrep := add_rep hp hn hDrep hQ (checkedAdd_facts hT).1
            have hrecRep := replayBits_rep hp hn Q V hQ k
              ((U + U) + V) hTrep hrec
            have hscalar : (2 ^ k) • ((U + U) + V) + (q % 2 ^ k) • V =
                (2 ^ (k + 1)) • U + (q % 2 ^ (k + 1)) • V := by
              rw [bit_mod_succ]
              simp [hbit, pow_succ, mul_nsmul, nsmul_add, add_nsmul, two_nsmul]
              abel
            rw [← hscalar]
            exact hrecRep

/-- If the complete replay returns infinity, its field point is annihilated
by the child subject. -/
theorem replay_zero {p n a b q : ℕ} [Fact p.Prime] (hp : p ∣ n) (hn : 0 < n)
    (Q : Point) (V : (shortCurve p a b).toAffine.Point)
    (hQ : Q.Rep p a b V) {ws rest : List ℕ}
    (h : replay n a b q Q ws = some (.infinity, rest)) : q • V = 0 := by
  have hrep := replayBits_rep hp hn Q V hQ (HexArith.bitLength q)
    (R := .infinity) (S := .infinity) (ws := ws) (rest := rest)
    0 (by rfl) h
  change (2 ^ HexArith.bitLength q) • (0 : (shortCurve p a b).toAffine.Point) +
    (q % 2 ^ HexArith.bitLength q) • V = 0 at hrep
  simpa [Nat.mod_eq_of_lt (HexArith.lt_two_pow_bitLength q)] using hrep

end Hex.ECPP
namespace Hex.ECPP
open WeierstrassCurve
private def encodePoint (p a b : ℕ) : (shortCurve p a b).toAffine.Point → Option (ZMod p × Bool)
  | .zero => none
  | .some x y _ => some (x,decide (y.val ≤ (-y).val))

private theorem square_eq {p a b : ℕ} (x y : ZMod p) (h : (shortCurve p a b).toAffine.Nonsingular x y) :
    y^2 = x^3 + (a : ZMod p)*x+b := by
  simpa [WeierstrassCurve.Affine.equation_iff,shortCurve] using h.1

private theorem encode_injective {p a b : ℕ} [Fact p.Prime] :
    Function.Injective (encodePoint p a b) := by
  intro u v he
  cases u with
  | zero => cases v <;> simp_all [encodePoint]
  | some x y h =>
    cases v with
    | zero => simp [encodePoint] at he
    | some z w k =>
      have hpair : (x,decide (y.val ≤ (-y).val)) = (z,decide (w.val ≤ (-w).val)) := Option.some.inj he
      obtain ⟨rfl,hsign⟩ := Prod.mk.inj hpair
      have hsq : y^2=w^2 := (square_eq x y h).trans (square_eq x w k).symm
      have hy : y=w := by
        rcases sq_eq_sq_iff_eq_or_eq_neg.mp hsq with hy|hy
        · exact hy
        · subst y
          simp only [neg_neg] at hsign
          apply ZMod.val_injective p
          by_cases h₁ : (-w).val ≤ w.val <;> by_cases h₂ : w.val ≤ (-w).val <;> simp_all <;> omega
      subst w
      rfl

theorem short_card_bound {p a b : ℕ} [Fact p.Prime] :
    Fintype.card (shortCurve p a b).toAffine.Point ≤ 2*p+1 := by
  have hh := Fintype.card_le_of_injective _ (encode_injective (p:=p) (a:=a) (b:=b))
  simpa [Nat.mul_comm] using hh
theorem natPrime_of_strong_step {n a b x y discrInv q : ℕ} {inverses : List ℕ}
    (hq : q.Prime) (hstrong : 4*n < (q-1)^2)
    (h : checkStep n a b x y discrInv inverses q = true) : n.Prime := by
  obtain ⟨hn3, hmod, _, _, hcurve, hdisc, hsize, hreplay⟩ := checkStep_facts h
  by_contra hnp
  let p := Nat.minFac n
  have hpPrime : p.Prime := Nat.minFac_prime (by omega : n ≠ 1)
  have hpDiv : p ∣ n := Nat.minFac_dvd n
  have hpSq : p * p ≤ n := by
    simpa only [pow_two] using Nat.minFac_sq_le_self (by omega : 0 < n) hnp
  letI : Fact p.Prime := ⟨hpPrime⟩
  have hp3 : 3 < p := prime_divisor_gt_three hpPrime hpDiv hmod
  letI : (shortCurve p a b).toAffine.IsElliptic :=
    shortCurve_elliptic hpPrime hp3 hpDiv hdisc
  obtain ⟨P, hP, hP0⟩ := startingPoint_rep hpPrime hp3 hpDiv hdisc hcurve
  have hzero : q • P = 0 := replay_zero hpDiv (by omega) _ P hP hreplay
  have horder : q ≤ Fintype.card (shortCurve p a b).toAffine.Point :=
    prime_order_le_card hq hP0 hzero
  have hcap : q ≤ 2*p+1 := horder.trans short_card_bound
  have hq2 := hq.two_le
  have hle : q-1 ≤ 2*p := by omega
  have hpow := Nat.mul_self_le_mul_self hle
  nlinarith [show q-1=q-1 by rfl]
#print axioms natPrime_of_strong_step
end Hex.ECPP
