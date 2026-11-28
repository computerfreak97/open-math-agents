import Temp1052BinarySmallPrimes
import OMAReductions.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1
/-! Exact binary congruence exclusions, with cube-root Pocklington certificates. -/
open OMA.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1
namespace Erdos1052.BinarySieve
set_option maxRecDepth 16000
set_option maxHeartbeats 4000000
set_option exponentiation.threshold 5000
namespace Batch41
theorem prime_6569 : Nat.Prime 6569 := prime_cert%
  [small {821},
   pock3 (6569, 3, 1, 0, 2 ^ 3 * 821)]

theorem prime_19777 : Nat.Prime 19777 := prime_cert%
  [small {3},
   pock3 (19777, 11, 1, 0, 2 ^ 6 * 3)]

theorem prime_63689 : Nat.Prime 63689 := prime_cert%
  [small {3; 19},
   pock3 (63689, 3, 1, 3, 2 ^ 3 * 19)]

theorem prime_158017 : Nat.Prime 158017 := prime_cert%
  [small {3; 7},
   pock3 (158017, 7, 1, 7, 2 ^ 6 * 3)]

theorem prime_316033 : Nat.Prime 316033 := prime_cert%
  [small {3},
   pock3 (316033, 5, 1, 3, 2 ^ 7 * 3)]

theorem prime_56988439 : Nat.Prime 56988439 := prime_cert%
  [small {3; 13; 137},
   pock3 (56988439, 3, 1, 0, 2 * 3 * 13 * 137)]

theorem prime_13615553872073 : Nat.Prime 13615553872073 := prime_cert%
  [small {3; 47; 823},
   pock3 (13615553872073, 3, 1, 3, 2 ^ 3 * 47 * 823)]

theorem prime_1037866321911576169081957409 : Nat.Prime 1037866321911576169081957409 := prime_cert%
  [small {3; 11; 17; 23; 29; 191; 821},
   pock3 (430013, 3, 1, 0, 2 ^ 2 * 11 * 29),
   pock3 (5175719, 19, 1, 0, 2 * 17 * 191),
   pock3 (101034925780539468379, 2, 1, 0, 2 * 3 * 430013 * 5175719),
   pock3 (1037866321911576169081957409, 3, 1, 0, 2 ^ 5 * 17 * 23 * 821 * 101034925780539468379)]

theorem prime_1377062372371126895706481139 : Nat.Prime 1377062372371126895706481139 := prime_cert%
  [small {3; 5; 7; 11; 13; 31; 839; 2029},
   pock3 (290909945452340651251, 3, 1, 3, 2 * 3 * 5 ^ 4 * 11 * 2029),
   pock3 (1377062372371126895706481139, 6, 1, 0, 2 * 7 * 13 * 31 * 839 * 290909945452340651251)]

theorem prime_2751096190869286949881816932924433 : Nat.Prime 2751096190869286949881816932924433 := prime_cert%
  [small {3; 7; 53; 719; 829; 2161},
   pock3 (17257, 5, 1, 0, 2 ^ 3 * 3 * 719),
   pock3 (2751096190869286949881816932924433, 7, 1, 7, 2 ^ 4 * 3 ^ 3 * 53 * 829 * 2161 * 17257)]

theorem prime_7446182219444384839739645725961979800147 : Nat.Prime 7446182219444384839739645725961979800147 := prime_cert%
  [small {3; 7; 13; 79; 829; 1823},
   pock3 (2051323, 2, 1, 0, 2 * 3 * 7 * 13 ^ 2),
   pock3 (7446182219444384839739645725961979800147, 5, 1, 3, 2 * 79 * 829 * 1823 * 2051323)]

theorem prime_69787377067722881486602094502761253930262932578924438539 : Nat.Prime 69787377067722881486602094502761253930262932578924438539 := prime_cert%
  [small {3; 7; 11; 19; 157; 199; 281; 827},
   pock3 (9634369, 7, 1, 0, 2 ^ 6 * 3 * 19 ^ 2),
   pock3 (1729645483, 3, 1, 3, 2 * 3 * 281),
   pock3 (69787377067722881486602094502761253930262932578924438539, 11, 1, 3, 2 * 3 * 7 * 11 ^ 2 * 157 * 199 * 827 * 9634369 * 1729645483)]

theorem excludes_821 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%1642≠821 := by
  intro h
  have hd : 2^821+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=821) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h1037866321911576169081957409 : 1037866321911576169081957409∈P := seed 1037866321911576169081957409 prime_1037866321911576169081957409 (by decide) (by decide) ((by decide +kernel : 1037866321911576169081957409∣2^821+1).trans hd)
  have h6569 : 6569∈P := seed 6569 prime_6569 (by decide) (by decide) ((by decide +kernel : 6569∣2^821+1).trans hd)
  have h5 : 5∈P := step 5 PrimeCert.prime_5 (by decide) (by decide) 6569 h6569 (by decide +kernel)
  exact (by decide : 1037866321911576169081957409≠6569) (unique 5 PrimeCert.prime_5 (by decide) (by decide) 1037866321911576169081957409 h1037866321911576169081957409 6569 h6569 (by decide +kernel) (by decide +kernel))
theorem excludes_823 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%1646≠823 := by
  intro h
  have hd : 2^823+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=823) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h13615553872073 : 13615553872073∈P := seed 13615553872073 prime_13615553872073 (by decide) (by decide) ((by decide +kernel : 13615553872073∣2^823+1).trans hd)
  have h316033 : 316033∈P := seed 316033 prime_316033 (by decide) (by decide) ((by decide +kernel : 316033∣2^823+1).trans hd)
  have h158017 : 158017∈P := step 158017 prime_158017 (by decide) (by decide) 316033 h316033 (by decide +kernel)
  have h7 : 7∈P := step 7 PrimeCert.prime_7 (by decide) (by decide) 13615553872073 h13615553872073 (by decide +kernel)
  exact (by decide : 158017≠13615553872073) (unique 7 PrimeCert.prime_7 (by decide) (by decide) 158017 h158017 13615553872073 h13615553872073 (by decide +kernel) (by decide +kernel))
theorem excludes_824 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%1648≠824 := by
  intro h
  have hd : 2^824+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=824) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h19777 : 19777∈P := seed 19777 prime_19777 (by decide) (by decide) ((by decide +kernel : 19777∣2^824+1).trans hd)
  have h257 : 257∈P := seed 257 PrimeCert.prime_257 (by decide) (by decide) ((by decide +kernel : 257∣2^824+1).trans hd)
  have h43 : 43∈P := step 43 PrimeCert.prime_43 (by decide) (by decide) 257 h257 (by decide +kernel)
  have h11 : 11∈P := step 11 PrimeCert.prime_11 (by decide) (by decide) 19777 h19777 (by decide +kernel)
  exact (by decide : 43≠19777) (unique 11 PrimeCert.prime_11 (by decide) (by decide) 43 h43 19777 h19777 (by decide +kernel) (by decide +kernel))
theorem excludes_827 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%1654≠827 := by
  intro h
  have hd : 2^827+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=827) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h69787377067722881486602094502761253930262932578924438539 : 69787377067722881486602094502761253930262932578924438539∈P := seed 69787377067722881486602094502761253930262932578924438539 prime_69787377067722881486602094502761253930262932578924438539 (by decide) (by decide) ((by decide +kernel : 69787377067722881486602094502761253930262932578924438539∣2^827+1).trans hd)
  have h56988439 : 56988439∈P := step 56988439 prime_56988439 (by decide) (by decide) 69787377067722881486602094502761253930262932578924438539 h69787377067722881486602094502761253930262932578924438539 (by decide +kernel)
  have h5 : 5∈P := step 5 PrimeCert.prime_5 (by decide) (by decide) 69787377067722881486602094502761253930262932578924438539 h69787377067722881486602094502761253930262932578924438539 (by decide +kernel)
  exact (by decide : 56988439≠69787377067722881486602094502761253930262932578924438539) (unique 5 PrimeCert.prime_5 (by decide) (by decide) 56988439 h56988439 69787377067722881486602094502761253930262932578924438539 h69787377067722881486602094502761253930262932578924438539 (by decide +kernel) (by decide +kernel))
theorem excludes_829 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%1658≠829 := by
  intro h
  have hd : 2^829+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=829) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h7446182219444384839739645725961979800147 : 7446182219444384839739645725961979800147∈P := seed 7446182219444384839739645725961979800147 prime_7446182219444384839739645725961979800147 (by decide) (by decide) ((by decide +kernel : 7446182219444384839739645725961979800147∣2^829+1).trans hd)
  have h2751096190869286949881816932924433 : 2751096190869286949881816932924433∈P := seed 2751096190869286949881816932924433 prime_2751096190869286949881816932924433 (by decide) (by decide) ((by decide +kernel : 2751096190869286949881816932924433∣2^829+1).trans hd)
  have h7 : 7∈P := step 7 PrimeCert.prime_7 (by decide) (by decide) 2751096190869286949881816932924433 h2751096190869286949881816932924433 (by decide +kernel)
  exact (by decide : 7446182219444384839739645725961979800147≠2751096190869286949881816932924433) (unique 7 PrimeCert.prime_7 (by decide) (by decide) 7446182219444384839739645725961979800147 h7446182219444384839739645725961979800147 2751096190869286949881816932924433 h2751096190869286949881816932924433 (by decide +kernel) (by decide +kernel))
theorem excludes_838 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%1676≠838 := by
  intro h
  have hd : 2^838+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=838) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h63689 : 63689∈P := seed 63689 prime_63689 (by decide) (by decide) ((by decide +kernel : 63689∣2^838+1).trans hd)
  have h5 : 5∈P := seed 5 PrimeCert.prime_5 (by decide) (by decide) ((by decide +kernel : 5∣2^838+1).trans hd)
  exact dis 5 PrimeCert.prime_5 (by decide) (by decide) ((by decide +kernel : 5∣2^838+1).trans hd) 63689 h63689 (by decide +kernel)
theorem excludes_839 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%1678≠839 := by
  intro h
  have hd : 2^839+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=839) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h1377062372371126895706481139 : 1377062372371126895706481139∈P := seed 1377062372371126895706481139 prime_1377062372371126895706481139 (by decide) (by decide) ((by decide +kernel : 1377062372371126895706481139∣2^839+1).trans hd)
  have h29 : 29∈P := step 29 PrimeCert.prime_29 (by decide) (by decide) 1377062372371126895706481139 h1377062372371126895706481139 (by decide +kernel)
  have h5 : 5∈P := step 5 PrimeCert.prime_5 (by decide) (by decide) 1377062372371126895706481139 h1377062372371126895706481139 (by decide +kernel)
  exact (by decide : 29≠1377062372371126895706481139) (unique 5 PrimeCert.prime_5 (by decide) (by decide) 29 h29 1377062372371126895706481139 h1377062372371126895706481139 (by decide +kernel) (by decide +kernel))
#print axioms excludes_839
end Batch41
end Erdos1052.BinarySieve
