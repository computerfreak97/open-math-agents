import Temp1052BinarySmallPrimes
import OMAReductions.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1
/-! Exact binary congruence exclusions, with cube-root Pocklington certificates. -/
open OMA.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1
namespace Erdos1052.BinarySieve
set_option maxRecDepth 16000
set_option maxHeartbeats 4000000
set_option exponentiation.threshold 5000
namespace Batch72
theorem prime_8707 : Nat.Prime 8707 := prime_cert%
  [small {3; 1451},
   pock3 (8707, 5, 1, 0, 2 * 3 * 1451)]

theorem prime_11605549 : Nat.Prime 11605549 := prime_cert%
  [small {3; 59},
   pock3 (967129, 19, 1, 0, 2 ^ 3 * 3 * 59),
   pock3 (11605549, 11, 1, 0, 2 ^ 2 * 3 * 967129)]

theorem prime_52447489 : Nat.Prime 52447489 := prime_cert%
  [small {3; 5},
   pock3 (52447489, 7, 1, 5, 2 ^ 8 * 3)]

theorem prime_1238047460871066723939449 : Nat.Prime 1238047460871066723939449 := prime_cert%
  [small {3; 277; 1447; 2969},
   pock3 (5939, 2, 1, 0, 2 * 2969),
   pock3 (1238047460871066723939449, 3, 1, 3, 2 ^ 3 * 277 * 1447 * 5939)]

theorem prime_314001128134468111824455232504871308929 : Nat.Prime 314001128134468111824455232504871308929 := prime_cert%
  [small {3; 5; 11; 19; 53; 59; 181; 1297},
   pock3 (4637, 2, 1, 0, 2 ^ 2 * 19),
   pock3 (20753, 3, 1, 0, 2 ^ 4 * 1297),
   pock3 (415061, 2, 1, 0, 2 ^ 2 * 5 * 20753),
   pock3 (54788053, 5, 1, 0, 2 ^ 2 * 3 * 11 * 415061),
   pock3 (328728319, 3, 1, 0, 2 * 3 * 54788053),
   pock3 (7889479657, 5, 1, 0, 2 ^ 3 * 3 * 328728319),
   pock3 (20481089189573, 2, 1, 0, 2 ^ 2 * 11 * 59 * 7889479657),
   pock3 (314001128134468111824455232504871308929, 3, 1, 0, 2 ^ 7 * 53 * 181 * 4637 * 20481089189573)]

theorem prime_3538966647017366178930789720372963502043 : Nat.Prime 3538966647017366178930789720372963502043 := prime_cert%
  [small {3; 5; 7; 13; 239; 347; 1459; 1697},
   pock3 (139790041, 7, 1, 0, 2 ^ 3 * 3 * 5 * 13 ^ 2),
   pock3 (3538966647017366178930789720372963502043, 5, 1, 0, 2 * 7 * 239 * 347 * 1459 * 1697 * 139790041)]

theorem excludes_1447 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%2894≠1447 := by
  intro h
  have hd : 2^1447+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=1447) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h1238047460871066723939449 : 1238047460871066723939449∈P := seed 1238047460871066723939449 prime_1238047460871066723939449 (by decide) (by decide) ((by decide +kernel : 1238047460871066723939449∣2^1447+1).trans hd)
  exact square 5 PrimeCert.prime_5 (by decide) (by decide) 1238047460871066723939449 h1238047460871066723939449 (by decide +kernel)
theorem excludes_1448 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%2896≠1448 := by
  intro h
  have hd : 2^1448+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=1448) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h314001128134468111824455232504871308929 : 314001128134468111824455232504871308929∈P := seed 314001128134468111824455232504871308929 prime_314001128134468111824455232504871308929 (by decide) (by decide) ((by decide +kernel : 314001128134468111824455232504871308929∣2^1448+1).trans hd)
  have h41 : 41∈P := step 41 PrimeCert.prime_41 (by decide) (by decide) 314001128134468111824455232504871308929 h314001128134468111824455232504871308929 (by decide +kernel)
  have h7 : 7∈P := step 7 PrimeCert.prime_7 (by decide) (by decide) 314001128134468111824455232504871308929 h314001128134468111824455232504871308929 (by decide +kernel)
  exact (by decide : 41≠314001128134468111824455232504871308929) (unique 7 PrimeCert.prime_7 (by decide) (by decide) 41 h41 314001128134468111824455232504871308929 h314001128134468111824455232504871308929 (by decide +kernel) (by decide +kernel))
theorem excludes_1451 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%2902≠1451 := by
  intro h
  have hd : 2^1451+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=1451) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h8707 : 8707∈P := seed 8707 prime_8707 (by decide) (by decide) ((by decide +kernel : 8707∣2^1451+1).trans hd)
  have h311 : 311∈P := step 311 PrimeCert.prime_311 (by decide) (by decide) 8707 h8707 (by decide +kernel)
  have h13 : 13∈P := step 13 PrimeCert.prime_13 (by decide) (by decide) 311 h311 (by decide +kernel)
  have h7 : 7∈P := step 7 PrimeCert.prime_7 (by decide) (by decide) 8707 h8707 (by decide +kernel)
  exact (by decide : 13≠8707) (unique 7 PrimeCert.prime_7 (by decide) (by decide) 13 h13 8707 h8707 (by decide +kernel) (by decide +kernel))
theorem excludes_1453 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%2906≠1453 := by
  intro h
  have hd : 2^1453+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=1453) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h52447489 : 52447489∈P := seed 52447489 prime_52447489 (by decide) (by decide) ((by decide +kernel : 52447489∣2^1453+1).trans hd)
  have h1567 : 1567∈P := step 1567 PrimeCert.prime_1567 (by decide) (by decide) 52447489 h52447489 (by decide +kernel)
  exact square 7 PrimeCert.prime_7 (by decide) (by decide) 1567 h1567 (by decide +kernel)
theorem excludes_1454 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%2908≠1454 := by
  intro h
  have hd : 2^1454+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=1454) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h2909 : 2909∈P := seed 2909 PrimeCert.prime_2909 (by decide) (by decide) ((by decide +kernel : 2909∣2^1454+1).trans hd)
  have h5 : 5∈P := seed 5 PrimeCert.prime_5 (by decide) (by decide) ((by decide +kernel : 5∣2^1454+1).trans hd)
  exact dis 5 PrimeCert.prime_5 (by decide) (by decide) ((by decide +kernel : 5∣2^1454+1).trans hd) 2909 h2909 (by decide +kernel)
theorem excludes_1459 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%2918≠1459 := by
  intro h
  have hd : 2^1459+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=1459) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h3538966647017366178930789720372963502043 : 3538966647017366178930789720372963502043∈P := seed 3538966647017366178930789720372963502043 prime_3538966647017366178930789720372963502043 (by decide) (by decide) ((by decide +kernel : 3538966647017366178930789720372963502043∣2^1459+1).trans hd)
  have h11605549 : 11605549∈P := step 11605549 prime_11605549 (by decide) (by decide) 3538966647017366178930789720372963502043 h3538966647017366178930789720372963502043 (by decide +kernel)
  exact square 5 PrimeCert.prime_5 (by decide) (by decide) 11605549 h11605549 (by decide +kernel)
#print axioms excludes_1459
end Batch72
end Erdos1052.BinarySieve
