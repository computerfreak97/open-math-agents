import Temp1052BinarySmallPrimes
import OMAReductions.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1
/-! Exact binary congruence exclusions, with cube-root Pocklington certificates. -/
open OMA.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1
namespace Erdos1052.BinarySieve
set_option maxRecDepth 16000
set_option maxHeartbeats 4000000
set_option exponentiation.threshold 5000
namespace Batch49
theorem prime_3929 : Nat.Prime 3929 := prime_cert%
  [small {491},
   pock3 (3929, 3, 1, 0, 2 ^ 3 * 491)]

theorem prime_102359 : Nat.Prime 102359 := prime_cert%
  [small {11; 61},
   pock3 (102359, 11, 1, 11, 2 * 61)]

theorem prime_614153 : Nat.Prime 614153 := prime_cert%
  [small {7; 11},
   pock3 (614153, 5, 1, 0, 2 ^ 3 * 7 * 11)]

theorem prime_3060209 : Nat.Prime 3060209 := prime_cert%
  [small {193},
   pock3 (3060209, 3, 1, 0, 2 ^ 4 * 193)]

theorem prime_27557081 : Nat.Prime 27557081 := prime_cert%
  [small {5; 691},
   pock3 (27557081, 3, 1, 0, 2 ^ 3 * 5 * 691)]

theorem prime_880060241 : Nat.Prime 880060241 := prime_cert%
  [small {5; 19},
   pock3 (880060241, 3, 1, 0, 2 ^ 4 * 5 * 19 ^ 2)]

theorem prime_22061306071789 : Nat.Prime 22061306071789 := prime_cert%
  [small {3; 7; 101; 499},
   pock3 (22061306071789, 7, 1, 7, 2 ^ 2 * 3 * 101 * 499)]

theorem excludes_982 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%1964≠982 := by
  intro h
  have hd : 2^982+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=982) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h3929 : 3929∈P := seed 3929 prime_3929 (by decide) (by decide) ((by decide +kernel : 3929∣2^982+1).trans hd)
  have h5 : 5∈P := seed 5 PrimeCert.prime_5 (by decide) (by decide) ((by decide +kernel : 5∣2^982+1).trans hd)
  exact dis 5 PrimeCert.prime_5 (by decide) (by decide) ((by decide +kernel : 5∣2^982+1).trans hd) 3929 h3929 (by decide +kernel)
theorem excludes_983 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%1966≠983 := by
  intro h
  have hd : 2^983+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=983) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h880060241 : 880060241∈P := seed 880060241 prime_880060241 (by decide) (by decide) ((by decide +kernel : 880060241∣2^983+1).trans hd)
  have h97 : 97∈P := step 97 PrimeCert.prime_97 (by decide) (by decide) 880060241 h880060241 (by decide +kernel)
  exact square 7 PrimeCert.prime_7 (by decide) (by decide) 97 h97 (by decide +kernel)
theorem excludes_991 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%1982≠991 := by
  intro h
  have hd : 2^991+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=991) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h3060209 : 3060209∈P := seed 3060209 prime_3060209 (by decide) (by decide) ((by decide +kernel : 3060209∣2^991+1).trans hd)
  have h1229 : 1229∈P := step 1229 PrimeCert.prime_1229 (by decide) (by decide) 3060209 h3060209 (by decide +kernel)
  have h5 : 5∈P := step 5 PrimeCert.prime_5 (by decide) (by decide) 3060209 h3060209 (by decide +kernel)
  exact (by decide : 1229≠3060209) (unique 5 PrimeCert.prime_5 (by decide) (by decide) 1229 h1229 3060209 h3060209 (by decide +kernel) (by decide +kernel))
theorem excludes_997 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%1994≠997 := by
  intro h
  have hd : 2^997+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=997) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h27557081 : 27557081∈P := seed 27557081 prime_27557081 (by decide) (by decide) ((by decide +kernel : 27557081∣2^997+1).trans hd)
  have h614153 : 614153∈P := seed 614153 prime_614153 (by decide) (by decide) ((by decide +kernel : 614153∣2^997+1).trans hd)
  have h102359 : 102359∈P := step 102359 prime_102359 (by decide) (by decide) 614153 h614153 (by decide +kernel)
  have h853 : 853∈P := step 853 PrimeCert.prime_853 (by decide) (by decide) 102359 h102359 (by decide +kernel)
  have h7 : 7∈P := step 7 PrimeCert.prime_7 (by decide) (by decide) 27557081 h27557081 (by decide +kernel)
  exact (by decide : 853≠27557081) (unique 7 PrimeCert.prime_7 (by decide) (by decide) 853 h853 27557081 h27557081 (by decide +kernel) (by decide +kernel))
theorem excludes_998 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%1996≠998 := by
  intro h
  have hd : 2^998+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=998) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h22061306071789 : 22061306071789∈P := seed 22061306071789 prime_22061306071789 (by decide) (by decide) ((by decide +kernel : 22061306071789∣2^998+1).trans hd)
  have h5 : 5∈P := seed 5 PrimeCert.prime_5 (by decide) (by decide) ((by decide +kernel : 5∣2^998+1).trans hd)
  exact dis 5 PrimeCert.prime_5 (by decide) (by decide) ((by decide +kernel : 5∣2^998+1).trans hd) 22061306071789 h22061306071789 (by decide +kernel)
#print axioms excludes_998
end Batch49
end Erdos1052.BinarySieve
