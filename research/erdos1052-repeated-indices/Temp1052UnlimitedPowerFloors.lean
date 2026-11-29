import Temp1052FourStricter
/-! Large prime bases forced by repeated multiplicity, independently of a. -/
namespace Erdos1052.RepeatedRoots
open ConcreteForest

theorem square_floor {n p:ℕ} (hp:IsUnitaryPerfect n) (only:∀t:ℕ,t.Prime ∧ t≠2 ∧ t^2∣n ↔ t=3)
    (oe:Odd (n.factorization 3)) (pp:p.Prime) (sq:p^2∣n.factorization 3):877≤p:=by
  by_contra! lo
  have pd: p∣n.factorization 3:=(dvd_pow_self p (by decide : 2≠0)).trans sq
  have sm:=(BinaryRoot.global_prime_floor hp only oe pp pd).resolve_right (by omega)
  exact BinaryRoot.no_small_pair hp only oe sm sm (by simpa [pow_two] using sq)

theorem covered_absent {n p r:ℕ} (hp:IsUnitaryPerfect n)
    (only:∀t:ℕ,t.Prime ∧ t≠2 ∧ t^2∣n ↔ t=3) (oe:Odd (n.factorization 3))
    (pp:p.Prime) (pos:0<r) (cov:covered p r=true):¬p^r∣n.factorization 3:=by
  intro dv
  simp only [covered,Bool.or_eq_true,List.contains_iff_mem,List.any_eq_true,Bool.and_eq_true,
    beq_iff_eq,decide_eq_true_eq] at cov
  rcases cov with old|⟨z,zm,zp,zj⟩
  · have pd:p∣n.factorization 3:=(dvd_pow_self p pos.ne').trans dv
    exact (BinaryRoot.MultiplierRange.previous_periods hp only old) (BinaryRoot.odd_divisor_phase oe pp.pos pd)
  · apply periods_ok hp only oe z zm
    simpa only [zp] using (pow_dvd_pow p zj).trans dv

theorem repeat_floors {n p:ℕ} (hp:IsUnitaryPerfect n)
    (only:∀t:ℕ,t.Prime ∧ t≠2 ∧ t^2∣n ↔ t=3) (oe:Odd (n.factorization 3))
    (pp:p.Prime):
    (p^16∣n.factorization 3→1681≤p) ∧ (p^17∣n.factorization 3→1759≤p):=by
  constructor
  · intro dv
    have lo:=square_floor hp only oe pp ((pow_dvd_pow p (by decide : 2≤16)).trans dv)
    by_contra! bad
    exact covered_absent hp only oe pp (by decide : 0<16) (cover_16 ⟨p,bad⟩ lo pp) dv
  · intro dv
    have lo:=square_floor hp only oe pp ((pow_dvd_pow p (by decide : 2≤17)).trans dv)
    by_contra! bad
    exact covered_absent hp only oe pp (by decide : 0<17) (cover_17 ⟨p,bad⟩ lo pp) dv

#print axioms covered_absent
#print axioms repeat_floors
end Erdos1052.RepeatedRoots
