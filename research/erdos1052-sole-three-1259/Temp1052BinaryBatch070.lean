import Temp1052BinarySmallPrimes
import OMAReductions.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1
/-! Exact binary congruence exclusions, with cube-root Pocklington certificates. -/
open OMA.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1
namespace Erdos1052.BinarySieve
set_option maxRecDepth 16000
set_option maxHeartbeats 4000000
set_option exponentiation.threshold 5000
namespace Batch70
theorem prime_739068689 : Nat.Prime 739068689 := prime_cert%
  [small {19; 107},
   pock3 (739068689, 3, 1, 0, 2 ^ 4 * 19 * 107)]

theorem prime_4846812462461 : Nat.Prime 4846812462461 := prime_cert%
  [small {3; 5; 71; 389},
   pock3 (4846812462461, 3, 1, 3, 2 ^ 2 * 5 * 71 * 389)]

theorem prime_121331538019146127595011121161387 : Nat.Prime 121331538019146127595011121161387 := prime_cert%
  [small {3; 7; 11; 19; 61; 83; 139; 1409},
   pock3 (1059697, 5, 1, 11, 2 ^ 4 * 3 ^ 3),
   pock3 (6797785819404701788129, 13, 1, 0, 2 ^ 5 * 3 ^ 4 * 7 * 11 * 19 * 1059697),
   pock3 (121331538019146127595011121161387, 11, 1, 0, 2 * 3 ^ 2 * 61 * 83 * 139 * 1409 * 6797785819404701788129)]

theorem prime_870732921536023739754807103419461 : Nat.Prime 870732921536023739754807103419461 := prime_cert%
  [small {3; 5; 7; 23; 37; 709},
   pock3 (17333, 2, 1, <, 2 ^ 2 * 7),
   pock3 (2277553, 5, 1, 0, 2 ^ 4 * 3 * 23),
   pock3 (870732921536023739754807103419461, 3, 1, 3, 2 ^ 2 * 5 * 37 * 709 * 17333 * 2277553)]

theorem excludes_1402 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%2804≠1402 := by
  intro h
  have hd : 2^1402+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=1402) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h4846812462461 : 4846812462461∈P := seed 4846812462461 prime_4846812462461 (by decide) (by decide) ((by decide +kernel : 4846812462461∣2^1402+1).trans hd)
  have h739068689 : 739068689∈P := step 739068689 prime_739068689 (by decide) (by decide) 4846812462461 h4846812462461 (by decide +kernel)
  have h5 : 5∈P := seed 5 PrimeCert.prime_5 (by decide) (by decide) ((by decide +kernel : 5∣2^1402+1).trans hd)
  exact dis 5 PrimeCert.prime_5 (by decide) (by decide) ((by decide +kernel : 5∣2^1402+1).trans hd) 739068689 h739068689 (by decide +kernel)
theorem excludes_1409 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%2818≠1409 := by
  intro h
  have hd : 2^1409+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=1409) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h121331538019146127595011121161387 : 121331538019146127595011121161387∈P := seed 121331538019146127595011121161387 prime_121331538019146127595011121161387 (by decide) (by decide) ((by decide +kernel : 121331538019146127595011121161387∣2^1409+1).trans hd)
  have h2819 : 2819∈P := seed 2819 PrimeCert.prime_2819 (by decide) (by decide) ((by decide +kernel : 2819∣2^1409+1).trans hd)
  have h179 : 179∈P := step 179 PrimeCert.prime_179 (by decide) (by decide) 121331538019146127595011121161387 h121331538019146127595011121161387 (by decide +kernel)
  have h5 : 5∈P := step 5 PrimeCert.prime_5 (by decide) (by decide) 2819 h2819 (by decide +kernel)
  exact (by decide : 179≠2819) (unique 5 PrimeCert.prime_5 (by decide) (by decide) 179 h179 2819 h2819 (by decide +kernel) (by decide +kernel))
theorem excludes_1418 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%2836≠1418 := by
  intro h
  have hd : 2^1418+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=1418) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h870732921536023739754807103419461 : 870732921536023739754807103419461∈P := seed 870732921536023739754807103419461 prime_870732921536023739754807103419461 (by decide) (by decide) ((by decide +kernel : 870732921536023739754807103419461∣2^1418+1).trans hd)
  have h2837 : 2837∈P := seed 2837 PrimeCert.prime_2837 (by decide) (by decide) ((by decide +kernel : 2837∣2^1418+1).trans hd)
  have h43 : 43∈P := step 43 PrimeCert.prime_43 (by decide) (by decide) 2837 h2837 (by decide +kernel)
  exact (by decide : 870732921536023739754807103419461≠2837) (unique 43 PrimeCert.prime_43 (by decide) (by decide) 870732921536023739754807103419461 h870732921536023739754807103419461 2837 h2837 (by decide +kernel) (by decide +kernel))
#print axioms excludes_1418
end Batch70
end Erdos1052.BinarySieve
