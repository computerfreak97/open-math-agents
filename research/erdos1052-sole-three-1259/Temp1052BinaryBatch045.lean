import Temp1052BinarySmallPrimes
import OMAReductions.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1
/-! Exact binary congruence exclusions, with cube-root Pocklington certificates. -/
open OMA.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1
namespace Erdos1052.BinarySieve
set_option maxRecDepth 16000
set_option maxHeartbeats 4000000
set_option exponentiation.threshold 5000
namespace Batch45
theorem prime_3271 : Nat.Prime 3271 := prime_cert%
  [small {3; 5},
   pock3 (3271, 3, 1, 3, 2 * 3 * 5)]

theorem prime_65089 : Nat.Prime 65089 := prime_cert%
  [small {3},
   pock3 (65089, 7, 1, 0, 2 ^ 6 * 3 ^ 2)]

theorem prime_83537 : Nat.Prime 83537 := prime_cert%
  [small {23},
   pock3 (83537, 3, 1, 0, 2 ^ 4 * 23)]

theorem prime_118799 : Nat.Prime 118799 := prime_cert%
  [small {17; 1747},
   pock3 (59399, 7, 1, 0, 2 * 17 * 1747),
   pock3 (118799, 7, 1, 0, 2 * 59399)]

theorem prime_342527 : Nat.Prime 342527 := prime_cert%
  [small {3; 7; 13},
   pock3 (171263, 5, 1, 3, 2 * 7 * 13),
   pock3 (342527, 5, 1, 0, 2 * 171263)]

theorem prime_830833 : Nat.Prime 830833 := prime_cert%
  [small {3; 19},
   pock3 (830833, 15, 1, 0, 2 ^ 4 * 3 * 19)]

theorem prime_14968673 : Nat.Prime 14968673 := prime_cert%
  [small {509},
   pock3 (14968673, 3, 1, 0, 2 ^ 5 * 509)]

theorem prime_346637323 : Nat.Prime 346637323 := prime_cert%
  [small {3; 911},
   pock3 (346637323, 5, 1, 0, 2 * 3 ^ 2 * 911)]

theorem prime_24060283912401409 : Nat.Prime 24060283912401409 := prime_cert%
  [small {3; 7; 229},
   pock3 (24060283912401409, 19, 1, 3, 2 ^ 9 * 3 ^ 2 * 7 * 229)]

theorem prime_8156908781432775187914049 : Nat.Prime 8156908781432775187914049 := prime_cert%
  [small {3; 5; 7; 907; 1279},
   pock3 (8156908781432775187914049, 23, 1, 5, 2 ^ 6 * 3 * 7 * 907 * 1279)]

theorem prime_5845296257595668545524969937697507923682374822769 : Nat.Prime 5845296257595668545524969937697507923682374822769 := prime_cert%
  [small {3; 5; 7; 11; 13; 29; 457},
   pock3 (42362629, 2, 1, 5, 2 ^ 2 * 3 * 7 * 11),
   pock3 (1016703097, 13, 1, 0, 2 ^ 3 * 3 * 42362629),
   pock3 (1419679, 3, 1, 13, 2 * 3 ^ 2 * 13),
   pock3 (3263089108439141, 2, 1, 3, 2 ^ 2 * 5 * 1419679),
   pock3 (5845296257595668545524969937697507923682374822769, 3, 1, 0, 2 ^ 4 * 7 ^ 2 * 29 * 457 * 1016703097 * 3263089108439141)]

theorem prime_9176027840820822557769652003161198049458738352529 : Nat.Prime 9176027840820822557769652003161198049458738352529 := prime_cert%
  [small {3; 7; 11; 23; 29; 37; 229},
   pock3 (4877, 2, 1, 0, 2 ^ 2 * 23),
   pock3 (181967, 5, 1, 3, 2 * 37),
   pock3 (26203249, 11, 1, 0, 2 ^ 4 * 3 ^ 2 * 181967),
   pock3 (104812997, 2, 1, 0, 2 ^ 2 * 26203249),
   pock3 (9176027840820822557769652003161198049458738352529, 3, 1, 3, 2 ^ 4 * 7 * 11 * 29 * 229 * 4877 * 104812997)]

theorem prime_10149175069282879921381147267876162392883116313876609 : Nat.Prime 10149175069282879921381147267876162392883116313876609 := prime_cert%
  [small {3; 7; 13; 31; 113},
   pock3 (939322073, 3, 1, 7, 2 ^ 3 * 13 * 31),
   pock3 (1429249, 11, 1, 3, 2 ^ 8 * 3),
   pock3 (84610146641921449, 14, 1, 13, 2 ^ 3 * 3 * 1429249),
   pock3 (10149175069282879921381147267876162392883116313876609, 17, 1, 0, 2 ^ 7 * 3 ^ 3 * 7 * 113 * 939322073 * 84610146641921449)]

theorem excludes_904 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%1808≠904 := by
  intro h
  have hd : 2^904+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=904) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h10149175069282879921381147267876162392883116313876609 : 10149175069282879921381147267876162392883116313876609∈P := seed 10149175069282879921381147267876162392883116313876609 prime_10149175069282879921381147267876162392883116313876609 (by decide) (by decide) ((by decide +kernel : 10149175069282879921381147267876162392883116313876609∣2^904+1).trans hd)
  have h65089 : 65089∈P := seed 65089 prime_65089 (by decide) (by decide) ((by decide +kernel : 65089∣2^904+1).trans hd)
  have h5 : 5∈P := step 5 PrimeCert.prime_5 (by decide) (by decide) 65089 h65089 (by decide +kernel)
  exact (by decide : 10149175069282879921381147267876162392883116313876609≠65089) (unique 5 PrimeCert.prime_5 (by decide) (by decide) 10149175069282879921381147267876162392883116313876609 h10149175069282879921381147267876162392883116313876609 65089 h65089 (by decide +kernel) (by decide +kernel))
theorem excludes_907 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%1814≠907 := by
  intro h
  have hd : 2^907+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=907) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h8156908781432775187914049 : 8156908781432775187914049∈P := seed 8156908781432775187914049 prime_8156908781432775187914049 (by decide) (by decide) ((by decide +kernel : 8156908781432775187914049∣2^907+1).trans hd)
  exact square 5 PrimeCert.prime_5 (by decide) (by decide) 8156908781432775187914049 h8156908781432775187914049 (by decide +kernel)
theorem excludes_908 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%1816≠908 := by
  intro h
  have hd : 2^908+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=908) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h83537 : 83537∈P := seed 83537 prime_83537 (by decide) (by decide) ((by decide +kernel : 83537∣2^908+1).trans hd)
  have h17 : 17∈P := seed 17 PrimeCert.prime_17 (by decide) (by decide) ((by decide +kernel : 17∣2^908+1).trans hd)
  exact dis 17 PrimeCert.prime_17 (by decide) (by decide) ((by decide +kernel : 17∣2^908+1).trans hd) 83537 h83537 (by decide +kernel)
theorem excludes_911 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%1822≠911 := by
  intro h
  have hd : 2^911+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=911) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h346637323 : 346637323∈P := seed 346637323 prime_346637323 (by decide) (by decide) ((by decide +kernel : 346637323∣2^911+1).trans hd)
  have h830833 : 830833∈P := seed 830833 prime_830833 (by decide) (by decide) ((by decide +kernel : 830833∣2^911+1).trans hd)
  have h342527 : 342527∈P := step 342527 prime_342527 (by decide) (by decide) 346637323 h346637323 (by decide +kernel)
  have h3271 : 3271∈P := step 3271 prime_3271 (by decide) (by decide) 830833 h830833 (by decide +kernel)
  have h409 : 409∈P := step 409 PrimeCert.prime_409 (by decide) (by decide) 3271 h3271 (by decide +kernel)
  have h223 : 223∈P := step 223 PrimeCert.prime_223 (by decide) (by decide) 342527 h342527 (by decide +kernel)
  have h41 : 41∈P := step 41 PrimeCert.prime_41 (by decide) (by decide) 409 h409 (by decide +kernel)
  have h7 : 7∈P := step 7 PrimeCert.prime_7 (by decide) (by decide) 223 h223 (by decide +kernel)
  exact (by decide : 41≠223) (unique 7 PrimeCert.prime_7 (by decide) (by decide) 41 h41 223 h223 (by decide +kernel) (by decide +kernel))
theorem excludes_914 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%1828≠914 := by
  intro h
  have hd : 2^914+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=914) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h5845296257595668545524969937697507923682374822769 : 5845296257595668545524969937697507923682374822769∈P := seed 5845296257595668545524969937697507923682374822769 prime_5845296257595668545524969937697507923682374822769 (by decide) (by decide) ((by decide +kernel : 5845296257595668545524969937697507923682374822769∣2^914+1).trans hd)
  have h5 : 5∈P := seed 5 PrimeCert.prime_5 (by decide) (by decide) ((by decide +kernel : 5∣2^914+1).trans hd)
  exact dis 5 PrimeCert.prime_5 (by decide) (by decide) ((by decide +kernel : 5∣2^914+1).trans hd) 5845296257595668545524969937697507923682374822769 h5845296257595668545524969937697507923682374822769 (by decide +kernel)
theorem excludes_916 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%1832≠916 := by
  intro h
  have hd : 2^916+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=916) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h9176027840820822557769652003161198049458738352529 : 9176027840820822557769652003161198049458738352529∈P := seed 9176027840820822557769652003161198049458738352529 prime_9176027840820822557769652003161198049458738352529 (by decide) (by decide) ((by decide +kernel : 9176027840820822557769652003161198049458738352529∣2^916+1).trans hd)
  have h24060283912401409 : 24060283912401409∈P := seed 24060283912401409 prime_24060283912401409 (by decide) (by decide) ((by decide +kernel : 24060283912401409∣2^916+1).trans hd)
  have h5 : 5∈P := step 5 PrimeCert.prime_5 (by decide) (by decide) 24060283912401409 h24060283912401409 (by decide +kernel)
  exact (by decide : 9176027840820822557769652003161198049458738352529≠24060283912401409) (unique 5 PrimeCert.prime_5 (by decide) (by decide) 9176027840820822557769652003161198049458738352529 h9176027840820822557769652003161198049458738352529 24060283912401409 h24060283912401409 (by decide +kernel) (by decide +kernel))
theorem excludes_919 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%1838≠919 := by
  intro h
  have hd : 2^919+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=919) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h14968673 : 14968673∈P := seed 14968673 prime_14968673 (by decide) (by decide) ((by decide +kernel : 14968673∣2^919+1).trans hd)
  have h118799 : 118799∈P := step 118799 prime_118799 (by decide) (by decide) 14968673 h14968673 (by decide +kernel)
  exact square 5 PrimeCert.prime_5 (by decide) (by decide) 118799 h118799 (by decide +kernel)
#print axioms excludes_919
end Batch45
end Erdos1052.BinarySieve
