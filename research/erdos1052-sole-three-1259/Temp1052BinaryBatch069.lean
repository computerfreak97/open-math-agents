import Temp1052BinarySmallPrimes
import OMAReductions.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1
/-! Exact binary congruence exclusions, with cube-root Pocklington certificates. -/
open OMA.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1
namespace Erdos1052.BinarySieve
set_option maxRecDepth 16000
set_option maxHeartbeats 4000000
set_option exponentiation.threshold 5000
namespace Batch69
theorem prime_8329 : Nat.Prime 8329 := prime_cert%
  [small {3},
   pock3 (8329, 7, 1, 3, 2 ^ 3 * 3)]

theorem prime_11057 : Nat.Prime 11057 := prime_cert%
  [small {691},
   pock3 (11057, 3, 1, 0, 2 ^ 4 * 691)]

theorem prime_16657 : Nat.Prime 16657 := prime_cert%
  [small {3; 5},
   pock3 (16657, 5, 1, 5, 2 ^ 4 * 3)]

theorem prime_33577 : Nat.Prime 33577 := prime_cert%
  [small {3; 1399},
   pock3 (33577, 5, 1, 0, 2 ^ 3 * 3 * 1399)]

theorem prime_6345222049 : Nat.Prime 6345222049 := prime_cert%
  [small {3; 11; 17},
   pock3 (6345222049, 17, 1, 17, 2 ^ 5 * 3 ^ 3 * 11)]

theorem prime_1130582443252921249 : Nat.Prime 1130582443252921249 := prime_cert%
  [small {3; 37; 47; 67; 173; 461},
   pock3 (1448395086773, 2, 1, 0, 2 ^ 2 * 37 * 67 * 461),
   pock3 (1130582443252921249, 7, 1, 0, 2 ^ 5 * 3 * 47 * 173 * 1448395086773)]

theorem prime_113738319658736238418567892099 : Nat.Prime 113738319658736238418567892099 := prime_cert%
  [small {3; 11; 19; 31; 1381; 2707},
   pock3 (24593449, 14, 1, 0, 2 ^ 3 * 3 * 11 * 19),
   pock3 (113738319658736238418567892099, 6, 1, 0, 2 * 31 * 1381 * 2707 * 24593449)]

theorem prime_10419650035703431085434509603569 : Nat.Prime 10419650035703431085434509603569 := prime_cert%
  [small {3; 5; 7; 11; 29; 347},
   pock3 (23911, 6, 1, 3, 2 * 3 * 5),
   pock3 (8089, 17, 1, <, 2 ^ 3 * 3),
   pock3 (6323, 2, 1, 0, 2 * 29),
   pock3 (88523, 2, 1, 0, 2 * 7 * 6323),
   pock3 (2124553, 5, 1, 0, 2 ^ 3 * 3 * 88523),
   pock3 (305935633, 5, 1, 0, 2 ^ 4 * 3 ^ 2 * 2124553),
   pock3 (78488483075683329865019, 6, 1, 0, 2 * 11 * 8089 * 305935633),
   pock3 (10419650035703431085434509603569, 3, 1, 0, 2 ^ 4 * 347 * 23911 * 78488483075683329865019)]

theorem excludes_1381 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%2762≠1381 := by
  intro h
  have hd : 2^1381+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=1381) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h113738319658736238418567892099 : 113738319658736238418567892099∈P := seed 113738319658736238418567892099 prime_113738319658736238418567892099 (by decide) (by decide) ((by decide +kernel : 113738319658736238418567892099∣2^1381+1).trans hd)
  exact square 5 PrimeCert.prime_5 (by decide) (by decide) 113738319658736238418567892099 h113738319658736238418567892099 (by decide +kernel)
theorem excludes_1382 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%2764≠1382 := by
  intro h
  have hd : 2^1382+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=1382) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h11057 : 11057∈P := seed 11057 prime_11057 (by decide) (by decide) ((by decide +kernel : 11057∣2^1382+1).trans hd)
  have h19 : 19∈P := step 19 PrimeCert.prime_19 (by decide) (by decide) 11057 h11057 (by decide +kernel)
  have h5 : 5∈P := seed 5 PrimeCert.prime_5 (by decide) (by decide) ((by decide +kernel : 5∣2^1382+1).trans hd)
  exact dis 5 PrimeCert.prime_5 (by decide) (by decide) ((by decide +kernel : 5∣2^1382+1).trans hd) 19 h19 (by decide +kernel)
theorem excludes_1384 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%2768≠1384 := by
  intro h
  have hd : 2^1384+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=1384) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h1130582443252921249 : 1130582443252921249∈P := seed 1130582443252921249 prime_1130582443252921249 (by decide) (by decide) ((by decide +kernel : 1130582443252921249∣2^1384+1).trans hd)
  exact square 5 PrimeCert.prime_5 (by decide) (by decide) 1130582443252921249 h1130582443252921249 (by decide +kernel)
theorem excludes_1388 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%2776≠1388 := by
  intro h
  have hd : 2^1388+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=1388) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h10419650035703431085434509603569 : 10419650035703431085434509603569∈P := seed 10419650035703431085434509603569 prime_10419650035703431085434509603569 (by decide) (by decide) ((by decide +kernel : 10419650035703431085434509603569∣2^1388+1).trans hd)
  have h16657 : 16657∈P := seed 16657 prime_16657 (by decide) (by decide) ((by decide +kernel : 16657∣2^1388+1).trans hd)
  have h8329 : 8329∈P := step 8329 prime_8329 (by decide) (by decide) 16657 h16657 (by decide +kernel)
  have h5 : 5∈P := step 5 PrimeCert.prime_5 (by decide) (by decide) 10419650035703431085434509603569 h10419650035703431085434509603569 (by decide +kernel)
  exact (by decide : 8329≠10419650035703431085434509603569) (unique 5 PrimeCert.prime_5 (by decide) (by decide) 8329 h8329 10419650035703431085434509603569 h10419650035703431085434509603569 (by decide +kernel) (by decide +kernel))
theorem excludes_1396 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%2792≠1396 := by
  intro h
  have hd : 2^1396+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=1396) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h6345222049 : 6345222049∈P := seed 6345222049 prime_6345222049 (by decide) (by decide) ((by decide +kernel : 6345222049∣2^1396+1).trans hd)
  exact square 5 PrimeCert.prime_5 (by decide) (by decide) 6345222049 h6345222049 (by decide +kernel)
theorem excludes_1399 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%2798≠1399 := by
  intro h
  have hd : 2^1399+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=1399) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h33577 : 33577∈P := seed 33577 prime_33577 (by decide) (by decide) ((by decide +kernel : 33577∣2^1399+1).trans hd)
  have h163 : 163∈P := step 163 PrimeCert.prime_163 (by decide) (by decide) 33577 h33577 (by decide +kernel)
  have h103 : 103∈P := step 103 PrimeCert.prime_103 (by decide) (by decide) 33577 h33577 (by decide +kernel)
  have h41 : 41∈P := step 41 PrimeCert.prime_41 (by decide) (by decide) 163 h163 (by decide +kernel)
  have h13 : 13∈P := step 13 PrimeCert.prime_13 (by decide) (by decide) 103 h103 (by decide +kernel)
  have h7 : 7∈P := step 7 PrimeCert.prime_7 (by decide) (by decide) 13 h13 (by decide +kernel)
  exact (by decide : 41≠13) (unique 7 PrimeCert.prime_7 (by decide) (by decide) 41 h41 13 h13 (by decide +kernel) (by decide +kernel))
#print axioms excludes_1399
end Batch69
end Erdos1052.BinarySieve
