import Temp1052BinarySmallPrimes
import OMAReductions.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1
/-! Exact binary congruence exclusions, with cube-root Pocklington certificates. -/
open OMA.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1
namespace Erdos1052.BinarySieve
set_option maxRecDepth 16000
set_option maxHeartbeats 4000000
set_option exponentiation.threshold 5000
namespace Batch10
theorem prime_5669 : Nat.Prime 5669 := prime_cert%
  [small {3; 13},
   pock3 (5669, 3, 1, 3, 2 ^ 2 * 13)]

theorem prime_41201 : Nat.Prime 41201 := prime_cert%
  [small {5},
   pock3 (41201, 3, 1, 0, 2 ^ 4 * 5 ^ 2)]

theorem prime_843589 : Nat.Prime 843589 := prime_cert%
  [small {3; 5},
   pock3 (843589, 6, 1, 5, 2 ^ 2 * 3 ^ 3)]

theorem prime_17325013 : Nat.Prime 17325013 := prime_cert%
  [small {3; 7; 103},
   pock3 (17325013, 7, 1, 7, 2 ^ 2 * 3 * 103)]

theorem prime_18558466369 : Nat.Prime 18558466369 := prime_cert%
  [small {3; 13; 709},
   pock3 (18558466369, 37, 1, 0, 2 ^ 6 * 3 * 13 * 709)]

theorem prime_20946001591429012199281424246257 : Nat.Prime 20946001591429012199281424246257 := prime_cert%
  [small {3; 5; 7; 53; 101; 1181},
   pock3 (7494271, 3, 1, 5, 2 * 3 * 5 * 7),
   pock3 (20946001591429012199281424246257, 5, 1, 5, 2 ^ 4 * 3 * 53 * 101 * 1181 * 7494271)]

theorem prime_22481127512575175864234185190299 : Nat.Prime 22481127512575175864234185190299 := prime_cert%
  [small {3; 5; 37; 43; 127; 211; 569},
   pock3 (16306547, 2, 1, 0, 2 * 43 * 127),
   pock3 (22481127512575175864234185190299, 3, 1, 5, 2 * 3 ^ 2 * 37 * 211 * 569 * 16306547)]

theorem excludes_202 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%404≠202 := by
  intro h
  have hd : 2^202+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=202) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h809 : 809∈P := seed 809 PrimeCert.prime_809 (by decide) (by decide) ((by decide +kernel : 809∣2^202+1).trans hd)
  have h5 : 5∈P := seed 5 PrimeCert.prime_5 (by decide) (by decide) ((by decide +kernel : 5∣2^202+1).trans hd)
  exact dis 5 PrimeCert.prime_5 (by decide) (by decide) ((by decide +kernel : 5∣2^202+1).trans hd) 809 h809 (by decide +kernel)
theorem excludes_206 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%412≠206 := by
  intro h
  have hd : 2^206+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=206) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h17325013 : 17325013∈P := seed 17325013 prime_17325013 (by decide) (by decide) ((by decide +kernel : 17325013∣2^206+1).trans hd)
  have h41201 : 41201∈P := seed 41201 prime_41201 (by decide) (by decide) ((by decide +kernel : 41201∣2^206+1).trans hd)
  have h7 : 7∈P := step 7 PrimeCert.prime_7 (by decide) (by decide) 41201 h41201 (by decide +kernel)
  exact (by decide : 17325013≠41201) (unique 7 PrimeCert.prime_7 (by decide) (by decide) 17325013 h17325013 41201 h41201 (by decide +kernel) (by decide +kernel))
theorem excludes_208 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%416≠208 := by
  intro h
  have hd : 2^208+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=208) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h18558466369 : 18558466369∈P := seed 18558466369 prime_18558466369 (by decide) (by decide) ((by decide +kernel : 18558466369∣2^208+1).trans hd)
  have h1009 : 1009∈P := step 1009 PrimeCert.prime_1009 (by decide) (by decide) 18558466369 h18558466369 (by decide +kernel)
  have h5 : 5∈P := step 5 PrimeCert.prime_5 (by decide) (by decide) 18558466369 h18558466369 (by decide +kernel)
  exact (by decide : 1009≠18558466369) (unique 5 PrimeCert.prime_5 (by decide) (by decide) 1009 h1009 18558466369 h18558466369 (by decide +kernel) (by decide +kernel))
theorem excludes_209 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%418≠209 := by
  intro h
  have hd : 2^209+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=209) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h683 : 683∈P := seed 683 PrimeCert.prime_683 (by decide) (by decide) ((by decide +kernel : 683∣2^209+1).trans hd)
  have h419 : 419∈P := seed 419 PrimeCert.prime_419 (by decide) (by decide) ((by decide +kernel : 419∣2^209+1).trans hd)
  have h19 : 19∈P := step 19 PrimeCert.prime_19 (by decide) (by decide) 683 h683 (by decide +kernel)
  have h5 : 5∈P := step 5 PrimeCert.prime_5 (by decide) (by decide) 419 h419 (by decide +kernel)
  exact (by decide : 19≠419) (unique 5 PrimeCert.prime_5 (by decide) (by decide) 19 h19 419 h419 (by decide +kernel) (by decide +kernel))
theorem excludes_211 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%422≠211 := by
  intro h
  have hd : 2^211+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=211) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h22481127512575175864234185190299 : 22481127512575175864234185190299∈P := seed 22481127512575175864234185190299 prime_22481127512575175864234185190299 (by decide) (by decide) ((by decide +kernel : 22481127512575175864234185190299∣2^211+1).trans hd)
  exact square 5 PrimeCert.prime_5 (by decide) (by decide) 22481127512575175864234185190299 h22481127512575175864234185190299 (by decide +kernel)
theorem excludes_212 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%424≠212 := by
  intro h
  have hd : 2^212+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=212) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h20946001591429012199281424246257 : 20946001591429012199281424246257∈P := seed 20946001591429012199281424246257 prime_20946001591429012199281424246257 (by decide) (by decide) ((by decide +kernel : 20946001591429012199281424246257∣2^212+1).trans hd)
  have h17 : 17∈P := seed 17 PrimeCert.prime_17 (by decide) (by decide) ((by decide +kernel : 17∣2^212+1).trans hd)
  exact dis 17 PrimeCert.prime_17 (by decide) (by decide) ((by decide +kernel : 17∣2^212+1).trans hd) 20946001591429012199281424246257 h20946001591429012199281424246257 (by decide +kernel)
theorem excludes_214 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%428≠214 := by
  intro h
  have hd : 2^214+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=214) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h843589 : 843589∈P := seed 843589 prime_843589 (by decide) (by decide) ((by decide +kernel : 843589∣2^214+1).trans hd)
  have h5 : 5∈P := seed 5 PrimeCert.prime_5 (by decide) (by decide) ((by decide +kernel : 5∣2^214+1).trans hd)
  exact dis 5 PrimeCert.prime_5 (by decide) (by decide) ((by decide +kernel : 5∣2^214+1).trans hd) 843589 h843589 (by decide +kernel)
theorem excludes_218 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%436≠218 := by
  intro h
  have hd : 2^218+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=218) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h5669 : 5669∈P := seed 5669 prime_5669 (by decide) (by decide) ((by decide +kernel : 5669∣2^218+1).trans hd)
  have h5 : 5∈P := seed 5 PrimeCert.prime_5 (by decide) (by decide) ((by decide +kernel : 5∣2^218+1).trans hd)
  exact dis 5 PrimeCert.prime_5 (by decide) (by decide) ((by decide +kernel : 5∣2^218+1).trans hd) 5669 h5669 (by decide +kernel)
#print axioms excludes_218
end Batch10
end Erdos1052.BinarySieve
