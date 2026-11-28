import Temp1052BinarySmallPrimes
import OMAReductions.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1
/-! Exact binary congruence exclusions, with cube-root Pocklington certificates. -/
open OMA.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1
namespace Erdos1052.BinarySieve
set_option maxRecDepth 16000
set_option maxHeartbeats 4000000
set_option exponentiation.threshold 5000
namespace Batch65
theorem prime_3793 : Nat.Prime 3793 := prime_cert%
  [small {3},
   pock3 (3793, 5, 1, 0, 2 ^ 4 * 3)]

theorem prime_33563 : Nat.Prime 33563 := prime_cert%
  [small {97},
   pock3 (33563, 2, 1, 0, 2 * 97)]

theorem prime_41729 : Nat.Prime 41729 := prime_cert%
  [small {163},
   pock3 (41729, 3, 1, 0, 2 ^ 8 * 163)]

theorem prime_5571457 : Nat.Prime 5571457 := prime_cert%
  [small {3; 11},
   pock3 (5571457, 5, 1, 11, 2 ^ 7 * 3)]

theorem prime_11142913 : Nat.Prime 11142913 := prime_cert%
  [small {3; 5},
   pock3 (11142913, 19, 1, 5, 2 ^ 8 * 3)]

theorem prime_505997209 : Nat.Prime 505997209 := prime_cert%
  [small {3; 17; 19},
   pock3 (505997209, 17, 1, 17, 2 ^ 3 * 3 ^ 2 * 19)]

theorem prime_23667487979 : Nat.Prime 23667487979 := prime_cert%
  [small {19; 47; 1307},
   pock3 (23667487979, 6, 1, 0, 2 * 19 * 47 * 1307)]

theorem prime_303604203509 : Nat.Prime 303604203509 := prime_cert%
  [small {3},
   pock3 (18289, 13, 1, 0, 2 ^ 4 * 3 ^ 2),
   pock3 (303604203509, 2, 1, 3, 2 ^ 2 * 18289)]

theorem prime_381774141689 : Nat.Prime 381774141689 := prime_cert%
  [small {3; 79; 659},
   pock3 (381774141689, 3, 1, 3, 2 ^ 3 * 79 * 659)]

theorem prime_18216252210539 : Nat.Prime 18216252210539 := prime_cert%
  [small {3; 5; 61; 1301},
   pock3 (7000865569, 7, 1, 5, 2 ^ 5 * 3 ^ 2 * 61),
   pock3 (18216252210539, 6, 1, 0, 2 * 1301 * 7000865569)]

theorem prime_53204563686868873577 : Nat.Prime 53204563686868873577 := prime_cert%
  [small {3; 11; 47; 1303},
   pock3 (53204563686868873577, 3, 1, 3, 2 ^ 3 * 11 * 47 * 1303)]

theorem prime_26214220912037007616369852597 : Nat.Prime 26214220912037007616369852597 := prime_cert%
  [small {3; 5; 7; 41; 653},
   pock3 (162251, 2, 1, 3, 2 * 5 ^ 3),
   pock3 (26214220912037007616369852597, 5, 1, 7, 2 ^ 2 * 3 * 41 * 653 * 162251)]

theorem prime_866699144004607044391105873409 : Nat.Prime 866699144004607044391105873409 := prime_cert%
  [small {3; 17; 29; 61; 67; 163},
   pock3 (21727, 3, 1, 0, 2 * 3 ^ 2 * 17),
   pock3 (155001535173885004447979, 2, 1, 3, 2 * 29 * 61 * 21727),
   pock3 (866699144004607044391105873409, 3, 1, 0, 2 ^ 9 * 67 * 163 * 155001535173885004447979)]

theorem excludes_1301 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%2602≠1301 := by
  intro h
  have hd : 2^1301+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=1301) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h18216252210539 : 18216252210539∈P := seed 18216252210539 prime_18216252210539 (by decide) (by decide) ((by decide +kernel : 18216252210539∣2^1301+1).trans hd)
  have h303604203509 : 303604203509∈P := step 303604203509 prime_303604203509 (by decide) (by decide) 18216252210539 h18216252210539 (by decide +kernel)
  have h5 : 5∈P := step 5 PrimeCert.prime_5 (by decide) (by decide) 18216252210539 h18216252210539 (by decide +kernel)
  exact (by decide : 303604203509≠18216252210539) (unique 5 PrimeCert.prime_5 (by decide) (by decide) 303604203509 h303604203509 18216252210539 h18216252210539 (by decide +kernel) (by decide +kernel))
theorem excludes_1303 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%2606≠1303 := by
  intro h
  have hd : 2^1303+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=1303) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h53204563686868873577 : 53204563686868873577∈P := seed 53204563686868873577 prime_53204563686868873577 (by decide) (by decide) ((by decide +kernel : 53204563686868873577∣2^1303+1).trans hd)
  have h3793 : 3793∈P := step 3793 prime_3793 (by decide) (by decide) 53204563686868873577 h53204563686868873577 (by decide +kernel)
  have h13 : 13∈P := step 13 PrimeCert.prime_13 (by decide) (by decide) 53204563686868873577 h53204563686868873577 (by decide +kernel)
  have h7 : 7∈P := step 7 PrimeCert.prime_7 (by decide) (by decide) 13 h13 (by decide +kernel)
  exact (by decide : 3793≠13) (unique 7 PrimeCert.prime_7 (by decide) (by decide) 3793 h3793 13 h13 (by decide +kernel) (by decide +kernel))
theorem excludes_1304 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%2608≠1304 := by
  intro h
  have hd : 2^1304+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=1304) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h866699144004607044391105873409 : 866699144004607044391105873409∈P := seed 866699144004607044391105873409 prime_866699144004607044391105873409 (by decide) (by decide) ((by decide +kernel : 866699144004607044391105873409∣2^1304+1).trans hd)
  have h41729 : 41729∈P := seed 41729 prime_41729 (by decide) (by decide) ((by decide +kernel : 41729∣2^1304+1).trans hd)
  have h5 : 5∈P := step 5 PrimeCert.prime_5 (by decide) (by decide) 41729 h41729 (by decide +kernel)
  exact (by decide : 866699144004607044391105873409≠41729) (unique 5 PrimeCert.prime_5 (by decide) (by decide) 866699144004607044391105873409 h866699144004607044391105873409 41729 h41729 (by decide +kernel) (by decide +kernel))
theorem excludes_1306 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%2612≠1306 := by
  intro h
  have hd : 2^1306+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=1306) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h26214220912037007616369852597 : 26214220912037007616369852597∈P := seed 26214220912037007616369852597 prime_26214220912037007616369852597 (by decide) (by decide) ((by decide +kernel : 26214220912037007616369852597∣2^1306+1).trans hd)
  have h2659 : 2659∈P := step 2659 PrimeCert.prime_2659 (by decide) (by decide) 26214220912037007616369852597 h26214220912037007616369852597 (by decide +kernel)
  have h5 : 5∈P := seed 5 PrimeCert.prime_5 (by decide) (by decide) ((by decide +kernel : 5∣2^1306+1).trans hd)
  exact dis 5 PrimeCert.prime_5 (by decide) (by decide) ((by decide +kernel : 5∣2^1306+1).trans hd) 2659 h2659 (by decide +kernel)
theorem excludes_1307 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%2614≠1307 := by
  intro h
  have hd : 2^1307+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=1307) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h23667487979 : 23667487979∈P := seed 23667487979 prime_23667487979 (by decide) (by decide) ((by decide +kernel : 23667487979∣2^1307+1).trans hd)
  have h505997209 : 505997209∈P := seed 505997209 prime_505997209 (by decide) (by decide) ((by decide +kernel : 505997209∣2^1307+1).trans hd)
  have h5 : 5∈P := step 5 PrimeCert.prime_5 (by decide) (by decide) 505997209 h505997209 (by decide +kernel)
  exact (by decide : 23667487979≠505997209) (unique 5 PrimeCert.prime_5 (by decide) (by decide) 23667487979 h23667487979 505997209 h505997209 (by decide +kernel) (by decide +kernel))
theorem excludes_1318 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%2636≠1318 := by
  intro h
  have hd : 2^1318+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=1318) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h381774141689 : 381774141689∈P := seed 381774141689 prime_381774141689 (by decide) (by decide) ((by decide +kernel : 381774141689∣2^1318+1).trans hd)
  have h5 : 5∈P := seed 5 PrimeCert.prime_5 (by decide) (by decide) ((by decide +kernel : 5∣2^1318+1).trans hd)
  exact dis 5 PrimeCert.prime_5 (by decide) (by decide) ((by decide +kernel : 5∣2^1318+1).trans hd) 381774141689 h381774141689 (by decide +kernel)
theorem excludes_1319 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%2638≠1319 := by
  intro h
  have hd : 2^1319+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=1319) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h11142913 : 11142913∈P := seed 11142913 prime_11142913 (by decide) (by decide) ((by decide +kernel : 11142913∣2^1319+1).trans hd)
  have h5571457 : 5571457∈P := step 5571457 prime_5571457 (by decide) (by decide) 11142913 h11142913 (by decide +kernel)
  have h33563 : 33563∈P := step 33563 prime_33563 (by decide) (by decide) 5571457 h5571457 (by decide +kernel)
  have h2797 : 2797∈P := step 2797 PrimeCert.prime_2797 (by decide) (by decide) 33563 h33563 (by decide +kernel)
  have h1399 : 1399∈P := step 1399 PrimeCert.prime_1399 (by decide) (by decide) 2797 h2797 (by decide +kernel)
  exact square 5 PrimeCert.prime_5 (by decide) (by decide) 1399 h1399 (by decide +kernel)
#print axioms excludes_1319
end Batch65
end Erdos1052.BinarySieve
