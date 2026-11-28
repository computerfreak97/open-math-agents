import Temp1052BinarySmallPrimes
import OMAReductions.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1
/-! Exact binary congruence exclusions, with cube-root Pocklington certificates. -/
open OMA.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1
namespace Erdos1052.BinarySieve
set_option maxRecDepth 16000
set_option maxHeartbeats 4000000
set_option exponentiation.threshold 5000
namespace Batch14
theorem prime_80513 : Nat.Prime 80513 := prime_cert%
  [small {17},
   pock3 (80513, 3, 1, 0, 2 ^ 7 * 17)]

theorem prime_1077971 : Nat.Prime 1077971 := prime_cert%
  [small {5; 17},
   pock3 (1077971, 6, 1, 0, 2 * 5 * 17 ^ 2)]

theorem prime_144542669 : Nat.Prime 144542669 := prime_cert%
  [small {7; 383},
   pock3 (144542669, 2, 1, 7, 2 ^ 2 * 383)]

theorem prime_5203536083 : Nat.Prime 5203536083 := prime_cert%
  [small {3; 5; 7; 281},
   pock3 (9258961, 14, 1, 7, 2 ^ 4 * 3 * 5),
   pock3 (5203536083, 5, 1, 0, 2 * 281 * 9258961)]

theorem prime_18360250452977 : Nat.Prime 18360250452977 := prime_cert%
  [small {3; 5; 13; 17; 23},
   pock3 (28772771, 2, 1, 3, 2 * 5 * 13 * 23),
   pock3 (3970642399, 3, 1, 0, 2 * 3 * 23 * 28772771),
   pock3 (18360250452977, 5, 1, 0, 2 ^ 4 * 17 ^ 2 * 3970642399)]

theorem prime_19602880710043505617 : Nat.Prime 19602880710043505617 := prime_cert%
  [small {3; 5; 7; 73; 2347},
   pock3 (19602880710043505617, 11, 1, 5, 2 ^ 4 * 3 ^ 3 * 7 * 73 * 2347)]

theorem prime_442079688503172860176607217752424068059658864615965341384647107224486419 : Nat.Prime 442079688503172860176607217752424068059658864615965341384647107224486419 := prime_cert%
  [small {3; 5; 7; 13; 23; 137; 157; 281; 457; 461},
   pock3 (56498317, 5, 1, 0, 2 ^ 2 * 3 * 7 * 461),
   pock3 (8813737453, 6, 1, 0, 2 ^ 2 * 3 * 13 * 56498317),
   pock3 (3511, 3, 1, 0, 2 * 3 ^ 3),
   pock3 (63199, 3, 1, 0, 2 * 3 ^ 2 * 3511),
   pock3 (318919, 6, 1, 7, 2 * 3 * 23),
   pock3 (47837851, 2, 1, 0, 2 * 3 * 5 ^ 2 * 318919),
   pock3 (568465986304507338847700923557190733158632425880034517209, 13, 1, 7, 2 ^ 3 * 3 ^ 2 * 7 * 137 * 457 * 63199 * 47837851),
   pock3 (442079688503172860176607217752424068059658864615965341384647107224486419, 6, 1, 0, 2 * 157 * 281 * 8813737453 * 568465986304507338847700923557190733158632425880034517209)]

theorem prime_561089862628529469701880307617682175171538701774485416358584106265670728689 : Nat.Prime 561089862628529469701880307617682175171538701774485416358584106265670728689 := prime_cert%
  [small {3; 5; 7; 13; 19; 31; 71; 233; 691; 2129},
   pock3 (4259, 2, 1, 0, 2 * 2129),
   pock3 (59627, 2, 1, 0, 2 * 7 * 4259),
   pock3 (1804923914527, 3, 1, 3, 2 * 3 ^ 2 * 691),
   pock3 (24584552300028816451, 3, 1, 7, 2 * 3 ^ 5 * 5 ^ 2 * 19 * 31),
   pock3 (13658812865194719458678173652963888108643103227528571, 3, 1, 0, 2 * 3 ^ 2 * 5 * 7 ^ 3 * 13 * 233 * 24584552300028816451),
   pock3 (218541005843115511338850778447422209738289651640457137, 3, 1, 0, 2 ^ 4 * 13658812865194719458678173652963888108643103227528571),
   pock3 (561089862628529469701880307617682175171538701774485416358584106265670728689, 17, 1, 0, 2 ^ 4 * 3 * 7 * 71 * 59627 * 1804923914527 * 218541005843115511338850778447422209738289651640457137)]

theorem prime_6152896135288560374679945371974689688835168151742564408104565373600581564260451457 : Nat.Prime 6152896135288560374679945371974689688835168151742564408104565373600581564260451457 := prime_cert%
  [small {5; 17; 37; 97; 431},
   pock3 (430139, 2, 1, 0, 2 * 431),
   pock3 (252859540275487731718277, 2, 1, 5, 2 ^ 2 * 97 * 430139),
   pock3 (6152896135288560374679945371974689688835168151742564408104565373600581564260451457, 3, 1, 5, 2 ^ 7 * 17 * 37 * 252859540275487731718277)]

theorem excludes_281 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%562≠281 := by
  intro h
  have hd : 2^281+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=281) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h442079688503172860176607217752424068059658864615965341384647107224486419 : 442079688503172860176607217752424068059658864615965341384647107224486419∈P := seed 442079688503172860176607217752424068059658864615965341384647107224486419 prime_442079688503172860176607217752424068059658864615965341384647107224486419 (by decide) (by decide) ((by decide +kernel : 442079688503172860176607217752424068059658864615965341384647107224486419∣2^281+1).trans hd)
  have h5203536083 : 5203536083∈P := seed 5203536083 prime_5203536083 (by decide) (by decide) ((by decide +kernel : 5203536083∣2^281+1).trans hd)
  have h144542669 : 144542669∈P := step 144542669 prime_144542669 (by decide) (by decide) 5203536083 h5203536083 (by decide +kernel)
  have h5 : 5∈P := step 5 PrimeCert.prime_5 (by decide) (by decide) 442079688503172860176607217752424068059658864615965341384647107224486419 h442079688503172860176607217752424068059658864615965341384647107224486419 (by decide +kernel)
  exact (by decide : 144542669≠442079688503172860176607217752424068059658864615965341384647107224486419) (unique 5 PrimeCert.prime_5 (by decide) (by decide) 144542669 h144542669 442079688503172860176607217752424068059658864615965341384647107224486419 h442079688503172860176607217752424068059658864615965341384647107224486419 (by decide +kernel) (by decide +kernel))
theorem excludes_283 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%566≠283 := by
  intro h
  have hd : 2^283+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=283) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h1699 : 1699∈P := seed 1699 PrimeCert.prime_1699 (by decide) (by decide) ((by decide +kernel : 1699∣2^283+1).trans hd)
  exact square 5 PrimeCert.prime_5 (by decide) (by decide) 1699 h1699 (by decide +kernel)
theorem excludes_284 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%568≠284 := by
  intro h
  have hd : 2^284+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=284) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h561089862628529469701880307617682175171538701774485416358584106265670728689 : 561089862628529469701880307617682175171538701774485416358584106265670728689∈P := seed 561089862628529469701880307617682175171538701774485416358584106265670728689 prime_561089862628529469701880307617682175171538701774485416358584106265670728689 (by decide) (by decide) ((by decide +kernel : 561089862628529469701880307617682175171538701774485416358584106265670728689∣2^284+1).trans hd)
  have h2273 : 2273∈P := seed 2273 PrimeCert.prime_2273 (by decide) (by decide) ((by decide +kernel : 2273∣2^284+1).trans hd)
  have h379 : 379∈P := step 379 PrimeCert.prime_379 (by decide) (by decide) 2273 h2273 (by decide +kernel)
  have h5 : 5∈P := step 5 PrimeCert.prime_5 (by decide) (by decide) 561089862628529469701880307617682175171538701774485416358584106265670728689 h561089862628529469701880307617682175171538701774485416358584106265670728689 (by decide +kernel)
  exact (by decide : 379≠561089862628529469701880307617682175171538701774485416358584106265670728689) (unique 5 PrimeCert.prime_5 (by decide) (by decide) 379 h379 561089862628529469701880307617682175171538701774485416358584106265670728689 h561089862628529469701880307617682175171538701774485416358584106265670728689 (by decide +kernel) (by decide +kernel))
theorem excludes_289 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%578≠289 := by
  intro h
  have hd : 2^289+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=289) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h18360250452977 : 18360250452977∈P := seed 18360250452977 prime_18360250452977 (by decide) (by decide) ((by decide +kernel : 18360250452977∣2^289+1).trans hd)
  have h1077971 : 1077971∈P := seed 1077971 prime_1077971 (by decide) (by decide) ((by decide +kernel : 1077971∣2^289+1).trans hd)
  have h7 : 7∈P := step 7 PrimeCert.prime_7 (by decide) (by decide) 1077971 h1077971 (by decide +kernel)
  exact (by decide : 18360250452977≠1077971) (unique 7 PrimeCert.prime_7 (by decide) (by decide) 18360250452977 h18360250452977 1077971 h1077971 (by decide +kernel) (by decide +kernel))
/-- This period and the 17 and 19602880710043505617 witnesses are also in physbuzz’s checked proof at fd29bbfa28. -/
theorem excludes_292 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%584≠292 := by
  intro h
  have hd : 2^292+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=292) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h19602880710043505617 : 19602880710043505617∈P := seed 19602880710043505617 prime_19602880710043505617 (by decide) (by decide) ((by decide +kernel : 19602880710043505617∣2^292+1).trans hd)
  have h17 : 17∈P := seed 17 PrimeCert.prime_17 (by decide) (by decide) ((by decide +kernel : 17∣2^292+1).trans hd)
  exact dis 17 PrimeCert.prime_17 (by decide) (by decide) ((by decide +kernel : 17∣2^292+1).trans hd) 19602880710043505617 h19602880710043505617 (by decide +kernel)
theorem excludes_293 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%586≠293 := by
  intro h
  have hd : 2^293+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=293) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h587 : 587∈P := seed 587 PrimeCert.prime_587 (by decide) (by decide) ((by decide +kernel : 587∣2^293+1).trans hd)
  exact square 7 PrimeCert.prime_7 (by decide) (by decide) 587 h587 (by decide +kernel)
theorem excludes_296 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%592≠296 := by
  intro h
  have hd : 2^296+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=296) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h6152896135288560374679945371974689688835168151742564408104565373600581564260451457 : 6152896135288560374679945371974689688835168151742564408104565373600581564260451457∈P := seed 6152896135288560374679945371974689688835168151742564408104565373600581564260451457 prime_6152896135288560374679945371974689688835168151742564408104565373600581564260451457 (by decide) (by decide) ((by decide +kernel : 6152896135288560374679945371974689688835168151742564408104565373600581564260451457∣2^296+1).trans hd)
  have h80513 : 80513∈P := seed 80513 prime_80513 (by decide) (by decide) ((by decide +kernel : 80513∣2^296+1).trans hd)
  have h7 : 7∈P := step 7 PrimeCert.prime_7 (by decide) (by decide) 80513 h80513 (by decide +kernel)
  exact (by decide : 6152896135288560374679945371974689688835168151742564408104565373600581564260451457≠80513) (unique 7 PrimeCert.prime_7 (by decide) (by decide) 6152896135288560374679945371974689688835168151742564408104565373600581564260451457 h6152896135288560374679945371974689688835168151742564408104565373600581564260451457 80513 h80513 (by decide +kernel) (by decide +kernel))
theorem excludes_298 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%596≠298 := by
  intro h
  have hd : 2^298+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=298) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h1789 : 1789∈P := seed 1789 PrimeCert.prime_1789 (by decide) (by decide) ((by decide +kernel : 1789∣2^298+1).trans hd)
  have h5 : 5∈P := seed 5 PrimeCert.prime_5 (by decide) (by decide) ((by decide +kernel : 5∣2^298+1).trans hd)
  exact dis 5 PrimeCert.prime_5 (by decide) (by decide) ((by decide +kernel : 5∣2^298+1).trans hd) 1789 h1789 (by decide +kernel)
theorem excludes_299 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%598≠299 := by
  intro h
  have hd : 2^299+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=299) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h2731 : 2731∈P := seed 2731 PrimeCert.prime_2731 (by decide) (by decide) ((by decide +kernel : 2731∣2^299+1).trans hd)
  have h2393 : 2393∈P := seed 2393 PrimeCert.prime_2393 (by decide) (by decide) ((by decide +kernel : 2393∣2^299+1).trans hd)
  have h683 : 683∈P := step 683 PrimeCert.prime_683 (by decide) (by decide) 2731 h2731 (by decide +kernel)
  have h19 : 19∈P := step 19 PrimeCert.prime_19 (by decide) (by decide) 2393 h2393 (by decide +kernel)
  exact (by decide : 683≠2393) (unique 19 PrimeCert.prime_19 (by decide) (by decide) 683 h683 2393 h2393 (by decide +kernel) (by decide +kernel))
#print axioms excludes_299
end Batch14
end Erdos1052.BinarySieve
