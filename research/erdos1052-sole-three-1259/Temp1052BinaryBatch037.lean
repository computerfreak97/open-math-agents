import Temp1052BinarySmallPrimes
import OMAReductions.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1
/-! Exact binary congruence exclusions, with cube-root Pocklington certificates. -/
open OMA.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1
namespace Erdos1052.BinarySieve
set_option maxRecDepth 16000
set_option maxHeartbeats 4000000
set_option exponentiation.threshold 5000
namespace Batch37
theorem prime_4549 : Nat.Prime 4549 := prime_cert%
  [small {3; 379},
   pock3 (4549, 6, 1, 0, 2 ^ 2 * 3 * 379)]

theorem prime_10369 : Nat.Prime 10369 := prime_cert%
  [small {3},
   pock3 (10369, 13, 1, 0, 2 ^ 7 * 3 ^ 4)]

theorem prime_4087873 : Nat.Prime 4087873 := prime_cert%
  [small {3; 5},
   pock3 (4087873, 7, 1, 5, 2 ^ 6 * 3 ^ 2)]

theorem prime_4343579 : Nat.Prime 4343579 := prime_cert%
  [small {37; 79},
   pock3 (4343579, 6, 1, 0, 2 * 37 * 79)]

theorem prime_417817067 : Nat.Prime 417817067 := prime_cert%
  [small {3; 757},
   pock3 (417817067, 2, 1, 3, 2 * 757)]

theorem prime_10856405213 : Nat.Prime 10856405213 := prime_cert%
  [small {3; 19; 59},
   pock3 (10856405213, 3, 1, 3, 2 ^ 2 * 19 * 59)]

theorem prime_122269977610153309000355351658957538156537442215013457649 : Nat.Prime 122269977610153309000355351658957538156537442215013457649 := prime_cert%
  [small {3; 5; 11; 17; 19; 29; 269; 751},
   pock3 (287843909, 2, 1, 3, 2 ^ 2 * 11 * 29),
   pock3 (33456607, 3, 1, 0, 2 * 3 * 19 * 269),
   pock3 (1003698211, 3, 1, 0, 2 * 3 * 5 * 33456607),
   pock3 (6022189267, 5, 1, 0, 2 * 3 * 1003698211),
   pock3 (122269977610153309000355351658957538156537442215013457649, 29, 1, 17, 2 ^ 4 * 3 ^ 2 * 751 * 287843909 * 6022189267)]

theorem excludes_743 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%1486≠743 := by
  intro h
  have hd : 2^743+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=743) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h4343579 : 4343579∈P := seed 4343579 prime_4343579 (by decide) (by decide) ((by decide +kernel : 4343579∣2^743+1).trans hd)
  have h59 : 59∈P := step 59 PrimeCert.prime_59 (by decide) (by decide) 4343579 h4343579 (by decide +kernel)
  have h5 : 5∈P := step 5 PrimeCert.prime_5 (by decide) (by decide) 4343579 h4343579 (by decide +kernel)
  exact (by decide : 59≠4343579) (unique 5 PrimeCert.prime_5 (by decide) (by decide) 59 h59 4343579 h4343579 (by decide +kernel) (by decide +kernel))
theorem excludes_746 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%1492≠746 := by
  intro h
  have hd : 2^746+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=746) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h10856405213 : 10856405213∈P := seed 10856405213 prime_10856405213 (by decide) (by decide) ((by decide +kernel : 10856405213∣2^746+1).trans hd)
  have h10369 : 10369∈P := step 10369 prime_10369 (by decide) (by decide) 10856405213 h10856405213 (by decide +kernel)
  have h5 : 5∈P := seed 5 PrimeCert.prime_5 (by decide) (by decide) ((by decide +kernel : 5∣2^746+1).trans hd)
  exact dis 5 PrimeCert.prime_5 (by decide) (by decide) ((by decide +kernel : 5∣2^746+1).trans hd) 10369 h10369 (by decide +kernel)
theorem excludes_751 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%1502≠751 := by
  intro h
  have hd : 2^751+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=751) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h122269977610153309000355351658957538156537442215013457649 : 122269977610153309000355351658957538156537442215013457649∈P := seed 122269977610153309000355351658957538156537442215013457649 prime_122269977610153309000355351658957538156537442215013457649 (by decide) (by decide) ((by decide +kernel : 122269977610153309000355351658957538156537442215013457649∣2^751+1).trans hd)
  exact square 5 PrimeCert.prime_5 (by decide) (by decide) 122269977610153309000355351658957538156537442215013457649 h122269977610153309000355351658957538156537442215013457649 (by decide +kernel)
theorem excludes_752 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%1504≠752 := by
  intro h
  have hd : 2^752+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=752) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h4087873 : 4087873∈P := seed 4087873 prime_4087873 (by decide) (by decide) ((by decide +kernel : 4087873∣2^752+1).trans hd)
  exact square 7 PrimeCert.prime_7 (by decide) (by decide) 4087873 h4087873 (by decide +kernel)
theorem excludes_757 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%1514≠757 := by
  intro h
  have hd : 2^757+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=757) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h417817067 : 417817067∈P := seed 417817067 prime_417817067 (by decide) (by decide) ((by decide +kernel : 417817067∣2^757+1).trans hd)
  exact square 19 PrimeCert.prime_19 (by decide) (by decide) 417817067 h417817067 (by decide +kernel)
theorem excludes_758 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%1516≠758 := by
  intro h
  have hd : 2^758+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=758) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h4549 : 4549∈P := seed 4549 prime_4549 (by decide) (by decide) ((by decide +kernel : 4549∣2^758+1).trans hd)
  exact square 5 PrimeCert.prime_5 (by decide) (by decide) 4549 h4549 (by decide +kernel)
#print axioms excludes_758
end Batch37
end Erdos1052.BinarySieve
