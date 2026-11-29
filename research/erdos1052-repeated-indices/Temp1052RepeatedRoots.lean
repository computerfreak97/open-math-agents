import Temp1052PrimeIndexFloor
import Temp1052BinarySmallPrimes
import PrimeCert.PowMod
/-! Lift a numerically certified higher-order ternary divisor to all odd
multiples of its index in the sole repeated odd prime 3 family. -/
namespace Erdos1052.RepeatedRoots
open OMA.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1
set_option maxRecDepth 20000
set_option maxHeartbeats 3000000

theorem modular_root {q d e:ℕ} (large:1<q) (pos:0<d)
    (rem:powModTR 3 d q+1=q) (oe:Odd e) (dv:d∣e) : q∣1+3^e := by
  have eq:3^d%q+1=q:=by simpa only [powModTR_eq,powMod] using rem
  have root:q∣1+3^d:=by
    apply Nat.dvd_of_mod_eq_zero
    rw [Nat.add_mod,Nat.mod_eq_of_lt large,Nat.add_comm 1,eq,Nat.mod_self]
  exact root.trans (one_add_pow_dvd_of_odd_mul (z:=3)
    (ConcreteForest.BinaryRoot.odd_divisor_phase oe pos dv))

theorem excludes_square {n p j q b:ℕ} (hp:IsUnitaryPerfect n)
    (only:∀t:ℕ,t.Prime ∧ t≠2 ∧ t^2∣n ↔ t=3)
    (oe:Odd (n.factorization 3)) (pp:0<p) (pq:q.Prime) (q2:q≠2)
    (q3:q≠3) (pb:b.Prime) (b2:b≠2) (b3:b≠3)
    (res:powModTR 3 (p^j) q+1=q) (square:b*b∣q+1) : ¬p^j∣n.factorization 3 := by
  intro d
  obtain ⟨P,members,bal⟩:=BinarySieve.only_three_balance hp only
  obtain ⟨_,_,_,_,_,squares,roots,_⟩:=facts members (@prime_dvd_three_pow (n.factorization 3)) bal
  have mq:=roots q pq q2 (by simpa using q3) (modular_root pq.one_lt (pow_pos pp _) res oe d)
  exact squares b pb b2 (by simpa using b3) q mq square

#print axioms modular_root
#print axioms excludes_square
end Erdos1052.RepeatedRoots
