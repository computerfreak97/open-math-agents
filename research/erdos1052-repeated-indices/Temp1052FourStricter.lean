import Temp1052RepeatedCoverage
/-! Close maximal multiplicity at four actual binary exponents. -/
namespace Erdos1052.RepeatedRoots
open ConcreteForest ConcreteForest.TernaryBlocks
open Erdos1052.ExponentRange1200
theorem impossible {n p r:ℕ} (hp:IsUnitaryPerfect n)
    (only:∀q:ℕ,q.Prime ∧ q≠2 ∧ q^2∣n ↔ q=3) (oe:Odd (n.factorization 3)) (rpos:0<r)
    (pp:p.Prime) (cov:covered p r=true) (eq:p^r=n.factorization 3):False:=by
  simp only [covered,Bool.or_eq_true,List.contains_iff_mem,List.any_eq_true,Bool.and_eq_true,
    beq_iff_eq,decide_eq_true_eq] at cov
  rcases cov with prior|⟨z,zm,zp,zj⟩
  · have pd:p∣n.factorization 3:=eq ▸ dvd_pow_self p rpos.ne'
    exact (ConcreteForest.BinaryRoot.MultiplierRange.previous_periods hp only prior)
      (ConcreteForest.BinaryRoot.odd_divisor_phase oe pp.pos pd)
  · apply periods_ok hp only oe z zm
    rw [zp,←eq]
    exact pow_dvd_pow p zj

theorem four_stricter {nodes:ℕ→Forest} (hn:Expansion nodes) {n:ℕ} (hp:IsUnitaryPerfect n)
    (only:∀q:ℕ,q.Prime ∧ q≠2 ∧ q^2∣n ↔ q=3) (oe:Odd (n.factorization 3)):
    let r:=(n.factorization 3).primeFactorsList.length
    (n.factorization 2=1259 → r≤15) ∧ (n.factorization 2=1268 → r≤15) ∧
    (n.factorization 2=1412 → r≤16) ∧ (n.factorization 2=1433 → r≤16) := by
  let r:=(n.factorization 3).primeFactorsList.length
  have bounds:=PerturbedCharge.StrongIndices.four_binary_counts hn hp only oe
  change (n.factorization 2=1259 → r≤16) ∧ (n.factorization 2=1268 → r≤16) ∧
    (n.factorization 2=1412 → r≤17) ∧ (n.factorization 2=1433 → r≤17) at bounds
  change (n.factorization 2=1259 → r≤15) ∧ (n.factorization 2=1268 → r≤15) ∧
    (n.factorization 2=1412 → r≤16) ∧ (n.factorization 2=1433 → r≤16)
  refine ⟨?_,?_,?_,?_⟩
  · intro h
    have cap:=bounds.1 h
    by_contra! bad
    have rr:r=16:=by omega
    obtain ⟨p,pp,big,ub,eq⟩:=four_power_caps hn hp only oe (2:Fin 14) (by exact h) (by exact rr)
    change p<1681 at ub
    change p^16=n.factorization 3 at eq
    exact impossible hp only oe (by decide : 0<16) pp (cover_16 ⟨p,by omega⟩ big pp) eq
  · intro h
    have cap:=bounds.2.1 h
    by_contra! bad
    have rr:r=16:=by omega
    obtain ⟨p,pp,big,ub,eq⟩:=four_power_caps hn hp only oe (5:Fin 14) (by exact h) (by exact rr)
    change p<1492 at ub
    change p^16=n.factorization 3 at eq
    exact impossible hp only oe (by decide : 0<16) pp (cover_16 ⟨p,by omega⟩ big pp) eq
  · intro h
    have cap:=bounds.2.2.1 h
    by_contra! bad
    have rr:r=17:=by omega
    obtain ⟨p,pp,big,ub,eq⟩:=four_power_caps hn hp only oe (9:Fin 14) (by exact h) (by exact rr)
    change p<1567 at ub
    change p^17=n.factorization 3 at eq
    exact impossible hp only oe (by decide : 0<17) pp (cover_17 ⟨p,by omega⟩ big pp) eq
  · intro h
    have cap:=bounds.2.2.2 h
    by_contra! bad
    have rr:r=17:=by omega
    obtain ⟨p,pp,big,ub,eq⟩:=four_power_caps hn hp only oe (13:Fin 14) (by exact h) (by exact rr)
    change p<1759 at ub
    change p^17=n.factorization 3 at eq
    exact impossible hp only oe (by decide : 0<17) pp (cover_17 ⟨p,by omega⟩ big pp) eq
#print axioms cover_16
#print axioms cover_17
#print axioms four_stricter
end Erdos1052.RepeatedRoots
