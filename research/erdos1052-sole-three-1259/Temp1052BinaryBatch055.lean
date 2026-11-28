import Temp1052BinarySmallPrimes
import OMAReductions.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1
/-! Exact binary congruence exclusions, with cube-root Pocklington certificates. -/
open OMA.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1
namespace Erdos1052.BinarySieve
set_option maxRecDepth 16000
set_option maxHeartbeats 4000000
set_option exponentiation.threshold 5000
namespace Batch55
theorem prime_13297 : Nat.Prime 13297 := prime_cert%
  [small {3; 7},
   pock3 (13297, 5, 1, 7, 2 ^ 4 * 3)]

theorem prime_36161 : Nat.Prime 36161 := prime_cert%
  [small {5},
   pock3 (36161, 3, 1, 0, 2 ^ 6 * 5)]

theorem prime_10173539 : Nat.Prime 10173539 := prime_cert%
  [small {3; 7; 11},
   pock3 (4817, 3, 1, 0, 2 ^ 4 * 7),
   pock3 (317923, 2, 1, 0, 2 * 3 * 11 * 4817),
   pock3 (5086769, 3, 1, 0, 2 ^ 4 * 317923),
   pock3 (10173539, 2, 1, 0, 2 * 5086769)]

theorem prime_26446729 : Nat.Prime 26446729 := prime_cert%
  [small {3; 7; 11},
   pock3 (26446729, 37, 1, 0, 2 ^ 3 * 3 * 7 * 11 ^ 2)]

theorem prime_360737327 : Nat.Prime 360737327 := prime_cert%
  [small {3},
   pock3 (6967, 5, 1, 0, 2 * 3 ^ 4),
   pock3 (360737327, 5, 1, 0, 2 * 6967)]

theorem prime_476041121 : Nat.Prime 476041121 := prime_cert%
  [small {3; 5; 23},
   pock3 (476041121, 3, 1, 3, 2 ^ 5 * 5 * 23)]

theorem prime_934309676929 : Nat.Prime 934309676929 := prime_cert%
  [small {3; 139},
   pock3 (934309676929, 11, 1, 3, 2 ^ 7 * 3 * 139)]

theorem prime_4498094107721 : Nat.Prime 4498094107721 := prime_cert%
  [small {3; 5; 1109},
   pock3 (4498094107721, 3, 1, 3, 2 ^ 3 * 5 * 1109)]

theorem prime_20354222567550187 : Nat.Prime 20354222567550187 := prime_cert%
  [small {3; 5; 7; 89; 1103},
   pock3 (20354222567550187, 3, 1, 5, 2 * 3 ^ 2 * 7 * 89 * 1103)]

theorem prime_70533063399945787 : Nat.Prime 70533063399945787 := prime_cert%
  [small {3; 397; 1117},
   pock3 (70533063399945787, 3, 1, 3, 2 * 3 * 397 * 1117)]

theorem prime_30248067633191877840469313 : Nat.Prime 30248067633191877840469313 := prime_cert%
  [small {3; 7; 557; 1951},
   pock3 (27591043, 2, 1, 0, 2 * 3 * 1951),
   pock3 (30248067633191877840469313, 3, 1, 7, 2 ^ 6 * 557 * 27591043)]

theorem prime_4256336767013448212687958473829362989881897408337 : Nat.Prime 4256336767013448212687958473829362989881897408337 := prime_cert%
  [small {3; 5; 11; 13; 29; 151; 181; 557},
   pock3 (21512591, 21, 1, 3, 2 * 5 * 11 ^ 2),
   pock3 (559327367, 5, 1, 0, 2 * 13 * 21512591),
   pock3 (5896248596722754467118766864249289333679513, 3, 1, 3, 2 ^ 3 * 29 * 151 * 181 * 559327367),
   pock3 (4256336767013448212687958473829362989881897408337, 5, 1, 0, 2 ^ 4 * 3 ^ 4 * 557 * 5896248596722754467118766864249289333679513)]

theorem excludes_1103 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%2206≠1103 := by
  intro h
  have hd : 2^1103+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=1103) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h20354222567550187 : 20354222567550187∈P := seed 20354222567550187 prime_20354222567550187 (by decide) (by decide) ((by decide +kernel : 20354222567550187∣2^1103+1).trans hd)
  have h36161 : 36161∈P := step 36161 prime_36161 (by decide) (by decide) 20354222567550187 h20354222567550187 (by decide +kernel)
  exact square 7 PrimeCert.prime_7 (by decide) (by decide) 36161 h36161 (by decide +kernel)
theorem excludes_1108 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%2216≠1108 := by
  intro h
  have hd : 2^1108+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=1108) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h476041121 : 476041121∈P := seed 476041121 prime_476041121 (by decide) (by decide) ((by decide +kernel : 476041121∣2^1108+1).trans hd)
  have h26446729 : 26446729∈P := step 26446729 prime_26446729 (by decide) (by decide) 476041121 h476041121 (by decide +kernel)
  have h13297 : 13297∈P := seed 13297 prime_13297 (by decide) (by decide) ((by decide +kernel : 13297∣2^1108+1).trans hd)
  have h109 : 109∈P := step 109 PrimeCert.prime_109 (by decide) (by decide) 13297 h13297 (by decide +kernel)
  have h5 : 5∈P := step 5 PrimeCert.prime_5 (by decide) (by decide) 109 h109 (by decide +kernel)
  exact (by decide : 26446729≠109) (unique 5 PrimeCert.prime_5 (by decide) (by decide) 26446729 h26446729 109 h109 (by decide +kernel) (by decide +kernel))
theorem excludes_1109 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%2218≠1109 := by
  intro h
  have hd : 2^1109+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=1109) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h4498094107721 : 4498094107721∈P := seed 4498094107721 prime_4498094107721 (by decide) (by decide) ((by decide +kernel : 4498094107721∣2^1109+1).trans hd)
  have h599 : 599∈P := step 599 PrimeCert.prime_599 (by decide) (by decide) 4498094107721 h4498094107721 (by decide +kernel)
  exact square 5 PrimeCert.prime_5 (by decide) (by decide) 599 h599 (by decide +kernel)
theorem excludes_1112 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%2224≠1112 := by
  intro h
  have hd : 2^1112+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=1112) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h934309676929 : 934309676929∈P := seed 934309676929 prime_934309676929 (by decide) (by decide) ((by decide +kernel : 934309676929∣2^1112+1).trans hd)
  have h360737327 : 360737327∈P := step 360737327 prime_360737327 (by decide) (by decide) 934309676929 h934309676929 (by decide +kernel)
  have h7 : 7∈P := step 7 PrimeCert.prime_7 (by decide) (by decide) 934309676929 h934309676929 (by decide +kernel)
  exact (by decide : 360737327≠934309676929) (unique 7 PrimeCert.prime_7 (by decide) (by decide) 360737327 h360737327 934309676929 h934309676929 (by decide +kernel) (by decide +kernel))
theorem excludes_1114 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%2228≠1114 := by
  intro h
  have hd : 2^1114+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=1114) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h4256336767013448212687958473829362989881897408337 : 4256336767013448212687958473829362989881897408337∈P := seed 4256336767013448212687958473829362989881897408337 prime_4256336767013448212687958473829362989881897408337 (by decide) (by decide) ((by decide +kernel : 4256336767013448212687958473829362989881897408337∣2^1114+1).trans hd)
  have h30248067633191877840469313 : 30248067633191877840469313∈P := seed 30248067633191877840469313 prime_30248067633191877840469313 (by decide) (by decide) ((by decide +kernel : 30248067633191877840469313∣2^1114+1).trans hd)
  have h41 : 41∈P := step 41 PrimeCert.prime_41 (by decide) (by decide) 30248067633191877840469313 h30248067633191877840469313 (by decide +kernel)
  exact (by decide : 4256336767013448212687958473829362989881897408337≠30248067633191877840469313) (unique 41 PrimeCert.prime_41 (by decide) (by decide) 4256336767013448212687958473829362989881897408337 h4256336767013448212687958473829362989881897408337 30248067633191877840469313 h30248067633191877840469313 (by decide +kernel) (by decide +kernel))
theorem excludes_1117 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%2234≠1117 := by
  intro h
  have hd : 2^1117+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=1117) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h70533063399945787 : 70533063399945787∈P := seed 70533063399945787 prime_70533063399945787 (by decide) (by decide) ((by decide +kernel : 70533063399945787∣2^1117+1).trans hd)
  have h10173539 : 10173539∈P := step 10173539 prime_10173539 (by decide) (by decide) 70533063399945787 h70533063399945787 (by decide +kernel)
  have h1619 : 1619∈P := step 1619 PrimeCert.prime_1619 (by decide) (by decide) 70533063399945787 h70533063399945787 (by decide +kernel)
  have h5 : 5∈P := step 5 PrimeCert.prime_5 (by decide) (by decide) 1619 h1619 (by decide +kernel)
  exact (by decide : 10173539≠1619) (unique 5 PrimeCert.prime_5 (by decide) (by decide) 10173539 h10173539 1619 h1619 (by decide +kernel) (by decide +kernel))
#print axioms excludes_1117
end Batch55
end Erdos1052.BinarySieve
