import Temp1052BinarySmallPrimes
import OMAReductions.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1
/-! Exact binary congruence exclusions, with cube-root Pocklington certificates. -/
open OMA.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1
namespace Erdos1052.BinarySieve
set_option maxRecDepth 16000
set_option maxHeartbeats 4000000
set_option exponentiation.threshold 5000
namespace Batch63
theorem prime_18229 : Nat.Prime 18229 := prime_cert%
  [small {3; 7},
   pock3 (18229, 2, 1, 0, 2 ^ 2 * 3 * 7 ^ 2)]

theorem prime_65537 : Nat.Prime 65537 := prime_cert%
  [small {2},
   small {65537}]

theorem prime_328121 : Nat.Prime 328121 := prime_cert%
  [small {5; 13},
   pock3 (328121, 3, 1, 0, 2 ^ 3 * 5 * 13)]

theorem prime_888793 : Nat.Prime 888793 := prime_cert%
  [small {3; 29},
   pock3 (888793, 5, 1, 0, 2 ^ 3 * 3 * 29)]

theorem prime_3107971 : Nat.Prime 3107971 := prime_cert%
  [small {3; 7},
   pock3 (3107971, 10, 1, 7, 2 * 3 ^ 5)]

theorem prime_179945878564767547 : Nat.Prime 179945878564767547 := prime_cert%
  [small {3; 5; 7; 11; 19; 73},
   pock3 (179945878564767547, 5, 1, 5, 2 * 3 ^ 2 * 7 * 11 ^ 2 * 19 * 73)]

theorem prime_329206353952848706811958574981534811137 : Nat.Prime 329206353952848706811958574981534811137 := prime_cert%
  [small {3; 5; 7; 13; 17; 19; 37; 79; 127; 607; 2693},
   pock3 (127301, 2, 1, 7, 2 ^ 2 * 5 ^ 2),
   pock3 (5387, 2, 1, 0, 2 * 2693),
   pock3 (872056237387443473, 3, 1, 3, 2 ^ 4 * 7 * 13 * 19 * 5387),
   pock3 (507421419907334834410452157, 2, 1, 0, 2 ^ 2 * 3 * 17 * 37 * 127 * 607 * 872056237387443473),
   pock3 (329206353952848706811958574981534811137, 5, 1, 0, 2 ^ 10 * 3 ^ 2 * 7 * 79 * 127301 * 507421419907334834410452157)]

theorem excludes_1262 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%2524≠1262 := by
  intro h
  have hd : 2^1262+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=1262) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h328121 : 328121∈P := seed 328121 prime_328121 (by decide) (by decide) ((by decide +kernel : 328121∣2^1262+1).trans hd)
  have h18229 : 18229∈P := step 18229 prime_18229 (by decide) (by decide) 328121 h328121 (by decide +kernel)
  have h5 : 5∈P := seed 5 PrimeCert.prime_5 (by decide) (by decide) ((by decide +kernel : 5∣2^1262+1).trans hd)
  exact dis 5 PrimeCert.prime_5 (by decide) (by decide) ((by decide +kernel : 5∣2^1262+1).trans hd) 18229 h18229 (by decide +kernel)
theorem excludes_1264 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%2528≠1264 := by
  intro h
  have hd : 2^1264+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=1264) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h329206353952848706811958574981534811137 : 329206353952848706811958574981534811137∈P := seed 329206353952848706811958574981534811137 prime_329206353952848706811958574981534811137 (by decide) (by decide) ((by decide +kernel : 329206353952848706811958574981534811137∣2^1264+1).trans hd)
  have h65537 : 65537∈P := seed 65537 prime_65537 (by decide) (by decide) ((by decide +kernel : 65537∣2^1264+1).trans hd)
  have h331 : 331∈P := step 331 PrimeCert.prime_331 (by decide) (by decide) 65537 h65537 (by decide +kernel)
  have h83 : 83∈P := step 83 PrimeCert.prime_83 (by decide) (by decide) 331 h331 (by decide +kernel)
  have h13 : 13∈P := step 13 PrimeCert.prime_13 (by decide) (by decide) 329206353952848706811958574981534811137 h329206353952848706811958574981534811137 (by decide +kernel)
  have h7 : 7∈P := step 7 PrimeCert.prime_7 (by decide) (by decide) 13 h13 (by decide +kernel)
  exact (by decide : 83≠13) (unique 7 PrimeCert.prime_7 (by decide) (by decide) 83 h83 13 h13 (by decide +kernel) (by decide +kernel))
theorem excludes_1277 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%2554≠1277 := by
  intro h
  have hd : 2^1277+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=1277) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h179945878564767547 : 179945878564767547∈P := seed 179945878564767547 prime_179945878564767547 (by decide) (by decide) ((by decide +kernel : 179945878564767547∣2^1277+1).trans hd)
  have h888793 : 888793∈P := seed 888793 prime_888793 (by decide) (by decide) ((by decide +kernel : 888793∣2^1277+1).trans hd)
  have h17 : 17∈P := step 17 PrimeCert.prime_17 (by decide) (by decide) 888793 h888793 (by decide +kernel)
  exact (by decide : 179945878564767547≠888793) (unique 17 PrimeCert.prime_17 (by decide) (by decide) 179945878564767547 h179945878564767547 888793 h888793 (by decide +kernel) (by decide +kernel))
theorem excludes_1279 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%2558≠1279 := by
  intro h
  have hd : 2^1279+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=1279) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h3107971 : 3107971∈P := seed 3107971 prime_3107971 (by decide) (by decide) ((by decide +kernel : 3107971∣2^1279+1).trans hd)
  exact square 7 PrimeCert.prime_7 (by decide) (by decide) 3107971 h3107971 (by decide +kernel)
#print axioms excludes_1279
end Batch63
end Erdos1052.BinarySieve
