import Temp1052BinarySmallPrimes
import OMAReductions.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1
/-! Exact binary congruence exclusions, with cube-root Pocklington certificates. -/
open OMA.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1
namespace Erdos1052.BinarySieve
set_option maxRecDepth 16000
set_option maxHeartbeats 4000000
set_option exponentiation.threshold 5000
namespace Batch56
theorem prime_3863 : Nat.Prime 3863 := prime_cert%
  [small {1931},
   pock3 (3863, 5, 1, 0, 2 * 1931)]

theorem prime_15451 : Nat.Prime 15451 := prime_cert%
  [small {3; 5},
   pock3 (15451, 3, 1, 0, 2 * 3 * 5 ^ 2)]

theorem prime_16421 : Nat.Prime 16421 := prime_cert%
  [small {5; 821},
   pock3 (16421, 2, 1, 0, 2 ^ 2 * 5 * 821)]

theorem prime_16427 : Nat.Prime 16427 := prime_cert%
  [small {3; 43},
   pock3 (16427, 2, 1, 3, 2 * 43)]

theorem prime_51797 : Nat.Prime 51797 := prime_cert%
  [small {5; 23},
   pock3 (51797, 3, 1, 5, 2 ^ 2 * 23)]

theorem prime_257189 : Nat.Prime 257189 := prime_cert%
  [small {113},
   pock3 (257189, 3, 1, 0, 2 ^ 2 * 113)]

theorem prime_205107521 : Nat.Prime 205107521 := prime_cert%
  [small {5; 281},
   pock3 (205107521, 3, 1, 0, 2 ^ 6 * 5 * 281)]

theorem prime_5297035427 : Nat.Prime 5297035427 := prime_cert%
  [small {5; 29; 41},
   pock3 (5297035427, 5, 1, 5, 2 * 29 * 41)]

theorem prime_9193827943 : Nat.Prime 9193827943 := prime_cert%
  [small {3; 13; 127},
   pock3 (9193827943, 3, 1, 0, 2 * 3 ^ 3 * 13 * 127)]

theorem prime_275814838289 : Nat.Prime 275814838289 := prime_cert%
  [small {11; 31; 73},
   pock3 (275814838289, 3, 1, 0, 2 ^ 4 * 11 * 31 * 73)]

theorem prime_362073730366785443780868881 : Nat.Prime 362073730366785443780868881 := prime_cert%
  [small {5; 179; 283; 991; 2503},
   pock3 (6389395099851652289, 3, 1, 5, 2 ^ 6 * 179 * 991),
   pock3 (362073730366785443780868881, 3, 1, 0, 2 ^ 4 * 5 * 283 * 2503 * 6389395099851652289)]

theorem prime_9168689293924594269435012699390053650369 : Nat.Prime 9168689293924594269435012699390053650369 := prime_cert%
  [small {3; 11; 71; 97; 149; 163},
   pock3 (6359609, 3, 1, 3, 2 ^ 3 * 163),
   pock3 (224195258556450368481881179073504833, 7, 1, 11, 2 ^ 6 * 3 * 97 * 149 * 6359609),
   pock3 (9168689293924594269435012699390053650369, 29, 1, 0, 2 ^ 6 * 3 ^ 2 * 71 * 224195258556450368481881179073504833)]

theorem prime_890145037302811944817910741079805839162638156924653187138276348609 : Nat.Prime 890145037302811944817910741079805839162638156924653187138276348609 := prime_cert%
  [small {3; 7; 19; 71; 101},
   pock3 (41419009, 17, 1, 19, 2 ^ 8 * 3 ^ 2),
   pock3 (497028109, 2, 1, 0, 2 ^ 2 * 3 * 41419009),
   pock3 (3109, 6, 1, 0, 2 ^ 2 * 3 * 7),
   pock3 (3187, 2, 1, 0, 2 * 3 ^ 3),
   pock3 (135232764747014386729, 11, 1, 19, 2 ^ 3 * 3 ^ 2 * 3109 * 3187),
   pock3 (890145037302811944817910741079805839162638156924653187138276348609, 3, 1, 0, 2 ^ 6 * 7 ^ 2 * 71 * 101 * 497028109 * 135232764747014386729)]

theorem prime_26664334916566271989490176818526188623612993733773073764132624439822811 : Nat.Prime 26664334916566271989490176818526188623612993733773073764132624439822811 := prime_cert%
  [small {3; 5; 7; 17; 31; 53; 647; 1123},
   pock3 (33797, 3, 1, 0, 2 ^ 2 * 7 * 17),
   pock3 (6398267, 2, 1, 3, 2 * 7 * 53),
   pock3 (67404461, 2, 1, 0, 2 ^ 2 * 5 * 647),
   pock3 (26664334916566271989490176818526188623612993733773073764132624439822811, 7, 1, 3, 2 * 3 * 5 * 31 * 53 * 1123 * 33797 * 6398267 * 67404461)]

theorem prime_54227770872430391138371561312089220000750314491426484699564723693727971957470679197877961 : Nat.Prime 54227770872430391138371561312089220000750314491426484699564723693727971957470679197877961 := prime_cert%
  [small {3; 5; 7; 19; 37; 43; 47; 67; 83; 107; 1129},
   pock3 (14657548861603093, 2, 1, 7, 2 ^ 2 * 3 * 37 * 47 * 67),
   pock3 (15723223, 3, 1, 0, 2 * 3 * 19 * 107),
   pock3 (182857507661493123993741673507, 2, 1, 3, 2 * 3 * 83 * 15723223),
   pock3 (54227770872430391138371561312089220000750314491426484699564723693727971957470679197877961, 11, 1, 0, 2 ^ 3 * 3 ^ 4 * 5 * 43 * 1129 * 14657548861603093 * 182857507661493123993741673507)]

theorem excludes_1123 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%2246≠1123 := by
  intro h
  have hd : 2^1123+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=1123) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h26664334916566271989490176818526188623612993733773073764132624439822811 : 26664334916566271989490176818526188623612993733773073764132624439822811∈P := seed 26664334916566271989490176818526188623612993733773073764132624439822811 prime_26664334916566271989490176818526188623612993733773073764132624439822811 (by decide) (by decide) ((by decide +kernel : 26664334916566271989490176818526188623612993733773073764132624439822811∣2^1123+1).trans hd)
  have h97 : 97∈P := step 97 PrimeCert.prime_97 (by decide) (by decide) 26664334916566271989490176818526188623612993733773073764132624439822811 h26664334916566271989490176818526188623612993733773073764132624439822811 (by decide +kernel)
  exact square 7 PrimeCert.prime_7 (by decide) (by decide) 97 h97 (by decide +kernel)
theorem excludes_1124 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%2248≠1124 := by
  intro h
  have hd : 2^1124+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=1124) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h205107521 : 205107521∈P := seed 205107521 prime_205107521 (by decide) (by decide) ((by decide +kernel : 205107521∣2^1124+1).trans hd)
  have h16427 : 16427∈P := step 16427 prime_16427 (by decide) (by decide) 205107521 h205107521 (by decide +kernel)
  exact square 37 PrimeCert.prime_37 (by decide) (by decide) 16427 h16427 (by decide +kernel)
theorem excludes_1126 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%2252≠1126 := by
  intro h
  have hd : 2^1126+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=1126) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h51797 : 51797∈P := seed 51797 prime_51797 (by decide) (by decide) ((by decide +kernel : 51797∣2^1126+1).trans hd)
  have h89 : 89∈P := step 89 PrimeCert.prime_89 (by decide) (by decide) 51797 h51797 (by decide +kernel)
  have h5 : 5∈P := seed 5 PrimeCert.prime_5 (by decide) (by decide) ((by decide +kernel : 5∣2^1126+1).trans hd)
  exact dis 5 PrimeCert.prime_5 (by decide) (by decide) ((by decide +kernel : 5∣2^1126+1).trans hd) 89 h89 (by decide +kernel)
theorem excludes_1129 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%2258≠1129 := by
  intro h
  have hd : 2^1129+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=1129) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h54227770872430391138371561312089220000750314491426484699564723693727971957470679197877961 : 54227770872430391138371561312089220000750314491426484699564723693727971957470679197877961∈P := seed 54227770872430391138371561312089220000750314491426484699564723693727971957470679197877961 prime_54227770872430391138371561312089220000750314491426484699564723693727971957470679197877961 (by decide) (by decide) ((by decide +kernel : 54227770872430391138371561312089220000750314491426484699564723693727971957470679197877961∣2^1129+1).trans hd)
  have h5297035427 : 5297035427∈P := seed 5297035427 prime_5297035427 (by decide) (by decide) ((by decide +kernel : 5297035427∣2^1129+1).trans hd)
  have h15451 : 15451∈P := step 15451 prime_15451 (by decide) (by decide) 5297035427 h5297035427 (by decide +kernel)
  have h3863 : 3863∈P := step 3863 prime_3863 (by decide) (by decide) 15451 h15451 (by decide +kernel)
  have h23 : 23∈P := step 23 PrimeCert.prime_23 (by decide) (by decide) 54227770872430391138371561312089220000750314491426484699564723693727971957470679197877961 h54227770872430391138371561312089220000750314491426484699564723693727971957470679197877961 (by decide +kernel)
  exact (by decide : 3863≠54227770872430391138371561312089220000750314491426484699564723693727971957470679197877961) (unique 23 PrimeCert.prime_23 (by decide) (by decide) 3863 h3863 54227770872430391138371561312089220000750314491426484699564723693727971957470679197877961 h54227770872430391138371561312089220000750314491426484699564723693727971957470679197877961 (by decide +kernel) (by decide +kernel))
theorem excludes_1132 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%2264≠1132 := by
  intro h
  have hd : 2^1132+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=1132) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h362073730366785443780868881 : 362073730366785443780868881∈P := seed 362073730366785443780868881 prime_362073730366785443780868881 (by decide) (by decide) ((by decide +kernel : 362073730366785443780868881∣2^1132+1).trans hd)
  have h275814838289 : 275814838289∈P := seed 275814838289 prime_275814838289 (by decide) (by decide) ((by decide +kernel : 275814838289∣2^1132+1).trans hd)
  have h9193827943 : 9193827943∈P := step 9193827943 prime_9193827943 (by decide) (by decide) 275814838289 h275814838289 (by decide +kernel)
  have h16421 : 16421∈P := step 16421 prime_16421 (by decide) (by decide) 362073730366785443780868881 h362073730366785443780868881 (by decide +kernel)
  have h7 : 7∈P := step 7 PrimeCert.prime_7 (by decide) (by decide) 9193827943 h9193827943 (by decide +kernel)
  exact (by decide : 16421≠9193827943) (unique 7 PrimeCert.prime_7 (by decide) (by decide) 16421 h16421 9193827943 h9193827943 (by decide +kernel) (by decide +kernel))
theorem excludes_1136 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%2272≠1136 := by
  intro h
  have hd : 2^1136+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=1136) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h890145037302811944817910741079805839162638156924653187138276348609 : 890145037302811944817910741079805839162638156924653187138276348609∈P := seed 890145037302811944817910741079805839162638156924653187138276348609 prime_890145037302811944817910741079805839162638156924653187138276348609 (by decide) (by decide) ((by decide +kernel : 890145037302811944817910741079805839162638156924653187138276348609∣2^1136+1).trans hd)
  have h9168689293924594269435012699390053650369 : 9168689293924594269435012699390053650369∈P := seed 9168689293924594269435012699390053650369 prime_9168689293924594269435012699390053650369 (by decide) (by decide) ((by decide +kernel : 9168689293924594269435012699390053650369∣2^1136+1).trans hd)
  have h5 : 5∈P := step 5 PrimeCert.prime_5 (by decide) (by decide) 9168689293924594269435012699390053650369 h9168689293924594269435012699390053650369 (by decide +kernel)
  exact (by decide : 890145037302811944817910741079805839162638156924653187138276348609≠9168689293924594269435012699390053650369) (unique 5 PrimeCert.prime_5 (by decide) (by decide) 890145037302811944817910741079805839162638156924653187138276348609 h890145037302811944817910741079805839162638156924653187138276348609 9168689293924594269435012699390053650369 h9168689293924594269435012699390053650369 (by decide +kernel) (by decide +kernel))
theorem excludes_1138 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%2276≠1138 := by
  intro h
  have hd : 2^1138+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=1138) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h257189 : 257189∈P := seed 257189 prime_257189 (by decide) (by decide) ((by decide +kernel : 257189∣2^1138+1).trans hd)
  have h5 : 5∈P := seed 5 PrimeCert.prime_5 (by decide) (by decide) ((by decide +kernel : 5∣2^1138+1).trans hd)
  exact dis 5 PrimeCert.prime_5 (by decide) (by decide) ((by decide +kernel : 5∣2^1138+1).trans hd) 257189 h257189 (by decide +kernel)
#print axioms excludes_1138
end Batch56
end Erdos1052.BinarySieve
