import Temp1052BinarySmallPrimes
import OMAReductions.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1
/-! Exact binary congruence exclusions, with cube-root Pocklington certificates. -/
open OMA.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1
namespace Erdos1052.BinarySieve
set_option maxRecDepth 16000
set_option maxHeartbeats 4000000
set_option exponentiation.threshold 5000
namespace Batch66
theorem prime_7963 : Nat.Prime 7963 := prime_cert%
  [small {3; 1327},
   pock3 (7963, 5, 1, 0, 2 * 3 * 1327)]

theorem prime_41507 : Nat.Prime 41507 := prime_cert%
  [small {1297},
   pock3 (20753, 3, 1, 0, 2 ^ 4 * 1297),
   pock3 (41507, 2, 1, 0, 2 * 20753)]

theorem prime_102725010187 : Nat.Prime 102725010187 := prime_cert%
  [small {3; 17; 31; 1321},
   pock3 (102725010187, 3, 1, 0, 2 * 3 * 17 * 31 * 1321)]

theorem prime_339430154689 : Nat.Prime 339430154689 := prime_cert%
  [small {3; 5; 83},
   pock3 (339430154689, 7, 1, 5, 2 ^ 6 * 3 ^ 2 * 83)]

theorem prime_21389674513313 : Nat.Prime 21389674513313 := prime_cert%
  [small {3; 7; 211},
   pock3 (21389674513313, 3, 1, 3, 2 ^ 5 * 7 * 211)]

theorem prime_118224566525297542841279813092349 : Nat.Prime 118224566525297542841279813092349 := prime_cert%
  [small {3; 5; 13; 23; 31; 83; 661},
   pock3 (748711, 6, 1, 13, 2 * 3 ^ 3 * 5),
   pock3 (9397, 2, 1, 0, 2 ^ 2 * 3 ^ 4),
   pock3 (949133700281161, 7, 1, 0, 2 ^ 3 * 3 ^ 2 * 5 * 23 * 83 ^ 2),
   pock3 (529616604756887839, 11, 1, 0, 2 * 3 ^ 2 * 31 * 949133700281161),
   pock3 (59721686818805700276997, 5, 1, 0, 2 ^ 2 * 3 * 9397 * 529616604756887839),
   pock3 (118224566525297542841279813092349, 3, 1, 0, 2 ^ 2 * 661 * 748711 * 59721686818805700276997)]

theorem prime_109857033950628973150800380121227622775122904993 : Nat.Prime 109857033950628973150800380121227622775122904993 := prime_cert%
  [small {3; 5; 7; 137; 167; 787},
   pock3 (67878331813, 5, 1, 7, 2 ^ 2 * 3 ^ 2 * 137),
   pock3 (109857033950628973150800380121227622775122904993, 5, 1, 5, 2 ^ 5 * 3 * 167 * 787 * 67878331813)]

theorem excludes_1321 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%2642≠1321 := by
  intro h
  have hd : 2^1321+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=1321) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h102725010187 : 102725010187∈P := seed 102725010187 prime_102725010187 (by decide) (by decide) ((by decide +kernel : 102725010187∣2^1321+1).trans hd)
  have h41507 : 41507∈P := step 41507 prime_41507 (by decide) (by decide) 102725010187 h102725010187 (by decide +kernel)
  have h1153 : 1153∈P := step 1153 PrimeCert.prime_1153 (by decide) (by decide) 41507 h41507 (by decide +kernel)
  have h577 : 577∈P := step 577 PrimeCert.prime_577 (by decide) (by decide) 1153 h1153 (by decide +kernel)
  exact square 17 PrimeCert.prime_17 (by decide) (by decide) 577 h577 (by decide +kernel)
theorem excludes_1322 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%2644≠1322 := by
  intro h
  have hd : 2^1322+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=1322) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h118224566525297542841279813092349 : 118224566525297542841279813092349∈P := seed 118224566525297542841279813092349 prime_118224566525297542841279813092349 (by decide) (by decide) ((by decide +kernel : 118224566525297542841279813092349∣2^1322+1).trans hd)
  exact square 5 PrimeCert.prime_5 (by decide) (by decide) 118224566525297542841279813092349 h118224566525297542841279813092349 (by decide +kernel)
theorem excludes_1324 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%2648≠1324 := by
  intro h
  have hd : 2^1324+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=1324) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h21389674513313 : 21389674513313∈P := seed 21389674513313 prime_21389674513313 (by decide) (by decide) ((by decide +kernel : 21389674513313∣2^1324+1).trans hd)
  have h17 : 17∈P := seed 17 PrimeCert.prime_17 (by decide) (by decide) ((by decide +kernel : 17∣2^1324+1).trans hd)
  exact dis 17 PrimeCert.prime_17 (by decide) (by decide) ((by decide +kernel : 17∣2^1324+1).trans hd) 21389674513313 h21389674513313 (by decide +kernel)
theorem excludes_1327 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%2654≠1327 := by
  intro h
  have hd : 2^1327+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=1327) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h7963 : 7963∈P := seed 7963 prime_7963 (by decide) (by decide) ((by decide +kernel : 7963∣2^1327+1).trans hd)
  have h181 : 181∈P := step 181 PrimeCert.prime_181 (by decide) (by decide) 7963 h7963 (by decide +kernel)
  have h13 : 13∈P := step 13 PrimeCert.prime_13 (by decide) (by decide) 181 h181 (by decide +kernel)
  have h7 : 7∈P := step 7 PrimeCert.prime_7 (by decide) (by decide) 181 h181 (by decide +kernel)
  exact (by decide : 13≠181) (unique 7 PrimeCert.prime_7 (by decide) (by decide) 13 h13 181 h181 (by decide +kernel) (by decide +kernel))
theorem excludes_1328 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%2656≠1328 := by
  intro h
  have hd : 2^1328+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=1328) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h339430154689 : 339430154689∈P := seed 339430154689 prime_339430154689 (by decide) (by decide) ((by decide +kernel : 339430154689∣2^1328+1).trans hd)
  exact square 11 PrimeCert.prime_11 (by decide) (by decide) 339430154689 h339430154689 (by decide +kernel)
theorem excludes_1336 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%2672≠1336 := by
  intro h
  have hd : 2^1336+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=1336) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h109857033950628973150800380121227622775122904993 : 109857033950628973150800380121227622775122904993∈P := seed 109857033950628973150800380121227622775122904993 prime_109857033950628973150800380121227622775122904993 (by decide) (by decide) ((by decide +kernel : 109857033950628973150800380121227622775122904993∣2^1336+1).trans hd)
  exact square 7 PrimeCert.prime_7 (by decide) (by decide) 109857033950628973150800380121227622775122904993 h109857033950628973150800380121227622775122904993 (by decide +kernel)
#print axioms excludes_1336
end Batch66
end Erdos1052.BinarySieve
