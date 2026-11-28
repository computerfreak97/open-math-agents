import Temp1052BinarySmallPrimes
import OMAReductions.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1
/-! Exact binary congruence exclusions, with cube-root Pocklington certificates. -/
open OMA.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1
namespace Erdos1052.BinarySieve
set_option maxRecDepth 16000
set_option maxHeartbeats 4000000
set_option exponentiation.threshold 5000
namespace Batch39
theorem prime_16829 : Nat.Prime 16829 := prime_cert%
  [small {3; 7},
   pock3 (16829, 2, 1, 3, 2 ^ 2 * 7)]

theorem prime_25409 : Nat.Prime 25409 := prime_cert%
  [small {397},
   pock3 (25409, 3, 1, 0, 2 ^ 6 * 397)]

theorem prime_72497 : Nat.Prime 72497 := prime_cert%
  [small {23},
   pock3 (72497, 5, 1, 0, 2 ^ 4 * 23)]

theorem prime_875107 : Nat.Prime 875107 := prime_cert%
  [small {3; 61},
   pock3 (875107, 3, 1, 0, 2 * 3 ^ 2 * 61)]

theorem prime_3050841968833 : Nat.Prime 3050841968833 := prime_cert%
  [small {3; 7; 11; 197},
   pock3 (3050841968833, 11, 1, 11, 2 ^ 6 * 3 * 7 * 197)]

theorem prime_5405369360996178738798259049 : Nat.Prime 5405369360996178738798259049 := prime_cert%
  [small {3; 7; 11; 631; 787},
   pock3 (6343, 3, 1, 3, 2 * 3 * 7),
   pock3 (4897927, 3, 1, 7, 2 * 3 ^ 2 * 11),
   pock3 (858540241581349863214463, 5, 1, 0, 2 * 7 * 631 * 6343 * 4897927),
   pock3 (5405369360996178738798259049, 3, 1, 0, 2 ^ 3 * 787 * 858540241581349863214463)]

theorem prime_8214796852906477415899530941807101361 : Nat.Prime 8214796852906477415899530941807101361 := prime_cert%
  [small {3; 5; 13; 31; 103; 199},
   pock3 (305413, 2, 1, 3, 2 ^ 2 * 3 * 31),
   pock3 (8214796852906477415899530941807101361, 3, 1, 3, 2 ^ 4 * 5 * 13 * 103 * 199 * 305413)]

theorem prime_1120993897358460578404490502184135771743858065308635982721119473885677535372544659994092289 : Nat.Prime 1120993897358460578404490502184135771743858065308635982721119473885677535372544659994092289 := prime_cert%
  [small {3; 5; 13; 17; 31; 79; 241; 521; 797; 2777},
   pock3 (10369, 13, 1, 0, 2 ^ 7 * 3 ^ 4),
   pock3 (7669, 2, 1, 0, 2 ^ 2 * 3 ^ 3),
   pock3 (30677, 2, 1, 0, 2 ^ 2 * 7669),
   pock3 (74383171, 2, 1, 0, 2 * 3 * 5 * 521),
   pock3 (62386800703, 3, 1, 0, 2 * 3 * 17 * 31 * 79),
   pock3 (1120993897358460578404490502184135771743858065308635982721119473885677535372544659994092289, 29, 1, 13, 2 ^ 8 * 3 * 17 * 241 * 797 * 2777 * 10369 * 30677 * 74383171 * 62386800703)]

theorem excludes_787 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%1574≠787 := by
  intro h
  have hd : 2^787+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=787) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h5405369360996178738798259049 : 5405369360996178738798259049∈P := seed 5405369360996178738798259049 prime_5405369360996178738798259049 (by decide) (by decide) ((by decide +kernel : 5405369360996178738798259049∣2^787+1).trans hd)
  exact square 5 PrimeCert.prime_5 (by decide) (by decide) 5405369360996178738798259049 h5405369360996178738798259049 (by decide +kernel)
theorem excludes_788 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%1576≠788 := by
  intro h
  have hd : 2^788+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=788) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h3050841968833 : 3050841968833∈P := seed 3050841968833 prime_3050841968833 (by decide) (by decide) ((by decide +kernel : 3050841968833∣2^788+1).trans hd)
  have h72497 : 72497∈P := seed 72497 prime_72497 (by decide) (by decide) ((by decide +kernel : 72497∣2^788+1).trans hd)
  have h43 : 43∈P := step 43 PrimeCert.prime_43 (by decide) (by decide) 72497 h72497 (by decide +kernel)
  have h11 : 11∈P := step 11 PrimeCert.prime_11 (by decide) (by decide) 3050841968833 h3050841968833 (by decide +kernel)
  exact (by decide : 43≠3050841968833) (unique 11 PrimeCert.prime_11 (by decide) (by decide) 43 h43 3050841968833 h3050841968833 (by decide +kernel) (by decide +kernel))
theorem excludes_794 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%1588≠794 := by
  intro h
  have hd : 2^794+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=794) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h25409 : 25409∈P := seed 25409 prime_25409 (by decide) (by decide) ((by decide +kernel : 25409∣2^794+1).trans hd)
  have h5 : 5∈P := seed 5 PrimeCert.prime_5 (by decide) (by decide) ((by decide +kernel : 5∣2^794+1).trans hd)
  exact dis 5 PrimeCert.prime_5 (by decide) (by decide) ((by decide +kernel : 5∣2^794+1).trans hd) 25409 h25409 (by decide +kernel)
theorem excludes_796 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%1592≠796 := by
  intro h
  have hd : 2^796+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=796) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h8214796852906477415899530941807101361 : 8214796852906477415899530941807101361∈P := seed 8214796852906477415899530941807101361 prime_8214796852906477415899530941807101361 (by decide) (by decide) ((by decide +kernel : 8214796852906477415899530941807101361∣2^796+1).trans hd)
  have h17 : 17∈P := seed 17 PrimeCert.prime_17 (by decide) (by decide) ((by decide +kernel : 17∣2^796+1).trans hd)
  exact dis 17 PrimeCert.prime_17 (by decide) (by decide) ((by decide +kernel : 17∣2^796+1).trans hd) 8214796852906477415899530941807101361 h8214796852906477415899530941807101361 (by decide +kernel)
theorem excludes_797 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%1594≠797 := by
  intro h
  have hd : 2^797+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=797) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h1120993897358460578404490502184135771743858065308635982721119473885677535372544659994092289 : 1120993897358460578404490502184135771743858065308635982721119473885677535372544659994092289∈P := seed 1120993897358460578404490502184135771743858065308635982721119473885677535372544659994092289 prime_1120993897358460578404490502184135771743858065308635982721119473885677535372544659994092289 (by decide) (by decide) ((by decide +kernel : 1120993897358460578404490502184135771743858065308635982721119473885677535372544659994092289∣2^797+1).trans hd)
  have h875107 : 875107∈P := seed 875107 prime_875107 (by decide) (by decide) ((by decide +kernel : 875107∣2^797+1).trans hd)
  have h16829 : 16829∈P := step 16829 prime_16829 (by decide) (by decide) 875107 h875107 (by decide +kernel)
  have h5 : 5∈P := step 5 PrimeCert.prime_5 (by decide) (by decide) 1120993897358460578404490502184135771743858065308635982721119473885677535372544659994092289 h1120993897358460578404490502184135771743858065308635982721119473885677535372544659994092289 (by decide +kernel)
  exact (by decide : 16829≠1120993897358460578404490502184135771743858065308635982721119473885677535372544659994092289) (unique 5 PrimeCert.prime_5 (by decide) (by decide) 16829 h16829 1120993897358460578404490502184135771743858065308635982721119473885677535372544659994092289 h1120993897358460578404490502184135771743858065308635982721119473885677535372544659994092289 (by decide +kernel) (by decide +kernel))
#print axioms excludes_797
end Batch39
end Erdos1052.BinarySieve
