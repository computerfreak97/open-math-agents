import Temp1052BinarySmallPrimes
import OMAReductions.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1
/-! Exact binary congruence exclusions, with cube-root Pocklington certificates. -/
open OMA.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1
namespace Erdos1052.BinarySieve
set_option maxRecDepth 16000
set_option maxHeartbeats 4000000
set_option exponentiation.threshold 5000
namespace Batch38
theorem prime_4597 : Nat.Prime 4597 := prime_cert%
  [small {3; 383},
   pock3 (4597, 5, 1, 0, 2 ^ 2 * 3 * 383)]

theorem prime_51349 : Nat.Prime 51349 := prime_cert%
  [small {3; 11},
   pock3 (51349, 10, 1, 3, 2 ^ 2 * 3 * 11)]

theorem prime_782209 : Nat.Prime 782209 := prime_cert%
  [small {3},
   pock3 (782209, 11, 1, 0, 2 ^ 7 * 3 ^ 2)]

theorem prime_77836643 : Nat.Prime 77836643 := prime_cert%
  [small {3; 13; 17},
   pock3 (77836643, 5, 1, 3, 2 * 13 * 17)]

theorem prime_827467009 : Nat.Prime 827467009 := prime_cert%
  [small {3; 191},
   pock3 (827467009, 7, 1, 0, 2 ^ 8 * 3 * 191)]

theorem prime_89692648667 : Nat.Prime 89692648667 := prime_cert%
  [small {3; 7; 29; 59},
   pock3 (32217187, 5, 1, 7, 2 * 3 * 59),
   pock3 (1546424977, 5, 1, 0, 2 ^ 4 * 3 * 32217187),
   pock3 (89692648667, 2, 1, 0, 2 * 29 * 1546424977)]

theorem prime_2125457487809 : Nat.Prime 2125457487809 := prime_cert%
  [small {3; 31; 97},
   pock3 (2125457487809, 3, 1, 3, 2 ^ 6 * 31 * 97)]

theorem prime_9401836358059 : Nat.Prime 9401836358059 := prime_cert%
  [small {3; 5; 769},
   pock3 (4519, 3, 1, 5, 2 * 3 ^ 2),
   pock3 (9401836358059, 3, 1, 0, 2 * 3 * 769 * 4519)]

theorem prime_701037741981271 : Nat.Prime 701037741981271 := prime_cert%
  [small {3; 5; 19; 43},
   pock3 (6803, 2, 1, 3, 2 * 19),
   pock3 (701037741981271, 12, 1, 3, 2 * 3 * 5 * 43 * 6803)]

theorem prime_43464340002838801 : Nat.Prime 43464340002838801 := prime_cert%
  [small {3; 5; 193; 401},
   pock3 (43464340002838801, 13, 1, 5, 2 ^ 4 * 3 * 5 ^ 2 * 193 * 401)]

theorem prime_1485778288798957523 : Nat.Prime 1485778288798957523 := prime_cert%
  [small {3; 5; 11; 761},
   pock3 (55051, 2, 1, 3, 2 * 3 * 5 ^ 2),
   pock3 (1485778288798957523, 5, 1, 11, 2 * 761 * 55051)]

theorem prime_2538339936536604447360059055582770122867728259 : Nat.Prime 2538339936536604447360059055582770122867728259 := prime_cert%
  [small {3; 5; 11; 13; 79; 83; 479},
   pock3 (3833, 3, 1, 0, 2 ^ 3 * 479),
   pock3 (107951, 7, 1, 5, 2 * 5 ^ 2),
   pock3 (2538339936536604447360059055582770122867728259, 10, 1, 5, 2 * 3 * 11 * 13 * 79 * 83 * 3833 * 107951)]

theorem prime_1737639742639254060437861521344464381695829802369522859 : Nat.Prime 1737639742639254060437861521344464381695829802369522859 := prime_cert%
  [small {3; 5; 7; 17; 29; 31; 773},
   pock3 (3821, 3, 1, 3, 2 ^ 2 * 5),
   pock3 (272477, 2, 1, 3, 2 ^ 2 * 17),
   pock3 (4904587, 5, 1, 0, 2 * 3 ^ 2 * 272477),
   pock3 (30053630080068073, 5, 1, 0, 2 ^ 3 * 3 * 31 * 4904587),
   pock3 (3268366153064254654894237257687706370982278063, 7, 1, 3, 2 * 7 ^ 2 * 29 ^ 2 * 30053630080068073),
   pock3 (374652812125755511090526416848741781305698534361691, 2, 1, 0, 2 * 3 * 5 * 3821 * 3268366153064254654894237257687706370982278063),
   pock3 (1737639742639254060437861521344464381695829802369522859, 3, 1, 0, 2 * 3 * 773 * 374652812125755511090526416848741781305698534361691)]

theorem excludes_761 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%1522≠761 := by
  intro h
  have hd : 2^761+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=761) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h1485778288798957523 : 1485778288798957523∈P := seed 1485778288798957523 prime_1485778288798957523 (by decide) (by decide) ((by decide +kernel : 1485778288798957523∣2^761+1).trans hd)
  exact square 7 PrimeCert.prime_7 (by decide) (by decide) 1485778288798957523 h1485778288798957523 (by decide +kernel)
theorem excludes_764 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%1528≠764 := by
  intro h
  have hd : 2^764+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=764) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h827467009 : 827467009∈P := seed 827467009 prime_827467009 (by decide) (by decide) ((by decide +kernel : 827467009∣2^764+1).trans hd)
  have h17 : 17∈P := seed 17 PrimeCert.prime_17 (by decide) (by decide) ((by decide +kernel : 17∣2^764+1).trans hd)
  exact dis 17 PrimeCert.prime_17 (by decide) (by decide) ((by decide +kernel : 17∣2^764+1).trans hd) 827467009 h827467009 (by decide +kernel)
theorem excludes_766 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%1532≠766 := by
  intro h
  have hd : 2^766+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=766) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h4597 : 4597∈P := seed 4597 prime_4597 (by decide) (by decide) ((by decide +kernel : 4597∣2^766+1).trans hd)
  exact square 11 PrimeCert.prime_11 (by decide) (by decide) 4597 h4597 (by decide +kernel)
theorem excludes_769 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%1538≠769 := by
  intro h
  have hd : 2^769+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=769) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h9401836358059 : 9401836358059∈P := seed 9401836358059 prime_9401836358059 (by decide) (by decide) ((by decide +kernel : 9401836358059∣2^769+1).trans hd)
  have h77836643 : 77836643∈P := seed 77836643 prime_77836643 (by decide) (by decide) ((by decide +kernel : 77836643∣2^769+1).trans hd)
  have h2879 : 2879∈P := step 2879 PrimeCert.prime_2879 (by decide) (by decide) 77836643 h77836643 (by decide +kernel)
  have h5 : 5∈P := step 5 PrimeCert.prime_5 (by decide) (by decide) 9401836358059 h9401836358059 (by decide +kernel)
  exact (by decide : 2879≠9401836358059) (unique 5 PrimeCert.prime_5 (by decide) (by decide) 2879 h2879 9401836358059 h9401836358059 (by decide +kernel) (by decide +kernel))
theorem excludes_772 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%1544≠772 := by
  intro h
  have hd : 2^772+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=772) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h43464340002838801 : 43464340002838801∈P := seed 43464340002838801 prime_43464340002838801 (by decide) (by decide) ((by decide +kernel : 43464340002838801∣2^772+1).trans hd)
  have h701037741981271 : 701037741981271∈P := step 701037741981271 prime_701037741981271 (by decide) (by decide) 43464340002838801 h43464340002838801 (by decide +kernel)
  have h89692648667 : 89692648667∈P := step 89692648667 prime_89692648667 (by decide) (by decide) 701037741981271 h701037741981271 (by decide +kernel)
  have h977 : 977∈P := step 977 PrimeCert.prime_977 (by decide) (by decide) 701037741981271 h701037741981271 (by decide +kernel)
  have h163 : 163∈P := step 163 PrimeCert.prime_163 (by decide) (by decide) 977 h977 (by decide +kernel)
  have h41 : 41∈P := step 41 PrimeCert.prime_41 (by decide) (by decide) 163 h163 (by decide +kernel)
  have h7 : 7∈P := step 7 PrimeCert.prime_7 (by decide) (by decide) 89692648667 h89692648667 (by decide +kernel)
  exact (by decide : 41≠89692648667) (unique 7 PrimeCert.prime_7 (by decide) (by decide) 41 h41 89692648667 h89692648667 (by decide +kernel) (by decide +kernel))
theorem excludes_773 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%1546≠773 := by
  intro h
  have hd : 2^773+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=773) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h1737639742639254060437861521344464381695829802369522859 : 1737639742639254060437861521344464381695829802369522859∈P := seed 1737639742639254060437861521344464381695829802369522859 prime_1737639742639254060437861521344464381695829802369522859 (by decide) (by decide) ((by decide +kernel : 1737639742639254060437861521344464381695829802369522859∣2^773+1).trans hd)
  have h2538339936536604447360059055582770122867728259 : 2538339936536604447360059055582770122867728259∈P := step 2538339936536604447360059055582770122867728259 prime_2538339936536604447360059055582770122867728259 (by decide) (by decide) 1737639742639254060437861521344464381695829802369522859 h1737639742639254060437861521344464381695829802369522859 (by decide +kernel)
  have h5 : 5∈P := step 5 PrimeCert.prime_5 (by decide) (by decide) 1737639742639254060437861521344464381695829802369522859 h1737639742639254060437861521344464381695829802369522859 (by decide +kernel)
  exact (by decide : 2538339936536604447360059055582770122867728259≠1737639742639254060437861521344464381695829802369522859) (unique 5 PrimeCert.prime_5 (by decide) (by decide) 2538339936536604447360059055582770122867728259 h2538339936536604447360059055582770122867728259 1737639742639254060437861521344464381695829802369522859 h1737639742639254060437861521344464381695829802369522859 (by decide +kernel) (by decide +kernel))
theorem excludes_776 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%1552≠776 := by
  intro h
  have hd : 2^776+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=776) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h2125457487809 : 2125457487809∈P := seed 2125457487809 prime_2125457487809 (by decide) (by decide) ((by decide +kernel : 2125457487809∣2^776+1).trans hd)
  have h782209 : 782209∈P := seed 782209 prime_782209 (by decide) (by decide) ((by decide +kernel : 782209∣2^776+1).trans hd)
  have h5 : 5∈P := step 5 PrimeCert.prime_5 (by decide) (by decide) 782209 h782209 (by decide +kernel)
  exact (by decide : 2125457487809≠782209) (unique 5 PrimeCert.prime_5 (by decide) (by decide) 2125457487809 h2125457487809 782209 h782209 (by decide +kernel) (by decide +kernel))
theorem excludes_778 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%1556≠778 := by
  intro h
  have hd : 2^778+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=778) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h51349 : 51349∈P := seed 51349 prime_51349 (by decide) (by decide) ((by decide +kernel : 51349∣2^778+1).trans hd)
  exact square 5 PrimeCert.prime_5 (by decide) (by decide) 51349 h51349 (by decide +kernel)
#print axioms excludes_778
end Batch38
end Erdos1052.BinarySieve
