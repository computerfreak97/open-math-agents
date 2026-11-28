import Temp1052BinarySmallPrimes
import OMAReductions.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1
/-! Exact binary congruence exclusions, with cube-root Pocklington certificates. -/
open OMA.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1
namespace Erdos1052.BinarySieve
set_option maxRecDepth 16000
set_option maxHeartbeats 4000000
set_option exponentiation.threshold 5000
namespace Batch24
theorem prime_251969 : Nat.Prime 251969 := prime_cert%
  [small {31},
   pock3 (251969, 3, 1, 0, 2 ^ 6 * 31)]

theorem prime_3945913 : Nat.Prime 3945913 := prime_cert%
  [small {3; 761},
   pock3 (4567, 3, 1, 0, 2 * 3 * 761),
   pock3 (164413, 2, 1, 0, 2 ^ 2 * 3 ^ 2 * 4567),
   pock3 (3945913, 5, 1, 0, 2 ^ 3 * 3 * 164413)]

theorem prime_15594629 : Nat.Prime 15594629 := prime_cert%
  [small {7; 241},
   pock3 (15594629, 10, 1, 0, 2 ^ 2 * 7 * 241)]

theorem prime_15596779677013 : Nat.Prime 15596779677013 := prime_cert%
  [small {3; 5; 1997},
   pock3 (15596779677013, 5, 1, 5, 2 ^ 2 * 3 ^ 3 * 1997)]

theorem prime_19301855478655894221313 : Nat.Prime 19301855478655894221313 := prime_cert%
  [small {3; 5; 31; 67; 97; 173},
   pock3 (24063822521, 3, 1, 3, 2 ^ 3 * 5 * 173),
   pock3 (5197785664537, 13, 1, 0, 2 ^ 3 * 3 ^ 3 * 24063822521),
   pock3 (2016740837840357, 2, 1, 0, 2 ^ 2 * 97 * 5197785664537),
   pock3 (19301855478655894221313, 5, 1, 0, 2 ^ 9 * 3 ^ 2 * 31 * 67 * 2016740837840357)]

theorem prime_15395951896033322050978817 : Nat.Prime 15395951896033322050978817 := prime_cert%
  [small {3; 11; 389; 491},
   pock3 (15395951896033322050978817, 3, 1, 3, 2 ^ 10 * 11 * 389 * 491)]

theorem prime_1192425792950157874662150001 : Nat.Prime 1192425792950157874662150001 := prime_cert%
  [small {3; 5; 17; 499; 1069},
   pock3 (10691, 2, 1, 0, 2 * 5 * 1069),
   pock3 (726989, 2, 1, 0, 2 ^ 2 * 17 * 10691),
   pock3 (1192425792950157874662150001, 7, 1, 0, 2 ^ 4 * 3 ^ 2 * 5 ^ 5 * 499 * 726989)]

theorem prime_227020551154913939039124941009 : Nat.Prime 227020551154913939039124941009 := prime_cert%
  [small {3; 5; 17; 487},
   pock3 (8929, 11, 1, 0, 2 ^ 5 * 3 ^ 2),
   pock3 (803611, 2, 1, 0, 2 * 3 ^ 2 * 5 * 8929),
   pock3 (4821667, 2, 1, 0, 2 * 3 * 803611),
   pock3 (19286669, 2, 1, 0, 2 ^ 2 * 4821667),
   pock3 (1311493493, 2, 1, 0, 2 ^ 2 * 17 * 19286669),
   pock3 (2622986987, 2, 1, 0, 2 * 1311493493),
   pock3 (227020551154913939039124941009, 3, 1, 3, 2 ^ 4 * 487 * 2622986987)]

theorem prime_3563269486977651154759062020950904488457 : Nat.Prime 3563269486977651154759062020950904488457 := prime_cert%
  [small {3; 5; 7; 13; 17; 37; 229; 491},
   pock3 (25526656836511, 31, 1, 7, 2 * 3 * 5 * 37 * 229),
   pock3 (3563269486977651154759062020950904488457, 3, 1, 5, 2 ^ 3 * 13 * 17 * 491 * 25526656836511)]

theorem prime_172636312987669081431188969748662793231505794059 : Nat.Prime 172636312987669081431188969748662793231505794059 := prime_cert%
  [small {3; 7; 11; 13; 103; 503; 571; 1567},
   pock3 (7043, 2, 1, 0, 2 * 7 * 503),
   pock3 (29039512946627, 2, 1, 0, 2 * 7 * 13 ^ 2 * 7043),
   pock3 (981624360245576690649742817048370330199387, 2, 1, 13, 2 * 3 * 103 * 1567 * 29039512946627),
   pock3 (151170151477818810360060393825449030850705599, 11, 1, 0, 2 * 7 * 11 * 981624360245576690649742817048370330199387),
   pock3 (172636312987669081431188969748662793231505794059, 2, 1, 0, 2 * 571 * 151170151477818810360060393825449030850705599)]

theorem prime_1035817877926014488587133818491976759389034764353 : Nat.Prime 1035817877926014488587133818491976759389034764353 := prime_cert%
  [small {3; 13; 23; 29; 61; 83; 97},
   pock3 (40879, 6, 1, <, 2 * 3 ^ 3),
   pock3 (10272247, 3, 1, 13, 2 * 3 * 83),
   pock3 (41088989, 2, 1, 0, 2 ^ 2 * 10272247),
   pock3 (23913791599, 3, 1, 0, 2 * 3 * 97 * 41088989),
   pock3 (1035817877926014488587133818491976759389034764353, 3, 1, 3, 2 ^ 6 * 23 * 29 * 61 * 40879 * 23913791599)]

theorem excludes_482 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%964≠482 := by
  intro h
  have hd : 2^482+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=482) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h15594629 : 15594629∈P := seed 15594629 prime_15594629 (by decide) (by decide) ((by decide +kernel : 15594629∣2^482+1).trans hd)
  have h5 : 5∈P := seed 5 PrimeCert.prime_5 (by decide) (by decide) ((by decide +kernel : 5∣2^482+1).trans hd)
  exact dis 5 PrimeCert.prime_5 (by decide) (by decide) ((by decide +kernel : 5∣2^482+1).trans hd) 15594629 h15594629 (by decide +kernel)
theorem excludes_487 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%974≠487 := by
  intro h
  have hd : 2^487+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=487) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h227020551154913939039124941009 : 227020551154913939039124941009∈P := seed 227020551154913939039124941009 prime_227020551154913939039124941009 (by decide) (by decide) ((by decide +kernel : 227020551154913939039124941009∣2^487+1).trans hd)
  have h15596779677013 : 15596779677013∈P := step 15596779677013 prime_15596779677013 (by decide) (by decide) 227020551154913939039124941009 h227020551154913939039124941009 (by decide +kernel)
  have h97 : 97∈P := step 97 PrimeCert.prime_97 (by decide) (by decide) 15596779677013 h15596779677013 (by decide +kernel)
  exact square 7 PrimeCert.prime_7 (by decide) (by decide) 97 h97 (by decide +kernel)
theorem excludes_488 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%976≠488 := by
  intro h
  have hd : 2^488+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=488) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h1035817877926014488587133818491976759389034764353 : 1035817877926014488587133818491976759389034764353∈P := seed 1035817877926014488587133818491976759389034764353 prime_1035817877926014488587133818491976759389034764353 (by decide) (by decide) ((by decide +kernel : 1035817877926014488587133818491976759389034764353∣2^488+1).trans hd)
  have h172636312987669081431188969748662793231505794059 : 172636312987669081431188969748662793231505794059∈P := step 172636312987669081431188969748662793231505794059 prime_172636312987669081431188969748662793231505794059 (by decide) (by decide) 1035817877926014488587133818491976759389034764353 h1035817877926014488587133818491976759389034764353 (by decide +kernel)
  have h257 : 257∈P := seed 257 PrimeCert.prime_257 (by decide) (by decide) ((by decide +kernel : 257∣2^488+1).trans hd)
  have h43 : 43∈P := step 43 PrimeCert.prime_43 (by decide) (by decide) 257 h257 (by decide +kernel)
  have h11 : 11∈P := step 11 PrimeCert.prime_11 (by decide) (by decide) 43 h43 (by decide +kernel)
  exact (by decide : 172636312987669081431188969748662793231505794059≠43) (unique 11 PrimeCert.prime_11 (by decide) (by decide) 172636312987669081431188969748662793231505794059 h172636312987669081431188969748662793231505794059 43 h43 (by decide +kernel) (by decide +kernel))
theorem excludes_491 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%982≠491 := by
  intro h
  have hd : 2^491+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=491) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h3563269486977651154759062020950904488457 : 3563269486977651154759062020950904488457∈P := seed 3563269486977651154759062020950904488457 prime_3563269486977651154759062020950904488457 (by decide) (by decide) ((by decide +kernel : 3563269486977651154759062020950904488457∣2^491+1).trans hd)
  have h15395951896033322050978817 : 15395951896033322050978817∈P := seed 15395951896033322050978817 prime_15395951896033322050978817 (by decide) (by decide) ((by decide +kernel : 15395951896033322050978817∣2^491+1).trans hd)
  have h3945913 : 3945913∈P := step 3945913 prime_3945913 (by decide) (by decide) 15395951896033322050978817 h15395951896033322050978817 (by decide +kernel)
  have h7 : 7∈P := step 7 PrimeCert.prime_7 (by decide) (by decide) 3563269486977651154759062020950904488457 h3563269486977651154759062020950904488457 (by decide +kernel)
  exact (by decide : 3945913≠3563269486977651154759062020950904488457) (unique 7 PrimeCert.prime_7 (by decide) (by decide) 3945913 h3945913 3563269486977651154759062020950904488457 h3563269486977651154759062020950904488457 (by decide +kernel) (by decide +kernel))
theorem excludes_496 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%992≠496 := by
  intro h
  have hd : 2^496+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=496) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h19301855478655894221313 : 19301855478655894221313∈P := seed 19301855478655894221313 prime_19301855478655894221313 (by decide) (by decide) ((by decide +kernel : 19301855478655894221313∣2^496+1).trans hd)
  have h251969 : 251969∈P := seed 251969 prime_251969 (by decide) (by decide) ((by decide +kernel : 251969∣2^496+1).trans hd)
  have h37 : 37∈P := step 37 PrimeCert.prime_37 (by decide) (by decide) 251969 h251969 (by decide +kernel)
  exact (by decide : 19301855478655894221313≠251969) (unique 37 PrimeCert.prime_37 (by decide) (by decide) 19301855478655894221313 h19301855478655894221313 251969 h251969 (by decide +kernel) (by decide +kernel))
theorem excludes_499 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%998≠499 := by
  intro h
  have hd : 2^499+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=499) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h1192425792950157874662150001 : 1192425792950157874662150001∈P := seed 1192425792950157874662150001 prime_1192425792950157874662150001 (by decide) (by decide) ((by decide +kernel : 1192425792950157874662150001∣2^499+1).trans hd)
  exact square 7 PrimeCert.prime_7 (by decide) (by decide) 1192425792950157874662150001 h1192425792950157874662150001 (by decide +kernel)
#print axioms excludes_499
end Batch24
end Erdos1052.BinarySieve
