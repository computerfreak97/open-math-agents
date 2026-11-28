import Temp1052BinarySmallPrimes
import OMAReductions.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1
/-! Exact binary congruence exclusions, with cube-root Pocklington certificates. -/
open OMA.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1
namespace Erdos1052.BinarySieve
set_option maxRecDepth 16000
set_option maxHeartbeats 4000000
set_option exponentiation.threshold 5000
namespace Batch71
theorem prime_8629 : Nat.Prime 8629 := prime_cert%
  [small {3; 719},
   pock3 (8629, 6, 1, 0, 2 ^ 2 * 3 * 719)]

theorem prime_26393 : Nat.Prime 26393 := prime_cert%
  [small {3; 17},
   pock3 (3299, 2, 1, 3, 2 * 17),
   pock3 (26393, 3, 1, 0, 2 ^ 3 * 3299)]

theorem prime_158357 : Nat.Prime 158357 := prime_cert%
  [small {11; 59},
   pock3 (158357, 2, 1, 0, 2 ^ 2 * 11 * 59)]

theorem prime_693523 : Nat.Prime 693523 := prime_cert%
  [small {3},
   pock3 (693523, 3, 1, 3, 2 * 3 ^ 5)]

theorem prime_5628089 : Nat.Prime 5628089 := prime_cert%
  [small {17; 29},
   pock3 (5628089, 3, 1, 0, 2 ^ 3 * 17 * 29)]

theorem prime_5640881 : Nat.Prime 5640881 := prime_cert%
  [small {5; 7},
   pock3 (5640881, 15, 1, 0, 2 ^ 4 * 5 * 7 ^ 2)]

theorem prime_3152147041 : Nat.Prime 3152147041 := prime_cert%
  [small {3; 5; 7},
   pock3 (3152147041, 11, 1, 7, 2 ^ 5 * 3 ^ 2 * 5 * 7)]

theorem prime_16986794977 : Nat.Prime 16986794977 := prime_cert%
  [small {3; 5; 181},
   pock3 (16986794977, 5, 1, 5, 2 ^ 5 * 3 ^ 2 * 181)]

theorem prime_1548733385688649 : Nat.Prime 1548733385688649 := prime_cert%
  [small {3; 5; 23; 1429},
   pock3 (1548733385688649, 17, 1, 5, 2 ^ 3 * 3 * 23 * 1429)]

theorem prime_577678113814125809 : Nat.Prime 577678113814125809 := prime_cert%
  [small {3; 11; 1423},
   pock3 (577678113814125809, 3, 1, 3, 2 ^ 4 * 11 ^ 2 * 1423)]

theorem prime_73464178473865711374011713 : Nat.Prime 73464178473865711374011713 := prime_cert%
  [small {3; 5; 17; 53; 89},
   pock3 (7243, 2, 1, 0, 2 * 3 * 17),
   pock3 (477685305307595397511, 3, 1, 5, 2 * 3 ^ 2 * 5 * 17 * 53 * 7243),
   pock3 (73464178473865711374011713, 5, 1, 0, 2 ^ 6 * 3 ^ 3 * 89 * 477685305307595397511)]

theorem prime_8785395480624879362557878359873 : Nat.Prime 8785395480624879362557878359873 := prime_cert%
  [small {3; 5; 7; 13; 29; 61; 359},
   pock3 (37734971, 6, 1, 3, 2 * 5 * 7 * 13),
   pock3 (75469943, 5, 1, 0, 2 * 37734971),
   pock3 (13185266005644389591774743, 3, 1, 3, 2 * 3 ^ 2 * 7 * 61 * 75469943),
   pock3 (8785395480624879362557878359873, 3, 1, 0, 2 ^ 6 * 29 * 359 * 13185266005644389591774743)]

theorem excludes_1423 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%2846≠1423 := by
  intro h
  have hd : 2^1423+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=1423) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h577678113814125809 : 577678113814125809∈P := seed 577678113814125809 prime_577678113814125809 (by decide) (by decide) ((by decide +kernel : 577678113814125809∣2^1423+1).trans hd)
  have h16986794977 : 16986794977∈P := seed 16986794977 prime_16986794977 (by decide) (by decide) ((by decide +kernel : 16986794977∣2^1423+1).trans hd)
  have h2579 : 2579∈P := step 2579 PrimeCert.prime_2579 (by decide) (by decide) 16986794977 h16986794977 (by decide +kernel)
  have h5 : 5∈P := step 5 PrimeCert.prime_5 (by decide) (by decide) 577678113814125809 h577678113814125809 (by decide +kernel)
  exact (by decide : 2579≠577678113814125809) (unique 5 PrimeCert.prime_5 (by decide) (by decide) 2579 h2579 577678113814125809 h577678113814125809 (by decide +kernel) (by decide +kernel))
theorem excludes_1424 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%2848≠1424 := by
  intro h
  have hd : 2^1424+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=1424) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h73464178473865711374011713 : 73464178473865711374011713∈P := seed 73464178473865711374011713 prime_73464178473865711374011713 (by decide) (by decide) ((by decide +kernel : 73464178473865711374011713∣2^1424+1).trans hd)
  have h179 : 179∈P := step 179 PrimeCert.prime_179 (by decide) (by decide) 73464178473865711374011713 h73464178473865711374011713 (by decide +kernel)
  have h29 : 29∈P := step 29 PrimeCert.prime_29 (by decide) (by decide) 73464178473865711374011713 h73464178473865711374011713 (by decide +kernel)
  have h5 : 5∈P := step 5 PrimeCert.prime_5 (by decide) (by decide) 29 h29 (by decide +kernel)
  exact (by decide : 179≠29) (unique 5 PrimeCert.prime_5 (by decide) (by decide) 179 h179 29 h29 (by decide +kernel) (by decide +kernel))
theorem excludes_1427 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%2854≠1427 := by
  intro h
  have hd : 2^1427+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=1427) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h5628089 : 5628089∈P := seed 5628089 prime_5628089 (by decide) (by decide) ((by decide +kernel : 5628089∣2^1427+1).trans hd)
  have h693523 : 693523∈P := seed 693523 prime_693523 (by decide) (by decide) ((by decide +kernel : 693523∣2^1427+1).trans hd)
  have h13 : 13∈P := step 13 PrimeCert.prime_13 (by decide) (by decide) 693523 h693523 (by decide +kernel)
  exact (by decide : 5628089≠693523) (unique 13 PrimeCert.prime_13 (by decide) (by decide) 5628089 h5628089 693523 h693523 (by decide +kernel) (by decide +kernel))
theorem excludes_1429 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%2858≠1429 := by
  intro h
  have hd : 2^1429+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=1429) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h1548733385688649 : 1548733385688649∈P := seed 1548733385688649 prime_1548733385688649 (by decide) (by decide) ((by decide +kernel : 1548733385688649∣2^1429+1).trans hd)
  exact square 5 PrimeCert.prime_5 (by decide) (by decide) 1548733385688649 h1548733385688649 (by decide +kernel)
theorem excludes_1432 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%2864≠1432 := by
  intro h
  have hd : 2^1432+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=1432) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h3152147041 : 3152147041∈P := seed 3152147041 prime_3152147041 (by decide) (by decide) ((by decide +kernel : 3152147041∣2^1432+1).trans hd)
  exact square 11 PrimeCert.prime_11 (by decide) (by decide) 3152147041 h3152147041 (by decide +kernel)
theorem excludes_1436 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%2872≠1436 := by
  intro h
  have hd : 2^1436+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=1436) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h8785395480624879362557878359873 : 8785395480624879362557878359873∈P := seed 8785395480624879362557878359873 prime_8785395480624879362557878359873 (by decide) (by decide) ((by decide +kernel : 8785395480624879362557878359873∣2^1436+1).trans hd)
  have h158357 : 158357∈P := step 158357 prime_158357 (by decide) (by decide) 8785395480624879362557878359873 h8785395480624879362557878359873 (by decide +kernel)
  have h26393 : 26393∈P := step 26393 prime_26393 (by decide) (by decide) 158357 h158357 (by decide +kernel)
  have h83 : 83∈P := step 83 PrimeCert.prime_83 (by decide) (by decide) 8785395480624879362557878359873 h8785395480624879362557878359873 (by decide +kernel)
  exact (by decide : 26393≠8785395480624879362557878359873) (unique 83 PrimeCert.prime_83 (by decide) (by decide) 26393 h26393 8785395480624879362557878359873 h8785395480624879362557878359873 (by decide +kernel) (by decide +kernel))
theorem excludes_1438 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%2876≠1438 := by
  intro h
  have hd : 2^1438+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=1438) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h8629 : 8629∈P := seed 8629 prime_8629 (by decide) (by decide) ((by decide +kernel : 8629∣2^1438+1).trans hd)
  have h5 : 5∈P := seed 5 PrimeCert.prime_5 (by decide) (by decide) ((by decide +kernel : 5∣2^1438+1).trans hd)
  exact dis 5 PrimeCert.prime_5 (by decide) (by decide) ((by decide +kernel : 5∣2^1438+1).trans hd) 8629 h8629 (by decide +kernel)
theorem excludes_1439 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%2878≠1439 := by
  intro h
  have hd : 2^1439+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=1439) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h5640881 : 5640881∈P := seed 5640881 prime_5640881 (by decide) (by decide) ((by decide +kernel : 5640881∣2^1439+1).trans hd)
  exact square 13 PrimeCert.prime_13 (by decide) (by decide) 5640881 h5640881 (by decide +kernel)
#print axioms excludes_1439
end Batch71
end Erdos1052.BinarySieve
