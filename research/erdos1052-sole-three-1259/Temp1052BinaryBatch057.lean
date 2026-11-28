import Temp1052BinarySmallPrimes
import OMAReductions.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1
/-! Exact binary congruence exclusions, with cube-root Pocklington certificates. -/
open OMA.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1
namespace Erdos1052.BinarySieve
set_option maxRecDepth 16000
set_option maxHeartbeats 4000000
set_option exponentiation.threshold 5000
namespace Batch57
theorem prime_9209 : Nat.Prime 9209 := prime_cert%
  [small {1151},
   pock3 (9209, 3, 1, 0, 2 ^ 3 * 1151)]

theorem prime_264731 : Nat.Prime 264731 := prime_cert%
  [small {3; 5; 23},
   pock3 (264731, 6, 1, 3, 2 * 5 * 23)]

theorem prime_386111803369 : Nat.Prime 386111803369 := prime_cert%
  [small {3; 571},
   pock3 (386111803369, 7, 1, 3, 2 ^ 3 * 3 * 571)]

theorem prime_3772896236651 : Nat.Prime 3772896236651 := prime_cert%
  [small {5; 103; 1153},
   pock3 (3772896236651, 6, 1, 0, 2 * 5 ^ 2 * 103 * 1153)]

theorem excludes_1142 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%2284≠1142 := by
  intro h
  have hd : 2^1142+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=1142) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h386111803369 : 386111803369∈P := seed 386111803369 prime_386111803369 (by decide) (by decide) ((by decide +kernel : 386111803369∣2^1142+1).trans hd)
  have h5 : 5∈P := seed 5 PrimeCert.prime_5 (by decide) (by decide) ((by decide +kernel : 5∣2^1142+1).trans hd)
  exact dis 5 PrimeCert.prime_5 (by decide) (by decide) ((by decide +kernel : 5∣2^1142+1).trans hd) 386111803369 h386111803369 (by decide +kernel)
theorem excludes_1151 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%2302≠1151 := by
  intro h
  have hd : 2^1151+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=1151) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h264731 : 264731∈P := seed 264731 prime_264731 (by decide) (by decide) ((by decide +kernel : 264731∣2^1151+1).trans hd)
  have h9209 : 9209∈P := seed 9209 prime_9209 (by decide) (by decide) ((by decide +kernel : 9209∣2^1151+1).trans hd)
  have h307 : 307∈P := step 307 PrimeCert.prime_307 (by decide) (by decide) 9209 h9209 (by decide +kernel)
  have h13 : 13∈P := step 13 PrimeCert.prime_13 (by decide) (by decide) 264731 h264731 (by decide +kernel)
  have h7 : 7∈P := step 7 PrimeCert.prime_7 (by decide) (by decide) 307 h307 (by decide +kernel)
  exact (by decide : 13≠307) (unique 7 PrimeCert.prime_7 (by decide) (by decide) 13 h13 307 h307 (by decide +kernel) (by decide +kernel))
theorem excludes_1153 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%2306≠1153 := by
  intro h
  have hd : 2^1153+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=1153) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h3772896236651 : 3772896236651∈P := seed 3772896236651 prime_3772896236651 (by decide) (by decide) ((by decide +kernel : 3772896236651∣2^1153+1).trans hd)
  have h193 : 193∈P := step 193 PrimeCert.prime_193 (by decide) (by decide) 3772896236651 h3772896236651 (by decide +kernel)
  have h97 : 97∈P := step 97 PrimeCert.prime_97 (by decide) (by decide) 193 h193 (by decide +kernel)
  exact square 7 PrimeCert.prime_7 (by decide) (by decide) 97 h97 (by decide +kernel)
theorem excludes_1154 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%2308≠1154 := by
  intro h
  have hd : 2^1154+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=1154) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h2309 : 2309∈P := seed 2309 PrimeCert.prime_2309 (by decide) (by decide) ((by decide +kernel : 2309∣2^1154+1).trans hd)
  have h5 : 5∈P := seed 5 PrimeCert.prime_5 (by decide) (by decide) ((by decide +kernel : 5∣2^1154+1).trans hd)
  exact dis 5 PrimeCert.prime_5 (by decide) (by decide) ((by decide +kernel : 5∣2^1154+1).trans hd) 2309 h2309 (by decide +kernel)
#print axioms excludes_1154
end Batch57
end Erdos1052.BinarySieve
