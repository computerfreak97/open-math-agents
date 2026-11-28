import Temp1052BinarySmallPrimes
import OMAReductions.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1
/-! Exact binary congruence exclusions, with cube-root Pocklington certificates. -/
open OMA.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1
namespace Erdos1052.BinarySieve
set_option maxRecDepth 16000
set_option maxHeartbeats 4000000
set_option exponentiation.threshold 5000
namespace Batch52
theorem prime_8369 : Nat.Prime 8369 := prime_cert%
  [small {523},
   pock3 (8369, 3, 1, 0, 2 ^ 4 * 523)]

theorem prime_1211489 : Nat.Prime 1211489 := prime_cert%
  [small {17},
   pock3 (1211489, 3, 1, 0, 2 ^ 5 * 17 ^ 2)]

theorem prime_454261889 : Nat.Prime 454261889 := prime_cert%
  [small {131},
   pock3 (454261889, 3, 1, 0, 2 ^ 7 * 131)]

theorem prime_22625271329336833 : Nat.Prime 22625271329336833 := prime_cert%
  [small {3; 5; 13; 31},
   pock3 (22625271329336833, 5, 1, 5, 2 ^ 9 * 3 * 13 * 31)]

theorem prime_37456492962964173214784249 : Nat.Prime 37456492962964173214784249 := prime_cert%
  [small {7; 157; 521; 857},
   pock3 (37456492962964173214784249, 3, 1, 7, 2 ^ 3 * 7 * 157 * 521 * 857)]

theorem prime_2985705340255877974384457755217875800152021182151468875486121347 : Nat.Prime 2985705340255877974384457755217875800152021182151468875486121347 := prime_cert%
  [small {3; 7; 13; 17; 29; 1051},
   pock3 (6323, 2, 1, 0, 2 * 29),
   pock3 (16548664495716809, 3, 1, 3, 2 ^ 3 * 7 * 13 ^ 2 * 17 ^ 2),
   pock3 (418548822425669533229, 2, 1, 0, 2 ^ 2 * 6323 * 16548664495716809),
   pock3 (2985705340255877974384457755217875800152021182151468875486121347, 5, 1, 7, 2 * 3 * 1051 * 418548822425669533229)]

theorem excludes_1042 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%2084≠1042 := by
  intro h
  have hd : 2^1042+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=1042) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h37456492962964173214784249 : 37456492962964173214784249∈P := seed 37456492962964173214784249 prime_37456492962964173214784249 (by decide) (by decide) ((by decide +kernel : 37456492962964173214784249∣2^1042+1).trans hd)
  exact square 5 PrimeCert.prime_5 (by decide) (by decide) 37456492962964173214784249 h37456492962964173214784249 (by decide +kernel)
theorem excludes_1046 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%2092≠1046 := by
  intro h
  have hd : 2^1046+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=1046) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h8369 : 8369∈P := seed 8369 prime_8369 (by decide) (by decide) ((by decide +kernel : 8369∣2^1046+1).trans hd)
  have h5 : 5∈P := seed 5 PrimeCert.prime_5 (by decide) (by decide) ((by decide +kernel : 5∣2^1046+1).trans hd)
  exact dis 5 PrimeCert.prime_5 (by decide) (by decide) ((by decide +kernel : 5∣2^1046+1).trans hd) 8369 h8369 (by decide +kernel)
theorem excludes_1048 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%2096≠1048 := by
  intro h
  have hd : 2^1048+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=1048) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h454261889 : 454261889∈P := seed 454261889 prime_454261889 (by decide) (by decide) ((by decide +kernel : 454261889∣2^1048+1).trans hd)
  have h1211489 : 1211489∈P := seed 1211489 prime_1211489 (by decide) (by decide) ((by decide +kernel : 1211489∣2^1048+1).trans hd)
  have h5 : 5∈P := step 5 PrimeCert.prime_5 (by decide) (by decide) 1211489 h1211489 (by decide +kernel)
  exact (by decide : 454261889≠1211489) (unique 5 PrimeCert.prime_5 (by decide) (by decide) 454261889 h454261889 1211489 h1211489 (by decide +kernel) (by decide +kernel))
theorem excludes_1049 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%2098≠1049 := by
  intro h
  have hd : 2^1049+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=1049) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h2099 : 2099∈P := seed 2099 PrimeCert.prime_2099 (by decide) (by decide) ((by decide +kernel : 2099∣2^1049+1).trans hd)
  exact square 5 PrimeCert.prime_5 (by decide) (by decide) 2099 h2099 (by decide +kernel)
theorem excludes_1051 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%2102≠1051 := by
  intro h
  have hd : 2^1051+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=1051) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h2985705340255877974384457755217875800152021182151468875486121347 : 2985705340255877974384457755217875800152021182151468875486121347∈P := seed 2985705340255877974384457755217875800152021182151468875486121347 prime_2985705340255877974384457755217875800152021182151468875486121347 (by decide) (by decide) ((by decide +kernel : 2985705340255877974384457755217875800152021182151468875486121347∣2^1051+1).trans hd)
  exact square 7 PrimeCert.prime_7 (by decide) (by decide) 2985705340255877974384457755217875800152021182151468875486121347 h2985705340255877974384457755217875800152021182151468875486121347 (by decide +kernel)
theorem excludes_1052 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%2104≠1052 := by
  intro h
  have hd : 2^1052+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=1052) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h22625271329336833 : 22625271329336833∈P := seed 22625271329336833 prime_22625271329336833 (by decide) (by decide) ((by decide +kernel : 22625271329336833∣2^1052+1).trans hd)
  have h17 : 17∈P := seed 17 PrimeCert.prime_17 (by decide) (by decide) ((by decide +kernel : 17∣2^1052+1).trans hd)
  exact dis 17 PrimeCert.prime_17 (by decide) (by decide) ((by decide +kernel : 17∣2^1052+1).trans hd) 22625271329336833 h22625271329336833 (by decide +kernel)
#print axioms excludes_1052
end Batch52
end Erdos1052.BinarySieve
