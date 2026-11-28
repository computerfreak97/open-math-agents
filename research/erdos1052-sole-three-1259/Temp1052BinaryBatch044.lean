import Temp1052BinarySmallPrimes
import OMAReductions.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1
/-! Exact binary congruence exclusions, with cube-root Pocklington certificates. -/
open OMA.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1
namespace Erdos1052.BinarySieve
set_option maxRecDepth 16000
set_option maxHeartbeats 4000000
set_option exponentiation.threshold 5000
namespace Batch44
theorem prime_5323 : Nat.Prime 5323 := prime_cert%
  [small {3; 887},
   pock3 (5323, 5, 1, 0, 2 * 3 * 887)]

theorem prime_10597 : Nat.Prime 10597 := prime_cert%
  [small {3; 883},
   pock3 (10597, 5, 1, 0, 2 ^ 2 * 3 * 883)]

theorem prime_21193 : Nat.Prime 21193 := prime_cert%
  [small {3; 883},
   pock3 (21193, 11, 1, 0, 2 ^ 3 * 3 * 883)]

theorem prime_294923 : Nat.Prime 294923 := prime_cert%
  [small {3; 167},
   pock3 (294923, 5, 1, 3, 2 * 167)]

theorem prime_1391521 : Nat.Prime 1391521 := prime_cert%
  [small {3; 5},
   pock3 (1391521, 7, 1, 5, 2 ^ 5 * 3 * 5)]

theorem prime_3615349 : Nat.Prime 3615349 := prime_cert%
  [small {3; 11; 61},
   pock3 (3615349, 7, 1, 0, 2 ^ 2 * 3 * 11 * 61)]

theorem prime_42295049 : Nat.Prime 42295049 := prime_cert%
  [small {17; 353},
   pock3 (42295049, 7, 1, 0, 2 ^ 3 * 17 * 353)]

theorem prime_1345517777 : Nat.Prime 1345517777 := prime_cert%
  [small {3; 139},
   pock3 (1345517777, 3, 1, 3, 2 ^ 4 * 139)]

theorem prime_773339215189 : Nat.Prime 773339215189 := prime_cert%
  [small {3; 5; 7; 443},
   pock3 (9283, 2, 1, 5, 2 * 3 * 7),
   pock3 (773339215189, 6, 1, 0, 2 ^ 2 * 3 * 443 * 9283)]

theorem excludes_881 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%1762≠881 := by
  intro h
  have hd : 2^881+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=881) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h42295049 : 42295049∈P := seed 42295049 prime_42295049 (by decide) (by decide) ((by decide +kernel : 42295049∣2^881+1).trans hd)
  exact square 5 PrimeCert.prime_5 (by decide) (by decide) 42295049 h42295049 (by decide +kernel)
theorem excludes_883 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%1766≠883 := by
  intro h
  have hd : 2^883+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=883) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h294923 : 294923∈P := seed 294923 prime_294923 (by decide) (by decide) ((by decide +kernel : 294923∣2^883+1).trans hd)
  have h21193 : 21193∈P := seed 21193 prime_21193 (by decide) (by decide) ((by decide +kernel : 21193∣2^883+1).trans hd)
  have h10597 : 10597∈P := step 10597 prime_10597 (by decide) (by decide) 21193 h21193 (by decide +kernel)
  have h7 : 7∈P := step 7 PrimeCert.prime_7 (by decide) (by decide) 294923 h294923 (by decide +kernel)
  exact (by decide : 10597≠294923) (unique 7 PrimeCert.prime_7 (by decide) (by decide) 10597 h10597 294923 h294923 (by decide +kernel) (by decide +kernel))
theorem excludes_886 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%1772≠886 := by
  intro h
  have hd : 2^886+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=886) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h773339215189 : 773339215189∈P := seed 773339215189 prime_773339215189 (by decide) (by decide) ((by decide +kernel : 773339215189∣2^886+1).trans hd)
  have h5 : 5∈P := seed 5 PrimeCert.prime_5 (by decide) (by decide) ((by decide +kernel : 5∣2^886+1).trans hd)
  exact dis 5 PrimeCert.prime_5 (by decide) (by decide) ((by decide +kernel : 5∣2^886+1).trans hd) 773339215189 h773339215189 (by decide +kernel)
theorem excludes_887 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%1774≠887 := by
  intro h
  have hd : 2^887+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=887) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h5323 : 5323∈P := seed 5323 prime_5323 (by decide) (by decide) ((by decide +kernel : 5323∣2^887+1).trans hd)
  exact square 11 PrimeCert.prime_11 (by decide) (by decide) 5323 h5323 (by decide +kernel)
theorem excludes_892 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%1784≠892 := by
  intro h
  have hd : 2^892+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=892) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h1345517777 : 1345517777∈P := seed 1345517777 prime_1345517777 (by decide) (by decide) ((by decide +kernel : 1345517777∣2^892+1).trans hd)
  have h1391521 : 1391521∈P := seed 1391521 prime_1391521 (by decide) (by decide) ((by decide +kernel : 1391521∣2^892+1).trans hd)
  have h11 : 11∈P := step 11 PrimeCert.prime_11 (by decide) (by decide) 1391521 h1391521 (by decide +kernel)
  exact (by decide : 1345517777≠1391521) (unique 11 PrimeCert.prime_11 (by decide) (by decide) 1345517777 h1345517777 1391521 h1391521 (by decide +kernel) (by decide +kernel))
theorem excludes_898 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%1796≠898 := by
  intro h
  have hd : 2^898+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=898) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h3615349 : 3615349∈P := seed 3615349 prime_3615349 (by decide) (by decide) ((by decide +kernel : 3615349∣2^898+1).trans hd)
  exact square 5 PrimeCert.prime_5 (by decide) (by decide) 3615349 h3615349 (by decide +kernel)
#print axioms excludes_898
end Batch44
end Erdos1052.BinarySieve
