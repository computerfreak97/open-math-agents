import Temp1052BinarySmallPrimes
import OMAReductions.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1
/-! Exact binary congruence exclusions, with cube-root Pocklington certificates. -/
open OMA.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1
namespace Erdos1052.BinarySieve
set_option maxRecDepth 16000
set_option maxHeartbeats 4000000
set_option exponentiation.threshold 5000
namespace Batch19
theorem prime_3089 : Nat.Prime 3089 := prime_cert%
  [small {193},
   pock3 (3089, 3, 1, 0, 2 ^ 4 * 193)]

theorem prime_3821 : Nat.Prime 3821 := prime_cert%
  [small {3; 5},
   pock3 (3821, 3, 1, 3, 2 ^ 2 * 5)]

theorem prime_4729 : Nat.Prime 4729 := prime_cert%
  [small {3},
   pock3 (4729, 17, 1, <, 2 ^ 3 * 3)]

theorem prime_13499 : Nat.Prime 13499 := prime_cert%
  [small {3; 17},
   pock3 (13499, 6, 1, 3, 2 * 17)]

theorem prime_26399 : Nat.Prime 26399 := prime_cert%
  [small {67},
   pock3 (26399, 7, 1, 0, 2 * 67)]

theorem prime_43691 : Nat.Prime 43691 := prime_cert%
  [small {5; 17},
   pock3 (43691, 6, 1, 0, 2 * 5 * 17)]

theorem prime_158393 : Nat.Prime 158393 := prime_cert%
  [small {3; 13},
   pock3 (158393, 3, 1, 3, 2 ^ 3 * 13)]

theorem prime_194902553 : Nat.Prime 194902553 := prime_cert%
  [small {3; 13; 17},
   pock3 (194902553, 3, 1, 3, 2 ^ 3 * 13 * 17)]

theorem prime_1074456464321 : Nat.Prime 1074456464321 := prime_cert%
  [small {3; 5; 179},
   pock3 (1074456464321, 13, 1, 3, 2 ^ 6 * 5 * 179)]

theorem prime_93485380298571895397009 : Nat.Prime 93485380298571895397009 := prime_cert%
  [small {5; 7; 19; 43; 109; 211},
   pock3 (8741, 2, 1, 0, 2 ^ 2 * 5 * 19),
   pock3 (751727, 5, 1, 0, 2 * 43 * 8741),
   pock3 (168386849, 3, 1, 0, 2 ^ 5 * 7 * 751727),
   pock3 (93485380298571895397009, 3, 1, 0, 2 ^ 4 * 7 * 109 * 211 * 168386849)]

theorem prime_5609122817914313723820539 : Nat.Prime 5609122817914313723820539 := prime_cert%
  [small {3; 7; 19; 37; 383},
   pock3 (91870409, 3, 1, 3, 2 ^ 3 * 7 * 37),
   pock3 (5609122817914313723820539, 6, 1, 3, 2 * 19 * 383 * 91870409)]

theorem prime_1008116715344410461444141839610180239223178503751442552629 : Nat.Prime 1008116715344410461444141839610180239223178503751442552629 := prime_cert%
  [small {3; 7; 29; 31; 71; 199; 281; 631; 1103},
   pock3 (15073, 5, 1, 0, 2 ^ 5 * 3),
   pock3 (60293, 2, 1, 0, 2 ^ 2 * 15073),
   pock3 (1802897, 3, 1, 0, 2 ^ 4 * 281),
   pock3 (230959, 6, 1, 0, 2 * 3 ^ 3 * 7),
   pock3 (6466853, 2, 1, 0, 2 ^ 2 * 7 * 230959),
   pock3 (4258477, 13, 1, 3, 2 ^ 2 * 3 ^ 2 * 29),
   pock3 (17033909, 2, 1, 0, 2 ^ 2 * 4258477),
   pock3 (33863411093, 2, 1, 0, 2 ^ 2 * 7 * 71 * 17033909),
   pock3 (44090161243087, 3, 1, 0, 2 * 3 * 7 * 31 * 33863411093),
   pock3 (2051578171773176819980341786115542776977, 5, 1, 0, 2 ^ 4 * 3 * 1103 * 6466853 * 44090161243087),
   pock3 (1008116715344410461444141839610180239223178503751442552629, 6, 1, 0, 2 ^ 2 * 3 ^ 2 * 199 * 631 * 60293 * 1802897 * 2051578171773176819980341786115542776977)]

theorem prime_104172271624747746548384503060864377451510556358244794631358260793846207851 : Nat.Prime 104172271624747746548384503060864377451510556358244794631358260793846207851 := prime_cert%
  [small {3; 5; 13; 19; 23; 29; 37; 389; 1109},
   pock3 (54217, 5, 1, 0, 2 ^ 3 * 3 ^ 3),
   pock3 (123212705920819, 2, 1, 13, 2 * 3 * 54217),
   pock3 (2217828706574743, 6, 1, 0, 2 * 3 ^ 2 * 123212705920819),
   pock3 (277427, 2, 1, 0, 2 * 23 * 37),
   pock3 (1664563, 3, 1, 0, 2 * 3 * 277427),
   pock3 (85993956971263322921, 3, 1, 0, 2 ^ 3 * 5 * 1109 * 1664563),
   pock3 (104172271624747746548384503060864377451510556358244794631358260793846207851, 3, 1, 0, 2 * 3 ^ 3 * 5 ^ 2 * 19 * 29 * 389 * 2217828706574743 * 85993956971263322921)]

theorem prime_1453877963178138896046426642058339479766721357185952218845250161520480654019427312503941108372323925802584001 : Nat.Prime 1453877963178138896046426642058339479766721357185952218845250161520480654019427312503941108372323925802584001 := prime_cert%
  [small {3; 5; 7; 11; 13; 29; 67; 73; 97; 173; 557; 1381; 2753},
   pock3 (33037, 2, 1, 0, 2 ^ 2 * 3 * 2753),
   pock3 (34993397813102657363, 2, 1, 0, 2 * 7 * 73 * 557 * 33037),
   pock3 (12248783, 5, 1, 3, 2 * 7 * 13 ^ 2),
   pock3 (426673421, 2, 1, 3, 2 ^ 2 * 5 * 67),
   pock3 (258697207, 5, 1, 0, 2 * 3 ^ 3 * 1381),
   pock3 (302158337777, 3, 1, 0, 2 ^ 4 * 73 * 258697207),
   pock3 (105151101546397, 2, 1, 0, 2 ^ 2 * 3 * 29 * 302158337777),
   pock3 (14189089642670811181, 2, 1, 0, 2 ^ 2 * 3 * 5 * 13 * 173 * 105151101546397),
   pock3 (48432859349712180667538561609, 3, 1, 0, 2 ^ 3 * 426673421 * 14189089642670811181),
   pock3 (39154076560113610487929349028530941903, 5, 1, 0, 2 * 3 * 11 * 12248783 * 48432859349712180667538561609),
   pock3 (1453877963178138896046426642058339479766721357185952218845250161520480654019427312503941108372323925802584001, 15, 1, 0, 2 ^ 6 * 5 ^ 3 * 97 * 34993397813102657363 * 39154076560113610487929349028530941903)]

theorem excludes_382 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%764≠382 := by
  intro h
  have hd : 2^382+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=382) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h3821 : 3821∈P := seed 3821 prime_3821 (by decide) (by decide) ((by decide +kernel : 3821∣2^382+1).trans hd)
  exact square 7 PrimeCert.prime_7 (by decide) (by decide) 3821 h3821 (by decide +kernel)
theorem excludes_383 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%766≠383 := by
  intro h
  have hd : 2^383+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=383) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h5609122817914313723820539 : 5609122817914313723820539∈P := seed 5609122817914313723820539 prime_5609122817914313723820539 (by decide) (by decide) ((by decide +kernel : 5609122817914313723820539∣2^383+1).trans hd)
  have h93485380298571895397009 : 93485380298571895397009∈P := step 93485380298571895397009 prime_93485380298571895397009 (by decide) (by decide) 5609122817914313723820539 h5609122817914313723820539 (by decide +kernel)
  have h5 : 5∈P := step 5 PrimeCert.prime_5 (by decide) (by decide) 5609122817914313723820539 h5609122817914313723820539 (by decide +kernel)
  exact (by decide : 93485380298571895397009≠5609122817914313723820539) (unique 5 PrimeCert.prime_5 (by decide) (by decide) 93485380298571895397009 h93485380298571895397009 5609122817914313723820539 h5609122817914313723820539 (by decide +kernel) (by decide +kernel))
theorem excludes_386 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%772≠386 := by
  intro h
  have hd : 2^386+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=386) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h3089 : 3089∈P := seed 3089 prime_3089 (by decide) (by decide) ((by decide +kernel : 3089∣2^386+1).trans hd)
  have h5 : 5∈P := seed 5 PrimeCert.prime_5 (by decide) (by decide) ((by decide +kernel : 5∣2^386+1).trans hd)
  exact dis 5 PrimeCert.prime_5 (by decide) (by decide) ((by decide +kernel : 5∣2^386+1).trans hd) 3089 h3089 (by decide +kernel)
theorem excludes_388 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%776≠388 := by
  intro h
  have hd : 2^388+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=388) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h1453877963178138896046426642058339479766721357185952218845250161520480654019427312503941108372323925802584001 : 1453877963178138896046426642058339479766721357185952218845250161520480654019427312503941108372323925802584001∈P := seed 1453877963178138896046426642058339479766721357185952218845250161520480654019427312503941108372323925802584001 prime_1453877963178138896046426642058339479766721357185952218845250161520480654019427312503941108372323925802584001 (by decide) (by decide) ((by decide +kernel : 1453877963178138896046426642058339479766721357185952218845250161520480654019427312503941108372323925802584001∣2^388+1).trans hd)
  have h158393 : 158393∈P := step 158393 prime_158393 (by decide) (by decide) 1453877963178138896046426642058339479766721357185952218845250161520480654019427312503941108372323925802584001 h1453877963178138896046426642058339479766721357185952218845250161520480654019427312503941108372323925802584001 (by decide +kernel)
  have h26399 : 26399∈P := step 26399 prime_26399 (by decide) (by decide) 158393 h158393 (by decide +kernel)
  exact square 5 PrimeCert.prime_5 (by decide) (by decide) 26399 h26399 (by decide +kernel)
theorem excludes_389 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%778≠389 := by
  intro h
  have hd : 2^389+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=389) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h104172271624747746548384503060864377451510556358244794631358260793846207851 : 104172271624747746548384503060864377451510556358244794631358260793846207851∈P := seed 104172271624747746548384503060864377451510556358244794631358260793846207851 prime_104172271624747746548384503060864377451510556358244794631358260793846207851 (by decide) (by decide) ((by decide +kernel : 104172271624747746548384503060864377451510556358244794631358260793846207851∣2^389+1).trans hd)
  have h1074456464321 : 1074456464321∈P := seed 1074456464321 prime_1074456464321 (by decide) (by decide) ((by decide +kernel : 1074456464321∣2^389+1).trans hd)
  have h1019 : 1019∈P := step 1019 PrimeCert.prime_1019 (by decide) (by decide) 1074456464321 h1074456464321 (by decide +kernel)
  have h17 : 17∈P := step 17 PrimeCert.prime_17 (by decide) (by decide) 104172271624747746548384503060864377451510556358244794631358260793846207851 h104172271624747746548384503060864377451510556358244794631358260793846207851 (by decide +kernel)
  exact (by decide : 1019≠104172271624747746548384503060864377451510556358244794631358260793846207851) (unique 17 PrimeCert.prime_17 (by decide) (by decide) 1019 h1019 104172271624747746548384503060864377451510556358244794631358260793846207851 h104172271624747746548384503060864377451510556358244794631358260793846207851 (by decide +kernel) (by decide +kernel))
theorem excludes_391 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%782≠391 := by
  intro h
  have hd : 2^391+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=391) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h194902553 : 194902553∈P := seed 194902553 prime_194902553 (by decide) (by decide) ((by decide +kernel : 194902553∣2^391+1).trans hd)
  have h43691 : 43691∈P := seed 43691 prime_43691 (by decide) (by decide) ((by decide +kernel : 43691∣2^391+1).trans hd)
  have h11 : 11∈P := step 11 PrimeCert.prime_11 (by decide) (by decide) 43691 h43691 (by decide +kernel)
  exact (by decide : 194902553≠43691) (unique 11 PrimeCert.prime_11 (by decide) (by decide) 194902553 h194902553 43691 h43691 (by decide +kernel) (by decide +kernel))
theorem excludes_394 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%788≠394 := by
  intro h
  have hd : 2^394+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=394) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h4729 : 4729∈P := seed 4729 prime_4729 (by decide) (by decide) ((by decide +kernel : 4729∣2^394+1).trans hd)
  have h5 : 5∈P := seed 5 PrimeCert.prime_5 (by decide) (by decide) ((by decide +kernel : 5∣2^394+1).trans hd)
  exact dis 5 PrimeCert.prime_5 (by decide) (by decide) ((by decide +kernel : 5∣2^394+1).trans hd) 4729 h4729 (by decide +kernel)
theorem excludes_397 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%794≠397 := by
  intro h
  have hd : 2^397+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=397) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h13499 : 13499∈P := seed 13499 prime_13499 (by decide) (by decide) ((by decide +kernel : 13499∣2^397+1).trans hd)
  exact square 5 PrimeCert.prime_5 (by decide) (by decide) 13499 h13499 (by decide +kernel)
theorem excludes_398 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%796≠398 := by
  intro h
  have hd : 2^398+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=398) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h1008116715344410461444141839610180239223178503751442552629 : 1008116715344410461444141839610180239223178503751442552629∈P := seed 1008116715344410461444141839610180239223178503751442552629 prime_1008116715344410461444141839610180239223178503751442552629 (by decide) (by decide) ((by decide +kernel : 1008116715344410461444141839610180239223178503751442552629∣2^398+1).trans hd)
  have h5 : 5∈P := seed 5 PrimeCert.prime_5 (by decide) (by decide) ((by decide +kernel : 5∣2^398+1).trans hd)
  exact dis 5 PrimeCert.prime_5 (by decide) (by decide) ((by decide +kernel : 5∣2^398+1).trans hd) 1008116715344410461444141839610180239223178503751442552629 h1008116715344410461444141839610180239223178503751442552629 (by decide +kernel)
#print axioms excludes_398
end Batch19
end Erdos1052.BinarySieve
