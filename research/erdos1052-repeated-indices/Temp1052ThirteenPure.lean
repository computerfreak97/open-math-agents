import Temp1052LastPair00
import Temp1052SingleMixedPrime
/-! The last mixed prime has a forced ordinary successor divisible by 25
after shifting. This leaves a pure thirteenth power at all four bases. -/
namespace Erdos1052.RepeatedRoots
open ConcreteForest ConcreteForest.TernaryBlocks

theorem above_mixed_window {n p:ℕ} (hp:IsUnitaryPerfect n)
    (only:∀t:ℕ,t.Prime ∧ t≠2 ∧ t^2∣n ↔ t=3) (oe:Odd (n.factorization 3))
    (pp:p.Prime) (dv:p^12∣n.factorization 3):2229≤p:=by
  apply (only_pair_prime hp only oe pp dv).resolve_left
  intro eq
  rw [eq] at dv
  exact Temp1052LastPair00.exclude_1951_6 hp only oe ((pow_dvd_pow 1951 (by decide : 6≤12)).trans dv)

theorem four_thirteen_pure {n:ℕ} (hp:IsUnitaryPerfect n)
    (only:∀t:ℕ,t.Prime ∧ t≠2 ∧ t^2∣n ↔ t=3) (oe:Odd (n.factorization 3))
    (four:n.factorization 2=1259 ∨ n.factorization 2=1268 ∨ n.factorization 2=1412 ∨ n.factorization 2=1433)
    (many:13≤(n.factorization 3).primeFactorsList.length):
    ∃p:ℕ,p.Prime ∧ 2229≤p ∧ p^(n.factorization 3).primeFactorsList.length=n.factorization 3:=by
  let e:=n.factorization 3
  let r:=e.primeFactorsList.length
  change 13≤r at many
  have wrap (p:ℕ) (pp:p.Prime) (eq:p^r=e):
      ∃q:ℕ,q.Prime ∧ 2229≤q ∧ q^r=e:=by
    have dv:p^12∣n.factorization 3:=by change p^12∣e;rw [←eq];exact pow_dvd_pow p (by omega)
    exact ⟨p,pp,above_mixed_window hp only oe pp dv,eq⟩
  by_cases high:14≤r
  · obtain ⟨nodes,hn⟩:=expansion_exists
    obtain ⟨p,pp,_,eq⟩:=four_prime_powers hn hp only oe four high
    exact wrap p pp eq
  have r13:r=13:=by change 13≤r at many;omega
  rcases remaining_thirteen hp only oe four r13 with ⟨p,pp,_,eq⟩|⟨_,q,_,_,eq⟩
  · apply wrap p pp; simpa only [r13] using eq
  · have dv:1951^12∣n.factorization 3:=by rw [←eq];exact dvd_mul_right _ _
    have bad:=above_mixed_window hp only oe (by norm_num : Nat.Prime 1951) dv
    omega

#print axioms above_mixed_window
#print axioms four_thirteen_pure
end Erdos1052.RepeatedRoots
