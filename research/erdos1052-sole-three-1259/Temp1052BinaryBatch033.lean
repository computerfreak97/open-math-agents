import Temp1052BinarySmallPrimes
import OMAReductions.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1
/-! Exact binary congruence exclusions, with cube-root Pocklington certificates. -/
open OMA.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1
namespace Erdos1052.BinarySieve
set_option maxRecDepth 16000
set_option maxHeartbeats 4000000
set_option exponentiation.threshold 5000
namespace Batch33
theorem prime_32353 : Nat.Prime 32353 := prime_cert%
  [small {3},
   pock3 (32353, 15, 1, 3, 2 ^ 5 * 3)]

theorem prime_206233 : Nat.Prime 206233 := prime_cert%
  [small {3; 13},
   pock3 (206233, 7, 1, 3, 2 ^ 3 * 3 * 13)]

theorem prime_683437 : Nat.Prime 683437 := prime_cert%
  [small {3; 13},
   pock3 (683437, 5, 1, 0, 2 ^ 2 * 3 * 13 ^ 2)]

theorem prime_2920579 : Nat.Prime 2920579 := prime_cert%
  [small {3; 677},
   pock3 (2920579, 3, 1, 0, 2 * 3 * 677)]

theorem prime_4611137 : Nat.Prime 4611137 := prime_cert%
  [small {109},
   pock3 (4611137, 3, 1, 0, 2 ^ 6 * 109)]

theorem prime_6190489 : Nat.Prime 6190489 := prime_cert%
  [small {3; 127},
   pock3 (6190489, 11, 1, 0, 2 ^ 3 * 3 ^ 2 * 127)]

theorem prime_12062621 : Nat.Prime 12062621 := prime_cert%
  [small {5; 11},
   pock3 (603131, 2, 1, 5, 2 * 5 * 11),
   pock3 (12062621, 2, 1, 0, 2 ^ 2 * 5 * 603131)]

theorem prime_241425889 : Nat.Prime 241425889 := prime_cert%
  [small {3; 11},
   pock3 (241425889, 7, 1, 11, 2 ^ 5 * 3 * 11)]

theorem prime_432655397 : Nat.Prime 432655397 := prime_cert%
  [small {7; 331},
   pock3 (432655397, 2, 1, 7, 2 ^ 2 * 331)]

theorem prime_482851777 : Nat.Prime 482851777 := prime_cert%
  [small {3; 5; 11},
   pock3 (482851777, 13, 1, 5, 2 ^ 6 * 3 * 11)]

theorem prime_670297921 : Nat.Prime 670297921 := prime_cert%
  [small {3; 5; 13},
   pock3 (670297921, 7, 1, 13, 2 ^ 6 * 3 * 5)]

theorem prime_4061132942857 : Nat.Prime 4061132942857 := prime_cert%
  [small {3; 5; 11; 157},
   pock3 (4061132942857, 5, 1, 5, 2 ^ 3 * 3 * 11 * 157)]

theorem prime_3508428556083287152033 : Nat.Prime 3508428556083287152033 := prime_cert%
  [small {3; 71; 83; 151},
   pock3 (3508428556083287152033, 5, 1, 3, 2 ^ 5 * 3 * 71 * 83 * 151)]

theorem excludes_661 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%1322≠661 := by
  intro h
  have hd : 2^661+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=661) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h4611137 : 4611137∈P := seed 4611137 prime_4611137 (by decide) (by decide) ((by decide +kernel : 4611137∣2^661+1).trans hd)
  have h206233 : 206233∈P := seed 206233 prime_206233 (by decide) (by decide) ((by decide +kernel : 206233∣2^661+1).trans hd)
  have h7 : 7∈P := step 7 PrimeCert.prime_7 (by decide) (by decide) 206233 h206233 (by decide +kernel)
  exact (by decide : 4611137≠206233) (unique 7 PrimeCert.prime_7 (by decide) (by decide) 4611137 h4611137 206233 h206233 (by decide +kernel) (by decide +kernel))
theorem excludes_662 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%1324≠662 := by
  intro h
  have hd : 2^662+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=662) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h432655397 : 432655397∈P := seed 432655397 prime_432655397 (by decide) (by decide) ((by decide +kernel : 432655397∣2^662+1).trans hd)
  exact square 7 PrimeCert.prime_7 (by decide) (by decide) 432655397 h432655397 (by decide +kernel)
theorem excludes_664 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%1328≠664 := by
  intro h
  have hd : 2^664+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=664) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h3508428556083287152033 : 3508428556083287152033∈P := seed 3508428556083287152033 prime_3508428556083287152033 (by decide) (by decide) ((by decide +kernel : 3508428556083287152033∣2^664+1).trans hd)
  have h12062621 : 12062621∈P := step 12062621 prime_12062621 (by decide) (by decide) 3508428556083287152033 h3508428556083287152033 (by decide +kernel)
  have h257 : 257∈P := seed 257 PrimeCert.prime_257 (by decide) (by decide) ((by decide +kernel : 257∣2^664+1).trans hd)
  have h43 : 43∈P := step 43 PrimeCert.prime_43 (by decide) (by decide) 257 h257 (by decide +kernel)
  have h11 : 11∈P := step 11 PrimeCert.prime_11 (by decide) (by decide) 43 h43 (by decide +kernel)
  exact (by decide : 12062621≠43) (unique 11 PrimeCert.prime_11 (by decide) (by decide) 12062621 h12062621 43 h43 (by decide +kernel) (by decide +kernel))
theorem excludes_668 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%1336≠668 := by
  intro h
  have hd : 2^668+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=668) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h670297921 : 670297921∈P := seed 670297921 prime_670297921 (by decide) (by decide) ((by decide +kernel : 670297921∣2^668+1).trans hd)
  have h482851777 : 482851777∈P := seed 482851777 prime_482851777 (by decide) (by decide) ((by decide +kernel : 482851777∣2^668+1).trans hd)
  have h241425889 : 241425889∈P := step 241425889 prime_241425889 (by decide) (by decide) 482851777 h482851777 (by decide +kernel)
  have h19 : 19∈P := step 19 PrimeCert.prime_19 (by decide) (by decide) 670297921 h670297921 (by decide +kernel)
  have h5 : 5∈P := step 5 PrimeCert.prime_5 (by decide) (by decide) 241425889 h241425889 (by decide +kernel)
  exact (by decide : 19≠241425889) (unique 5 PrimeCert.prime_5 (by decide) (by decide) 19 h19 241425889 h241425889 (by decide +kernel) (by decide +kernel))
theorem excludes_673 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%1346≠673 := by
  intro h
  have hd : 2^673+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=673) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h4061132942857 : 4061132942857∈P := seed 4061132942857 prime_4061132942857 (by decide) (by decide) ((by decide +kernel : 4061132942857∣2^673+1).trans hd)
  exact square 101 PrimeCert.prime_101 (by decide) (by decide) 4061132942857 h4061132942857 (by decide +kernel)
theorem excludes_674 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%1348≠674 := by
  intro h
  have hd : 2^674+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=674) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h683437 : 683437∈P := seed 683437 prime_683437 (by decide) (by decide) ((by decide +kernel : 683437∣2^674+1).trans hd)
  have h32353 : 32353∈P := seed 32353 prime_32353 (by decide) (by decide) ((by decide +kernel : 32353∣2^674+1).trans hd)
  have h7 : 7∈P := step 7 PrimeCert.prime_7 (by decide) (by decide) 32353 h32353 (by decide +kernel)
  exact (by decide : 683437≠32353) (unique 7 PrimeCert.prime_7 (by decide) (by decide) 683437 h683437 32353 h32353 (by decide +kernel) (by decide +kernel))
theorem excludes_677 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%1354≠677 := by
  intro h
  have hd : 2^677+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=677) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h6190489 : 6190489∈P := seed 6190489 prime_6190489 (by decide) (by decide) ((by decide +kernel : 6190489∣2^677+1).trans hd)
  have h2920579 : 2920579∈P := seed 2920579 prime_2920579 (by decide) (by decide) ((by decide +kernel : 2920579∣2^677+1).trans hd)
  have h5 : 5∈P := step 5 PrimeCert.prime_5 (by decide) (by decide) 2920579 h2920579 (by decide +kernel)
  exact (by decide : 6190489≠2920579) (unique 5 PrimeCert.prime_5 (by decide) (by decide) 6190489 h6190489 2920579 h2920579 (by decide +kernel) (by decide +kernel))
#print axioms excludes_677
end Batch33
end Erdos1052.BinarySieve
