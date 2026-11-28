import Temp1052BinarySmallPrimes
import OMAReductions.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1
/-! Exact binary congruence exclusions, with cube-root Pocklington certificates. -/
open OMA.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1
namespace Erdos1052.BinarySieve
set_option maxRecDepth 16000
set_option maxHeartbeats 4000000
set_option exponentiation.threshold 5000
namespace Batch60
theorem prime_5113 : Nat.Prime 5113 := prime_cert%
  [small {3},
   pock3 (5113, 19, 1, 0, 2 ^ 3 * 3 ^ 2)]

theorem prime_24109 : Nat.Prime 24109 := prime_cert%
  [small {3; 7},
   pock3 (24109, 2, 1, 0, 2 ^ 2 * 3 * 7 ^ 2)]

theorem prime_52709 : Nat.Prime 52709 := prime_cert%
  [small {3},
   pock3 (13177, 5, 1, 0, 2 ^ 3 * 3 ^ 3),
   pock3 (52709, 2, 1, 0, 2 ^ 2 * 13177)]

theorem prime_685141 : Nat.Prime 685141 := prime_cert%
  [small {3; 5; 19},
   pock3 (685141, 6, 1, 0, 2 ^ 2 * 3 * 5 * 19)]

theorem prime_7889023609 : Nat.Prime 7889023609 := prime_cert%
  [small {3; 7; 607},
   pock3 (7889023609, 7, 1, 7, 2 ^ 3 * 3 * 607)]

theorem prime_12227544337 : Nat.Prime 12227544337 := prime_cert%
  [small {3; 7; 17; 157},
   pock3 (12227544337, 5, 1, 17, 2 ^ 4 * 3 * 7 * 157)]

theorem prime_3777892251034479160417 : Nat.Prime 3777892251034479160417 := prime_cert%
  [small {3; 41; 193; 1213},
   pock3 (3777892251034479160417, 5, 1, 3, 2 ^ 5 * 3 * 41 * 193 * 1213)]

theorem prime_41556581584859030984269154611961743619460332939 : Nat.Prime 41556581584859030984269154611961743619460332939 := prime_cert%
  [small {3; 5; 7; 29; 41; 271; 1217},
   pock3 (1562599627, 3, 1, 5, 2 * 3 * 7 * 41),
   pock3 (6250398509, 2, 1, 0, 2 ^ 2 * 1562599627),
   pock3 (41556581584859030984269154611961743619460332939, 6, 1, 3, 2 * 29 * 271 * 1217 * 6250398509)]

theorem prime_201946428339028176403778430547534026202276951089975513820806356307878704961 : Nat.Prime 201946428339028176403778430547534026202276951089975513820806356307878704961 := prime_cert%
  [small {3; 5; 7; 13; 17; 23; 31; 43; 73; 151; 211; 2447},
   pock3 (42223, 5, 1, 0, 2 * 3 * 31),
   pock3 (478001, 3, 1, 0, 2 ^ 4 * 5 ^ 3),
   pock3 (956003, 2, 1, 0, 2 * 478001),
   pock3 (400315604942137, 5, 1, 5, 2 ^ 3 * 3 * 13 * 23 * 211),
   pock3 (14140413962336951974925573581712053476710065905561733991287101623, 5, 1, 5, 2 * 17 * 43 * 73 ^ 2 * 2447 * 956003 * 400315604942137),
   pock3 (201946428339028176403778430547534026202276951089975513820806356307878704961, 3, 1, 0, 2 ^ 6 * 5 * 7 * 151 * 42223 * 14140413962336951974925573581712053476710065905561733991287101623)]

theorem excludes_1201 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%2402≠1201 := by
  intro h
  have hd : 2^1201+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=1201) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h12227544337 : 12227544337∈P := seed 12227544337 prime_12227544337 (by decide) (by decide) ((by decide +kernel : 12227544337∣2^1201+1).trans hd)
  exact square 17 PrimeCert.prime_17 (by decide) (by decide) 12227544337 h12227544337 (by decide +kernel)
theorem excludes_1202 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%2404≠1202 := by
  intro h
  have hd : 2^1202+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=1202) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h685141 : 685141∈P := seed 685141 prime_685141 (by decide) (by decide) ((by decide +kernel : 685141∣2^1202+1).trans hd)
  have h5113 : 5113∈P := step 5113 prime_5113 (by decide) (by decide) 685141 h685141 (by decide +kernel)
  have h2557 : 2557∈P := step 2557 PrimeCert.prime_2557 (by decide) (by decide) 5113 h5113 (by decide +kernel)
  have h1279 : 1279∈P := step 1279 PrimeCert.prime_1279 (by decide) (by decide) 2557 h2557 (by decide +kernel)
  have h5 : 5∈P := seed 5 PrimeCert.prime_5 (by decide) (by decide) ((by decide +kernel : 5∣2^1202+1).trans hd)
  exact dis 5 PrimeCert.prime_5 (by decide) (by decide) ((by decide +kernel : 5∣2^1202+1).trans hd) 1279 h1279 (by decide +kernel)
theorem excludes_1208 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%2416≠1208 := by
  intro h
  have hd : 2^1208+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=1208) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h201946428339028176403778430547534026202276951089975513820806356307878704961 : 201946428339028176403778430547534026202276951089975513820806356307878704961∈P := seed 201946428339028176403778430547534026202276951089975513820806356307878704961 prime_201946428339028176403778430547534026202276951089975513820806356307878704961 (by decide) (by decide) ((by decide +kernel : 201946428339028176403778430547534026202276951089975513820806356307878704961∣2^1208+1).trans hd)
  have h257 : 257∈P := seed 257 PrimeCert.prime_257 (by decide) (by decide) ((by decide +kernel : 257∣2^1208+1).trans hd)
  have h43 : 43∈P := step 43 PrimeCert.prime_43 (by decide) (by decide) 257 h257 (by decide +kernel)
  have h11 : 11∈P := step 11 PrimeCert.prime_11 (by decide) (by decide) 201946428339028176403778430547534026202276951089975513820806356307878704961 h201946428339028176403778430547534026202276951089975513820806356307878704961 (by decide +kernel)
  exact (by decide : 43≠201946428339028176403778430547534026202276951089975513820806356307878704961) (unique 11 PrimeCert.prime_11 (by decide) (by decide) 43 h43 201946428339028176403778430547534026202276951089975513820806356307878704961 h201946428339028176403778430547534026202276951089975513820806356307878704961 (by decide +kernel) (by decide +kernel))
theorem excludes_1213 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%2426≠1213 := by
  intro h
  have hd : 2^1213+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=1213) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h3777892251034479160417 : 3777892251034479160417∈P := seed 3777892251034479160417 prime_3777892251034479160417 (by decide) (by decide) ((by decide +kernel : 3777892251034479160417∣2^1213+1).trans hd)
  have h52709 : 52709∈P := step 52709 prime_52709 (by decide) (by decide) 3777892251034479160417 h3777892251034479160417 (by decide +kernel)
  have h719 : 719∈P := step 719 PrimeCert.prime_719 (by decide) (by decide) 3777892251034479160417 h3777892251034479160417 (by decide +kernel)
  have h5 : 5∈P := step 5 PrimeCert.prime_5 (by decide) (by decide) 719 h719 (by decide +kernel)
  exact (by decide : 52709≠719) (unique 5 PrimeCert.prime_5 (by decide) (by decide) 52709 h52709 719 h719 (by decide +kernel) (by decide +kernel))
theorem excludes_1214 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%2428≠1214 := by
  intro h
  have hd : 2^1214+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=1214) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h7889023609 : 7889023609∈P := seed 7889023609 prime_7889023609 (by decide) (by decide) ((by decide +kernel : 7889023609∣2^1214+1).trans hd)
  have h5 : 5∈P := seed 5 PrimeCert.prime_5 (by decide) (by decide) ((by decide +kernel : 5∣2^1214+1).trans hd)
  exact dis 5 PrimeCert.prime_5 (by decide) (by decide) ((by decide +kernel : 5∣2^1214+1).trans hd) 7889023609 h7889023609 (by decide +kernel)
theorem excludes_1217 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%2434≠1217 := by
  intro h
  have hd : 2^1217+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=1217) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h41556581584859030984269154611961743619460332939 : 41556581584859030984269154611961743619460332939∈P := seed 41556581584859030984269154611961743619460332939 prime_41556581584859030984269154611961743619460332939 (by decide) (by decide) ((by decide +kernel : 41556581584859030984269154611961743619460332939∣2^1217+1).trans hd)
  have h24109 : 24109∈P := step 24109 prime_24109 (by decide) (by decide) 41556581584859030984269154611961743619460332939 h41556581584859030984269154611961743619460332939 (by decide +kernel)
  have h5 : 5∈P := step 5 PrimeCert.prime_5 (by decide) (by decide) 41556581584859030984269154611961743619460332939 h41556581584859030984269154611961743619460332939 (by decide +kernel)
  exact (by decide : 24109≠41556581584859030984269154611961743619460332939) (unique 5 PrimeCert.prime_5 (by decide) (by decide) 24109 h24109 41556581584859030984269154611961743619460332939 h41556581584859030984269154611961743619460332939 (by decide +kernel) (by decide +kernel))
#print axioms excludes_1217
end Batch60
end Erdos1052.BinarySieve
