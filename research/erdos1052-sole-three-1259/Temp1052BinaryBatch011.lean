import Temp1052BinarySmallPrimes
import OMAReductions.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1
/-! Exact binary congruence exclusions, with cube-root Pocklington certificates. -/
open OMA.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1
namespace Erdos1052.BinarySieve
set_option maxRecDepth 16000
set_option maxHeartbeats 4000000
set_option exponentiation.threshold 5000
namespace Batch11
theorem prime_5569 : Nat.Prime 5569 := prime_cert%
  [small {3},
   pock3 (5569, 13, 1, 0, 2 ^ 6 * 3)]

theorem prime_5851 : Nat.Prime 5851 := prime_cert%
  [small {3; 5},
   pock3 (5851, 2, 1, 0, 2 * 3 ^ 2 * 5 ^ 2)]

theorem prime_11329 : Nat.Prime 11329 := prime_cert%
  [small {3},
   pock3 (11329, 7, 1, 0, 2 ^ 6 * 3)]

theorem prime_11701 : Nat.Prime 11701 := prime_cert%
  [small {3},
   pock3 (11701, 2, 1, 3, 2 ^ 2 * 3 ^ 2)]

theorem prime_58309 : Nat.Prime 58309 := prime_cert%
  [small {3; 43},
   pock3 (58309, 6, 1, 0, 2 ^ 2 * 3 * 43)]

theorem prime_1562887 : Nat.Prime 1562887 := prime_cert%
  [small {3; 5; 13},
   pock3 (1562887, 3, 1, 5, 2 * 3 ^ 2 * 13)]

theorem prime_18754643 : Nat.Prime 18754643 := prime_cert%
  [small {3; 229},
   pock3 (18754643, 2, 1, 3, 2 * 229)]

theorem prime_3454631579714210387 : Nat.Prime 3454631579714210387 := prime_cert%
  [small {3; 227; 457; 2393},
   pock3 (3454631579714210387, 5, 1, 3, 2 * 227 * 457 * 2393)]

theorem prime_32605142983704221670173899 : Nat.Prime 32605142983704221670173899 := prime_cert%
  [small {3; 5; 29; 239; 599; 977},
   pock3 (180497, 3, 1, 0, 2 ^ 4 * 29),
   pock3 (842118471607630086011, 2, 1, 0, 2 * 5 * 599 * 977 * 180497),
   pock3 (32605142983704221670173899, 3, 1, 0, 2 * 3 ^ 4 * 239 * 842118471607630086011)]

theorem prime_20493495920905043950407650450918171260318303154708405513 : Nat.Prime 20493495920905043950407650450918171260318303154708405513 := prime_cert%
  [small {3; 11; 59; 223; 1399},
   pock3 (3401443, 3, 1, 3, 2 * 3 ^ 2 * 11),
   pock3 (35809669102252189961563, 2, 1, 11, 2 * 3 * 1399 * 3401443),
   pock3 (20493495920905043950407650450918171260318303154708405513, 3, 1, 0, 2 ^ 3 * 59 * 223 * 35809669102252189961563)]

theorem prime_15333417141003794339164342447265426158851946182451963484372297 : Nat.Prime 15333417141003794339164342447265426158851946182451963484372297 := prime_cert%
  [small {3; 5; 7; 11; 23; 137; 149; 229; 419; 2039},
   pock3 (3739, 7, 1, 3, 2 * 3 * 7),
   pock3 (13763928942941, 3, 1, 7, 2 ^ 2 * 5 * 11 * 137),
   pock3 (8363266032167696303, 5, 1, 0, 2 * 149 * 2039 * 13763928942941),
   pock3 (602702831155456667576098259, 2, 1, 0, 2 * 23 * 419 * 3739 * 8363266032167696303),
   pock3 (15333417141003794339164342447265426158851946182451963484372297, 3, 1, 0, 2 ^ 3 * 11 * 229 * 602702831155456667576098259)]

theorem prime_352369374013660139472574531568890678155040563007620742839120913 : Nat.Prime 352369374013660139472574531568890678155040563007620742839120913 := prime_cert%
  [small {3; 5; 23; 31; 41; 53; 67; 233; 683; 743; 983; 2003},
   pock3 (4099, 2, 1, 0, 2 * 3 * 683),
   pock3 (73783, 3, 1, 0, 2 * 3 ^ 2 * 4099),
   pock3 (442699, 2, 1, 0, 2 * 3 * 73783),
   pock3 (72109, 2, 1, 0, 2 ^ 2 * 3 ^ 2 * 2003),
   pock3 (7210901, 3, 1, 0, 2 ^ 2 * 5 ^ 2 * 72109),
   pock3 (11719, 6, 1, <, 2 * 3 ^ 3),
   pock3 (117191, 7, 1, 0, 2 * 5 * 11719),
   pock3 (3750113, 3, 1, 0, 2 ^ 5 * 117191),
   pock3 (9381319, 33, 1, 3, 2 * 3 * 53),
   pock3 (23593, 5, 1, 0, 2 ^ 3 * 3 * 983),
   pock3 (38455129, 7, 1, 0, 2 ^ 3 * 3 ^ 3 * 31),
   pock3 (518760471203598079123, 2, 1, 0, 2 * 3 * 23593 * 38455129),
   pock3 (895464973551033225159378995609, 6, 1, 0, 2 ^ 3 * 23 * 9381319 * 518760471203598079123),
   pock3 (13432379353433543444408456973441015269, 2, 1, 0, 2 ^ 2 * 3750113 * 895464973551033225159378995609),
   pock3 (5399816500080284464652199703323288138139, 2, 1, 0, 2 * 3 * 67 * 13432379353433543444408456973441015269),
   pock3 (1034256659670386919671632808573550276295685663655123661, 2, 1, 0, 2 ^ 2 * 3 * 5 * 442699 * 7210901 * 5399816500080284464652199703323288138139),
   pock3 (352369374013660139472574531568890678155040563007620742839120913, 15, 1, 0, 2 ^ 4 * 3 * 41 * 233 * 743 * 1034256659670386919671632808573550276295685663655123661)]

theorem excludes_221 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%442≠221 := by
  intro h
  have hd : 2^221+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=221) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h2731 : 2731∈P := seed 2731 PrimeCert.prime_2731 (by decide) (by decide) ((by decide +kernel : 2731∣2^221+1).trans hd)
  have h683 : 683∈P := step 683 PrimeCert.prime_683 (by decide) (by decide) 2731 h2731 (by decide +kernel)
  have h443 : 443∈P := seed 443 PrimeCert.prime_443 (by decide) (by decide) ((by decide +kernel : 443∣2^221+1).trans hd)
  have h37 : 37∈P := step 37 PrimeCert.prime_37 (by decide) (by decide) 443 h443 (by decide +kernel)
  have h19 : 19∈P := step 19 PrimeCert.prime_19 (by decide) (by decide) 37 h37 (by decide +kernel)
  exact (by decide : 683≠37) (unique 19 PrimeCert.prime_19 (by decide) (by decide) 683 h683 37 h37 (by decide +kernel) (by decide +kernel))
theorem excludes_223 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%446≠223 := by
  intro h
  have hd : 2^223+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=223) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h20493495920905043950407650450918171260318303154708405513 : 20493495920905043950407650450918171260318303154708405513∈P := seed 20493495920905043950407650450918171260318303154708405513 prime_20493495920905043950407650450918171260318303154708405513 (by decide) (by decide) ((by decide +kernel : 20493495920905043950407650450918171260318303154708405513∣2^223+1).trans hd)
  have h97 : 97∈P := step 97 PrimeCert.prime_97 (by decide) (by decide) 20493495920905043950407650450918171260318303154708405513 h20493495920905043950407650450918171260318303154708405513 (by decide +kernel)
  exact square 7 PrimeCert.prime_7 (by decide) (by decide) 97 h97 (by decide +kernel)
theorem excludes_226 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%452≠226 := by
  intro h
  have hd : 2^226+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=226) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h58309 : 58309∈P := seed 58309 prime_58309 (by decide) (by decide) ((by decide +kernel : 58309∣2^226+1).trans hd)
  have h5 : 5∈P := seed 5 PrimeCert.prime_5 (by decide) (by decide) ((by decide +kernel : 5∣2^226+1).trans hd)
  exact dis 5 PrimeCert.prime_5 (by decide) (by decide) ((by decide +kernel : 5∣2^226+1).trans hd) 58309 h58309 (by decide +kernel)
theorem excludes_227 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%454≠227 := by
  intro h
  have hd : 2^227+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=227) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h3454631579714210387 : 3454631579714210387∈P := seed 3454631579714210387 prime_3454631579714210387 (by decide) (by decide) ((by decide +kernel : 3454631579714210387∣2^227+1).trans hd)
  have h11701 : 11701∈P := step 11701 prime_11701 (by decide) (by decide) 3454631579714210387 h3454631579714210387 (by decide +kernel)
  have h5851 : 5851∈P := step 5851 prime_5851 (by decide) (by decide) 11701 h11701 (by decide +kernel)
  have h983 : 983∈P := step 983 PrimeCert.prime_983 (by decide) (by decide) 3454631579714210387 h3454631579714210387 (by decide +kernel)
  have h41 : 41∈P := step 41 PrimeCert.prime_41 (by decide) (by decide) 983 h983 (by decide +kernel)
  have h7 : 7∈P := step 7 PrimeCert.prime_7 (by decide) (by decide) 41 h41 (by decide +kernel)
  exact (by decide : 5851≠41) (unique 7 PrimeCert.prime_7 (by decide) (by decide) 5851 h5851 41 h41 (by decide +kernel) (by decide +kernel))
theorem excludes_229 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%458≠229 := by
  intro h
  have hd : 2^229+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=229) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h15333417141003794339164342447265426158851946182451963484372297 : 15333417141003794339164342447265426158851946182451963484372297∈P := seed 15333417141003794339164342447265426158851946182451963484372297 prime_15333417141003794339164342447265426158851946182451963484372297 (by decide) (by decide) ((by decide +kernel : 15333417141003794339164342447265426158851946182451963484372297∣2^229+1).trans hd)
  have h18754643 : 18754643∈P := seed 18754643 prime_18754643 (by decide) (by decide) ((by decide +kernel : 18754643∣2^229+1).trans hd)
  have h1562887 : 1562887∈P := step 1562887 prime_1562887 (by decide) (by decide) 18754643 h18754643 (by decide +kernel)
  have h347 : 347∈P := step 347 PrimeCert.prime_347 (by decide) (by decide) 1562887 h1562887 (by decide +kernel)
  have h109 : 109∈P := step 109 PrimeCert.prime_109 (by decide) (by decide) 15333417141003794339164342447265426158851946182451963484372297 h15333417141003794339164342447265426158851946182451963484372297 (by decide +kernel)
  have h29 : 29∈P := step 29 PrimeCert.prime_29 (by decide) (by decide) 347 h347 (by decide +kernel)
  have h5 : 5∈P := step 5 PrimeCert.prime_5 (by decide) (by decide) 109 h109 (by decide +kernel)
  exact (by decide : 29≠109) (unique 5 PrimeCert.prime_5 (by decide) (by decide) 29 h29 109 h109 (by decide +kernel) (by decide +kernel))
theorem excludes_232 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%464≠232 := by
  intro h
  have hd : 2^232+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=232) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h5569 : 5569∈P := seed 5569 prime_5569 (by decide) (by decide) ((by decide +kernel : 5569∣2^232+1).trans hd)
  have h929 : 929∈P := seed 929 PrimeCert.prime_929 (by decide) (by decide) ((by decide +kernel : 929∣2^232+1).trans hd)
  have h5 : 5∈P := step 5 PrimeCert.prime_5 (by decide) (by decide) 929 h929 (by decide +kernel)
  exact (by decide : 5569≠929) (unique 5 PrimeCert.prime_5 (by decide) (by decide) 5569 h5569 929 h929 (by decide +kernel) (by decide +kernel))
theorem excludes_233 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%466≠233 := by
  intro h
  have hd : 2^233+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=233) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h352369374013660139472574531568890678155040563007620742839120913 : 352369374013660139472574531568890678155040563007620742839120913∈P := seed 352369374013660139472574531568890678155040563007620742839120913 prime_352369374013660139472574531568890678155040563007620742839120913 (by decide) (by decide) ((by decide +kernel : 352369374013660139472574531568890678155040563007620742839120913∣2^233+1).trans hd)
  have h467 : 467∈P := seed 467 PrimeCert.prime_467 (by decide) (by decide) ((by decide +kernel : 467∣2^233+1).trans hd)
  have h13 : 13∈P := step 13 PrimeCert.prime_13 (by decide) (by decide) 467 h467 (by decide +kernel)
  exact (by decide : 352369374013660139472574531568890678155040563007620742839120913≠467) (unique 13 PrimeCert.prime_13 (by decide) (by decide) 352369374013660139472574531568890678155040563007620742839120913 h352369374013660139472574531568890678155040563007620742839120913 467 h467 (by decide +kernel) (by decide +kernel))
theorem excludes_236 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%472≠236 := by
  intro h
  have hd : 2^236+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=236) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h11329 : 11329∈P := seed 11329 prime_11329 (by decide) (by decide) ((by decide +kernel : 11329∣2^236+1).trans hd)
  have h1889 : 1889∈P := seed 1889 PrimeCert.prime_1889 (by decide) (by decide) ((by decide +kernel : 1889∣2^236+1).trans hd)
  have h5 : 5∈P := step 5 PrimeCert.prime_5 (by decide) (by decide) 1889 h1889 (by decide +kernel)
  exact (by decide : 11329≠1889) (unique 5 PrimeCert.prime_5 (by decide) (by decide) 11329 h11329 1889 h1889 (by decide +kernel) (by decide +kernel))
theorem excludes_239 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%478≠239 := by
  intro h
  have hd : 2^239+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=239) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h32605142983704221670173899 : 32605142983704221670173899∈P := seed 32605142983704221670173899 prime_32605142983704221670173899 (by decide) (by decide) ((by decide +kernel : 32605142983704221670173899∣2^239+1).trans hd)
  exact square 5 PrimeCert.prime_5 (by decide) (by decide) 32605142983704221670173899 h32605142983704221670173899 (by decide +kernel)
#print axioms excludes_239
end Batch11
end Erdos1052.BinarySieve
