import Temp1052BinarySmallPrimes
import OMAReductions.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1
/-! Exact binary congruence exclusions, with cube-root Pocklington certificates. -/
open OMA.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1
namespace Erdos1052.BinarySieve
set_option maxRecDepth 16000
set_option maxHeartbeats 4000000
set_option exponentiation.threshold 5000
namespace Batch48
theorem prime_123803 : Nat.Prime 123803 := prime_cert%
  [small {7; 37},
   pock3 (123803, 5, 1, 0, 2 * 7 * 37)]

theorem prime_495211 : Nat.Prime 495211 := prime_cert%
  [small {3; 5; 17},
   pock3 (495211, 13, 1, 0, 2 * 3 * 5 * 17)]

theorem prime_361526017 : Nat.Prime 361526017 := prime_cert%
  [small {3; 5},
   pock3 (361526017, 5, 1, 5, 2 ^ 8 * 3)]

theorem prime_1602657713 : Nat.Prime 1602657713 := prime_cert%
  [small {3; 241},
   pock3 (1602657713, 3, 1, 3, 2 ^ 4 * 241)]

theorem prime_3019967621847401 : Nat.Prime 3019967621847401 := prime_cert%
  [small {5; 7; 521},
   pock3 (3019967621847401, 3, 1, 5, 2 ^ 3 * 5 ^ 2 * 7 ^ 2 * 521)]

theorem prime_952471604880993269 : Nat.Prime 952471604880993269 := prime_cert%
  [small {53; 2467; 2801},
   pock3 (952471604880993269, 2, 1, 0, 2 ^ 2 * 53 * 2467 * 2801)]

theorem prime_9524716048809932689 : Nat.Prime 9524716048809932689 := prime_cert%
  [small {3; 5; 487},
   pock3 (9524716048809932689, 19, 1, 5, 2 ^ 4 * 3 ^ 6 * 487)]

theorem prime_23623969993379158557066131313305487489116369 : Nat.Prime 23623969993379158557066131313305487489116369 := prime_cert%
  [small {3; 5; 11; 17; 19; 31; 67; 89; 241},
   pock3 (4534619, 2, 1, 3, 2 * 11 * 31),
   pock3 (689262089, 3, 1, 0, 2 ^ 3 * 19 * 4534619),
   pock3 (6867389, 2, 1, 5, 2 ^ 2 * 11 * 17),
   pock3 (920230127, 5, 1, 0, 2 * 67 * 6867389),
   pock3 (23623969993379158557066131313305487489116369, 3, 1, 0, 2 ^ 4 * 89 * 241 * 689262089 * 920230127)]

theorem prime_103340834172163133609939997710360109744851837737 : Nat.Prime 103340834172163133609939997710360109744851837737 := prime_cert%
  [small {3; 7; 13; 17; 23; 113; 967},
   pock3 (21023, 5, 1, 3, 2 * 23),
   pock3 (97859, 2, 1, 0, 2 * 113),
   pock3 (1800737447809, 7, 1, 7, 2 ^ 7 * 3 * 13 * 17),
   pock3 (103340834172163133609939997710360109744851837737, 13, 1, 0, 2 ^ 3 * 3 * 967 * 21023 * 97859 * 1800737447809)]

theorem excludes_964 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%1928≠964 := by
  intro h
  have hd : 2^964+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=964) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h23623969993379158557066131313305487489116369 : 23623969993379158557066131313305487489116369∈P := seed 23623969993379158557066131313305487489116369 prime_23623969993379158557066131313305487489116369 (by decide) (by decide) ((by decide +kernel : 23623969993379158557066131313305487489116369∣2^964+1).trans hd)
  have h1602657713 : 1602657713∈P := seed 1602657713 prime_1602657713 (by decide) (by decide) ((by decide +kernel : 1602657713∣2^964+1).trans hd)
  have h19 : 19∈P := step 19 PrimeCert.prime_19 (by decide) (by decide) 1602657713 h1602657713 (by decide +kernel)
  have h5 : 5∈P := step 5 PrimeCert.prime_5 (by decide) (by decide) 23623969993379158557066131313305487489116369 h23623969993379158557066131313305487489116369 (by decide +kernel)
  exact (by decide : 19≠23623969993379158557066131313305487489116369) (unique 5 PrimeCert.prime_5 (by decide) (by decide) 19 h19 23623969993379158557066131313305487489116369 h23623969993379158557066131313305487489116369 (by decide +kernel) (by decide +kernel))
theorem excludes_967 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%1934≠967 := by
  intro h
  have hd : 2^967+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=967) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h103340834172163133609939997710360109744851837737 : 103340834172163133609939997710360109744851837737∈P := seed 103340834172163133609939997710360109744851837737 prime_103340834172163133609939997710360109744851837737 (by decide) (by decide) ((by decide +kernel : 103340834172163133609939997710360109744851837737∣2^967+1).trans hd)
  have h1231 : 1231∈P := step 1231 PrimeCert.prime_1231 (by decide) (by decide) 103340834172163133609939997710360109744851837737 h103340834172163133609939997710360109744851837737 (by decide +kernel)
  have h83 : 83∈P := step 83 PrimeCert.prime_83 (by decide) (by decide) 103340834172163133609939997710360109744851837737 h103340834172163133609939997710360109744851837737 (by decide +kernel)
  have h7 : 7∈P := step 7 PrimeCert.prime_7 (by decide) (by decide) 83 h83 (by decide +kernel)
  exact (by decide : 1231≠83) (unique 7 PrimeCert.prime_7 (by decide) (by decide) 1231 h1231 83 h83 (by decide +kernel) (by decide +kernel))
theorem excludes_971 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%1942≠971 := by
  intro h
  have hd : 2^971+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=971) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h3019967621847401 : 3019967621847401∈P := seed 3019967621847401 prime_3019967621847401 (by decide) (by decide) ((by decide +kernel : 3019967621847401∣2^971+1).trans hd)
  have h495211 : 495211∈P := seed 495211 prime_495211 (by decide) (by decide) ((by decide +kernel : 495211∣2^971+1).trans hd)
  have h123803 : 123803∈P := step 123803 prime_123803 (by decide) (by decide) 495211 h495211 (by decide +kernel)
  have h19 : 19∈P := step 19 PrimeCert.prime_19 (by decide) (by decide) 3019967621847401 h3019967621847401 (by decide +kernel)
  exact (by decide : 123803≠3019967621847401) (unique 19 PrimeCert.prime_19 (by decide) (by decide) 123803 h123803 3019967621847401 h3019967621847401 (by decide +kernel) (by decide +kernel))
theorem excludes_974 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%1948≠974 := by
  intro h
  have hd : 2^974+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=974) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h1949 : 1949∈P := seed 1949 PrimeCert.prime_1949 (by decide) (by decide) ((by decide +kernel : 1949∣2^974+1).trans hd)
  exact square 5 PrimeCert.prime_5 (by decide) (by decide) 1949 h1949 (by decide +kernel)
theorem excludes_976 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%1952≠976 := by
  intro h
  have hd : 2^976+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=976) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h361526017 : 361526017∈P := seed 361526017 prime_361526017 (by decide) (by decide) ((by decide +kernel : 361526017∣2^976+1).trans hd)
  exact square 7 PrimeCert.prime_7 (by decide) (by decide) 361526017 h361526017 (by decide +kernel)
theorem excludes_977 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%1954≠977 := by
  intro h
  have hd : 2^977+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=977) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h9524716048809932689 : 9524716048809932689∈P := seed 9524716048809932689 prime_9524716048809932689 (by decide) (by decide) ((by decide +kernel : 9524716048809932689∣2^977+1).trans hd)
  have h952471604880993269 : 952471604880993269∈P := step 952471604880993269 prime_952471604880993269 (by decide) (by decide) 9524716048809932689 h9524716048809932689 (by decide +kernel)
  have h5 : 5∈P := step 5 PrimeCert.prime_5 (by decide) (by decide) 9524716048809932689 h9524716048809932689 (by decide +kernel)
  exact (by decide : 952471604880993269≠9524716048809932689) (unique 5 PrimeCert.prime_5 (by decide) (by decide) 952471604880993269 h952471604880993269 9524716048809932689 h9524716048809932689 (by decide +kernel) (by decide +kernel))
#print axioms excludes_977
end Batch48
end Erdos1052.BinarySieve
