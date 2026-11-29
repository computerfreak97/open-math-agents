import Temp1052PriorPeriodAccess
import Temp1052Prior499
import OMAReductions.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1_H1_R1_H3_R1_H1_R1_H2_R1
/-! Combine adammcarter's accepted odd-multiple obstructions at 359, 487, 499, 577
with the period tables and the mixed binary exclusions. -/
namespace Erdos1052.ConcreteForest.BinaryRoot
open OMA.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1
set_option maxHeartbeats 5000000
set_option maxRecDepth 40000
def small_prime_indices : List ℕ := [3,5,7,11,13,19]

theorem global_prime_floor {n p : ℕ} (h : IsUnitaryPerfect n)
    (only : ∀q:ℕ,q.Prime ∧ q≠2 ∧ q^2∣n ↔ q=3)
    (oe:Odd (n.factorization 3)) (pr:p.Prime) (dv:p∣n.factorization 3) :
    p∈small_prime_indices ∨ 877≤p := by
  by_cases sm : p<877
  swap
  · exact Or.inr (by omega)
  by_contra! bad
  have ne : p≠2 := fun eq => oe.not_two_dvd_nat (eq ▸ dv)
  have table : ∀q:Fin 877,q.val≠2 → q.val.Prime → q.val∉small_prime_indices →
      q.val∈Erdos1052.ExponentRange1200.divisors ∨
      q.val=359 ∨ q.val=487 ∨ q.val=499 ∨ q.val=577 := by decide +kernel
  have cases:=table ⟨p,sm⟩ ne pr bad.1
  have phase:=odd_divisor_phase oe pr.pos dv
  rcases cases with tab|rfl|rfl|rfl|rfl
  · exact (MultiplierRange.previous_periods h only tab) phase
  all_goals
    obtain ⟨P,hp,eq⟩:=Erdos1052.BinarySieve.only_three_balance h only
    have period:=one_add_pow_dvd_of_odd_mul (z:=3) phase
  · exact OMA.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1_H1_R1_H3_R1_H2_R1.kill3_e359 hp eq period
  · exact OMA.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1_H1_R1_H3_R1_H2_R1.kill3_e487 hp eq period
  · exact OMA.Erdos1052E499.kill3_e499 hp eq period
  · exact OMA.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1_H1_R1_H3_R1_H1_R1_H2_R1.kill3_e577 hp eq period

theorem no_small_pair {n p q : ℕ} (h : IsUnitaryPerfect n)
    (only : ∀r:ℕ,r.Prime ∧ r≠2 ∧ r^2∣n ↔ r=3)
    (oe:Odd (n.factorization 3)) (pm:p∈small_prime_indices) (qm:q∈small_prime_indices) :
    ¬p*q∣n.factorization 3 := by
  have table : small_prime_indices.all (fun x=>small_prime_indices.all
      (fun y=>Erdos1052.ExponentRange1200.divisors.contains (x*y)))=true := by decide +kernel
  have mem:=List.contains_iff_mem.mp (List.all_eq_true.mp (List.all_eq_true.mp table p pm) q qm)
  intro dv
  have pos : 0<p*q := Nat.pos_of_dvd_of_pos dv oe.pos
  exact (MultiplierRange.previous_periods h only mem) (odd_divisor_phase oe pos dv)

theorem odd_divisor_floor_877 {n : ℕ} (h : IsUnitaryPerfect n)
    (only : ∀p : ℕ,p.Prime ∧ p≠2 ∧ p^2∣n ↔ p=3) (ha : n.factorization 2%2536=1268)
    (oe : Odd (n.factorization 3)) :
    (∀p,p.Prime → p∣n.factorization 3 → p=5 ∨ 877≤p) ∧ ¬25∣n.factorization 3 := by
  obtain ⟨old,one⟩:=odd_divisor_floor h only ha oe
  refine ⟨?_,one⟩
  intro p pr dv
  rcases global_prime_floor h only oe pr dv with sm|hi
  · rcases old p pr dv with eq|big
    · exact Or.inl eq
    · simp only [small_prime_indices,List.mem_cons,List.not_mem_nil,or_false] at sm
      omega
  · exact Or.inr hi

#print axioms global_prime_floor
#print axioms no_small_pair
#print axioms odd_divisor_floor_877
end Erdos1052.ConcreteForest.BinaryRoot
