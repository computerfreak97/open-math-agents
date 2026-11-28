import Temp1052BinarySmallPrimes
import OMAReductions.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1
/-! Exact binary congruence exclusions, with cube-root Pocklington certificates. -/
open OMA.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1
namespace Erdos1052.BinarySieve
set_option maxRecDepth 16000
set_option maxHeartbeats 4000000
set_option exponentiation.threshold 5000
namespace Batch73
theorem prime_340577 : Nat.Prime 340577 := prime_cert%
  [small {29},
   pock3 (340577, 3, 1, 0, 2 ^ 5 * 29)]

theorem prime_627449 : Nat.Prime 627449 := prime_cert%
  [small {107},
   pock3 (627449, 3, 1, 0, 2 ^ 3 * 107)]

theorem prime_87238974742151728369 : Nat.Prime 87238974742151728369 := prime_cert%
  [small {3; 11; 73; 1471},
   pock3 (87238974742151728369, 7, 1, 11, 2 ^ 4 * 3 * 73 * 1471)]

theorem excludes_1466 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%2932≠1466 := by
  intro h
  have hd : 2^1466+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=1466) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h627449 : 627449∈P := seed 627449 prime_627449 (by decide) (by decide) ((by decide +kernel : 627449∣2^1466+1).trans hd)
  exact square 5 PrimeCert.prime_5 (by decide) (by decide) 627449 h627449 (by decide +kernel)
theorem excludes_1468 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%2936≠1468 := by
  intro h
  have hd : 2^1468+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=1468) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h340577 : 340577∈P := seed 340577 prime_340577 (by decide) (by decide) ((by decide +kernel : 340577∣2^1468+1).trans hd)
  have h17 : 17∈P := seed 17 PrimeCert.prime_17 (by decide) (by decide) ((by decide +kernel : 17∣2^1468+1).trans hd)
  exact dis 17 PrimeCert.prime_17 (by decide) (by decide) ((by decide +kernel : 17∣2^1468+1).trans hd) 340577 h340577 (by decide +kernel)
theorem excludes_1471 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%2942≠1471 := by
  intro h
  have hd : 2^1471+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=1471) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h87238974742151728369 : 87238974742151728369∈P := seed 87238974742151728369 prime_87238974742151728369 (by decide) (by decide) ((by decide +kernel : 87238974742151728369∣2^1471+1).trans hd)
  have h1013 : 1013∈P := step 1013 PrimeCert.prime_1013 (by decide) (by decide) 87238974742151728369 h87238974742151728369 (by decide +kernel)
  exact square 13 PrimeCert.prime_13 (by decide) (by decide) 1013 h1013 (by decide +kernel)
theorem excludes_1478 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%2956≠1478 := by
  intro h
  have hd : 2^1478+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=1478) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h2957 : 2957∈P := seed 2957 PrimeCert.prime_2957 (by decide) (by decide) ((by decide +kernel : 2957∣2^1478+1).trans hd)
  have h29 : 29∈P := step 29 PrimeCert.prime_29 (by decide) (by decide) 2957 h2957 (by decide +kernel)
  have h5 : 5∈P := seed 5 PrimeCert.prime_5 (by decide) (by decide) ((by decide +kernel : 5∣2^1478+1).trans hd)
  exact dis 5 PrimeCert.prime_5 (by decide) (by decide) ((by decide +kernel : 5∣2^1478+1).trans hd) 29 h29 (by decide +kernel)
#print axioms excludes_1478
end Batch73
end Erdos1052.BinarySieve
