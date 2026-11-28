import Temp1052BinarySmallPrimes
import OMAReductions.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1
/-! Exact binary congruence exclusions, with cube-root Pocklington certificates. -/
open OMA.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1
namespace Erdos1052.BinarySieve
set_option maxRecDepth 16000
set_option maxHeartbeats 4000000
set_option exponentiation.threshold 5000
namespace Batch67
theorem prime_5417 : Nat.Prime 5417 := prime_cert%
  [small {677},
   pock3 (5417, 3, 1, 0, 2 ^ 3 * 677)]

theorem prime_5114319759089 : Nat.Prime 5114319759089 := prime_cert%
  [small {23; 43; 131},
   pock3 (5114319759089, 3, 1, 0, 2 ^ 4 * 23 * 43 * 131)]

theorem prime_480170172376488257 : Nat.Prime 480170172376488257 := prime_cert%
  [small {7; 13; 71; 677},
   pock3 (480170172376488257, 3, 1, 7, 2 ^ 6 * 13 * 71 * 677)]

theorem excludes_1346 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%2692≠1346 := by
  intro h
  have hd : 2^1346+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=1346) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h2693 : 2693∈P := seed 2693 PrimeCert.prime_2693 (by decide) (by decide) ((by decide +kernel : 2693∣2^1346+1).trans hd)
  have h449 : 449∈P := step 449 PrimeCert.prime_449 (by decide) (by decide) 2693 h2693 (by decide +kernel)
  exact square 5 PrimeCert.prime_5 (by decide) (by decide) 449 h449 (by decide +kernel)
theorem excludes_1348 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%2696≠1348 := by
  intro h
  have hd : 2^1348+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=1348) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h5114319759089 : 5114319759089∈P := seed 5114319759089 prime_5114319759089 (by decide) (by decide) ((by decide +kernel : 5114319759089∣2^1348+1).trans hd)
  have h17 : 17∈P := seed 17 PrimeCert.prime_17 (by decide) (by decide) ((by decide +kernel : 17∣2^1348+1).trans hd)
  exact dis 17 PrimeCert.prime_17 (by decide) (by decide) ((by decide +kernel : 17∣2^1348+1).trans hd) 5114319759089 h5114319759089 (by decide +kernel)
theorem excludes_1354 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%2708≠1354 := by
  intro h
  have hd : 2^1354+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=1354) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h480170172376488257 : 480170172376488257∈P := seed 480170172376488257 prime_480170172376488257 (by decide) (by decide) ((by decide +kernel : 480170172376488257∣2^1354+1).trans hd)
  have h5417 : 5417∈P := seed 5417 prime_5417 (by decide) (by decide) ((by decide +kernel : 5417∣2^1354+1).trans hd)
  have h7 : 7∈P := step 7 PrimeCert.prime_7 (by decide) (by decide) 5417 h5417 (by decide +kernel)
  exact (by decide : 480170172376488257≠5417) (unique 7 PrimeCert.prime_7 (by decide) (by decide) 480170172376488257 h480170172376488257 5417 h5417 (by decide +kernel) (by decide +kernel))
#print axioms excludes_1354
end Batch67
end Erdos1052.BinarySieve
