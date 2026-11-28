import Temp1052BinarySmallPrimes
import OMAReductions.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1
/-! Exact binary congruence exclusions, with cube-root Pocklington certificates. -/
open OMA.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1
namespace Erdos1052.BinarySieve
set_option maxRecDepth 16000
set_option maxHeartbeats 4000000
set_option exponentiation.threshold 5000
namespace Batch47
theorem prime_1738969 : Nat.Prime 1738969 := prime_cert%
  [small {3; 7; 11},
   pock3 (1738969, 13, 1, 11, 2 ^ 3 * 3 * 7)]

theorem prime_344713309 : Nat.Prime 344713309 := prime_cert%
  [small {3; 7; 479},
   pock3 (344713309, 6, 1, 7, 2 ^ 2 * 3 * 479)]

theorem prime_425796183929 : Nat.Prime 425796183929 := prime_cert%
  [small {3; 29; 953},
   pock3 (425796183929, 3, 1, 3, 2 ^ 3 * 29 * 953)]

theorem prime_5062155107501579 : Nat.Prime 5062155107501579 := prime_cert%
  [small {3; 17; 31; 941},
   pock3 (5062155107501579, 6, 1, 3, 2 * 17 * 31 * 941)]

theorem prime_881206290008086216099 : Nat.Prime 881206290008086216099 := prime_cert%
  [small {3; 13; 17; 31; 149; 947},
   pock3 (881206290008086216099, 7, 1, 13, 2 * 3 * 17 * 31 * 149 * 947)]

theorem prime_33803203708913089579238660220728641 : Nat.Prime 33803203708913089579238660220728641 := prime_cert%
  [small {3; 5; 7; 11; 47; 59; 149},
   pock3 (1475826227, 2, 1, 0, 2 * 7 * 47 * 149),
   pock3 (33803203708913089579238660220728641, 41, 1, 3, 2 ^ 6 * 3 ^ 2 * 5 * 11 * 59 * 1475826227)]

theorem prime_3989709809886398362825551611989046782810398300525793 : Nat.Prime 3989709809886398362825551611989046782810398300525793 := prime_cert%
  [small {3; 5; 11; 17; 43; 97; 239; 653; 1237},
   pock3 (5347, 3, 1, 0, 2 * 3 ^ 5),
   pock3 (22958737, 5, 1, 0, 2 ^ 4 * 3 * 97),
   pock3 (44488177367359193211832889715596900056499, 2, 1, 5, 2 * 11 * 653 * 1237 * 22958737),
   pock3 (3989709809886398362825551611989046782810398300525793, 7, 1, 0, 2 ^ 5 * 3 * 17 * 43 * 239 * 5347 * 44488177367359193211832889715596900056499)]

theorem excludes_941 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%1882≠941 := by
  intro h
  have hd : 2^941+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=941) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h5062155107501579 : 5062155107501579∈P := seed 5062155107501579 prime_5062155107501579 (by decide) (by decide) ((by decide +kernel : 5062155107501579∣2^941+1).trans hd)
  have h1738969 : 1738969∈P := seed 1738969 prime_1738969 (by decide) (by decide) ((by decide +kernel : 1738969∣2^941+1).trans hd)
  have h5 : 5∈P := step 5 PrimeCert.prime_5 (by decide) (by decide) 1738969 h1738969 (by decide +kernel)
  exact (by decide : 5062155107501579≠1738969) (unique 5 PrimeCert.prime_5 (by decide) (by decide) 5062155107501579 h5062155107501579 1738969 h1738969 (by decide +kernel) (by decide +kernel))
theorem excludes_944 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%1888≠944 := by
  intro h
  have hd : 2^944+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=944) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h33803203708913089579238660220728641 : 33803203708913089579238660220728641∈P := seed 33803203708913089579238660220728641 prime_33803203708913089579238660220728641 (by decide) (by decide) ((by decide +kernel : 33803203708913089579238660220728641∣2^944+1).trans hd)
  exact square 13 PrimeCert.prime_13 (by decide) (by decide) 33803203708913089579238660220728641 h33803203708913089579238660220728641 (by decide +kernel)
theorem excludes_947 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%1894≠947 := by
  intro h
  have hd : 2^947+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=947) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h881206290008086216099 : 881206290008086216099∈P := seed 881206290008086216099 prime_881206290008086216099 (by decide) (by decide) ((by decide +kernel : 881206290008086216099∣2^947+1).trans hd)
  exact square 5 PrimeCert.prime_5 (by decide) (by decide) 881206290008086216099 h881206290008086216099 (by decide +kernel)
theorem excludes_953 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%1906≠953 := by
  intro h
  have hd : 2^953+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=953) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h425796183929 : 425796183929∈P := seed 425796183929 prime_425796183929 (by decide) (by decide) ((by decide +kernel : 425796183929∣2^953+1).trans hd)
  have h19 : 19∈P := step 19 PrimeCert.prime_19 (by decide) (by decide) 425796183929 h425796183929 (by decide +kernel)
  have h5 : 5∈P := step 5 PrimeCert.prime_5 (by decide) (by decide) 425796183929 h425796183929 (by decide +kernel)
  exact (by decide : 19≠425796183929) (unique 5 PrimeCert.prime_5 (by decide) (by decide) 19 h19 425796183929 h425796183929 (by decide +kernel) (by decide +kernel))
theorem excludes_956 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%1912≠956 := by
  intro h
  have hd : 2^956+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=956) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h3989709809886398362825551611989046782810398300525793 : 3989709809886398362825551611989046782810398300525793∈P := seed 3989709809886398362825551611989046782810398300525793 prime_3989709809886398362825551611989046782810398300525793 (by decide) (by decide) ((by decide +kernel : 3989709809886398362825551611989046782810398300525793∣2^956+1).trans hd)
  exact square 13 PrimeCert.prime_13 (by decide) (by decide) 3989709809886398362825551611989046782810398300525793 h3989709809886398362825551611989046782810398300525793 (by decide +kernel)
theorem excludes_958 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%1916≠958 := by
  intro h
  have hd : 2^958+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=958) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h344713309 : 344713309∈P := seed 344713309 prime_344713309 (by decide) (by decide) ((by decide +kernel : 344713309∣2^958+1).trans hd)
  have h5 : 5∈P := seed 5 PrimeCert.prime_5 (by decide) (by decide) ((by decide +kernel : 5∣2^958+1).trans hd)
  exact dis 5 PrimeCert.prime_5 (by decide) (by decide) ((by decide +kernel : 5∣2^958+1).trans hd) 344713309 h344713309 (by decide +kernel)
#print axioms excludes_958
end Batch47
end Erdos1052.BinarySieve
