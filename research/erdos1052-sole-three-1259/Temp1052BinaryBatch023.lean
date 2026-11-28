import Temp1052BinarySmallPrimes
import OMAReductions.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1
/-! Exact binary congruence exclusions, with cube-root Pocklington certificates. -/
open OMA.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1
namespace Erdos1052.BinarySieve
set_option maxRecDepth 16000
set_option maxHeartbeats 4000000
set_option exponentiation.threshold 5000
namespace Batch23
theorem prime_30757 : Nat.Prime 30757 := prime_cert%
  [small {3; 11},
   pock3 (30757, 5, 1, 0, 2 ^ 2 * 3 * 11)]

theorem prime_38321 : Nat.Prime 38321 := prime_cert%
  [small {3; 5},
   pock3 (38321, 3, 1, 3, 2 ^ 4 * 5)]

theorem prime_110641 : Nat.Prime 110641 := prime_cert%
  [small {3; 5},
   pock3 (110641, 13, 1, 0, 2 ^ 4 * 3 * 5)]

theorem prime_48919673417 : Nat.Prime 48919673417 := prime_cert%
  [small {3; 17; 349},
   pock3 (48919673417, 3, 1, 3, 2 ^ 3 * 17 * 349)]

theorem prime_77852679293 : Nat.Prime 77852679293 := prime_cert%
  [small {3; 29; 239},
   pock3 (77852679293, 3, 1, 3, 2 ^ 2 * 29 * 239)]

theorem prime_2964586199370767 : Nat.Prime 2964586199370767 := prime_cert%
  [small {3; 5; 17; 2683},
   pock3 (126961, 17, 1, 3, 2 ^ 4 * 3 * 5),
   pock3 (2964586199370767, 10, 1, 0, 2 * 17 * 2683 * 126961)]

theorem prime_25342605037666235678081 : Nat.Prime 25342605037666235678081 := prime_cert%
  [small {3; 5; 59},
   pock3 (4177, 5, 1, 0, 2 ^ 4 * 3 ^ 2),
   pock3 (41771, 2, 1, 0, 2 * 5 * 4177),
   pock3 (25342605037666235678081, 3, 1, 3, 2 ^ 7 * 5 * 59 * 41771)]

theorem prime_76834966209858049526107 : Nat.Prime 76834966209858049526107 := prime_cert%
  [small {3; 5; 463},
   pock3 (643303, 6, 1, 5, 2 * 3 ^ 4),
   pock3 (76834966209858049526107, 3, 1, 5, 2 * 3 * 463 * 643303)]

theorem prime_6033312171721035031651315652130497 : Nat.Prime 6033312171721035031651315652130497 := prime_cert%
  [small {3; 5; 7; 11; 29; 47; 269},
   pock3 (492641, 6, 1, 11, 2 ^ 5 * 5),
   pock3 (146391617, 3, 1, 3, 2 ^ 6 * 7 ^ 2),
   pock3 (17549284999353644006879, 13, 1, 3, 2 * 269 * 146391617),
   pock3 (140394279994829152055033, 3, 1, 0, 2 ^ 3 * 17549284999353644006879),
   pock3 (6033312171721035031651315652130497, 3, 1, 0, 2 ^ 6 * 29 * 47 * 492641 * 140394279994829152055033)]

theorem prime_54657255048286677488033160851148008819 : Nat.Prime 54657255048286677488033160851148008819 := prime_cert%
  [small {3; 11; 13; 251; 479; 719},
   pock3 (3142019, 2, 1, 0, 2 * 11 * 251),
   pock3 (54657255048286677488033160851148008819, 6, 1, 3, 2 * 13 * 479 * 719 * 3142019)]

theorem prime_497532604551403800659718805165333685595913106186792454026995210139 : Nat.Prime 497532604551403800659718805165333685595913106186792454026995210139 := prime_cert%
  [small {3; 5; 463; 2087; 2089},
   pock3 (4729, 17, 1, <, 2 ^ 3 * 3),
   pock3 (141871, 6, 1, 0, 2 * 3 * 5 * 4729),
   pock3 (6159269311697, 3, 1, 0, 2 ^ 4 * 141871),
   pock3 (497532604551403800659718805165333685595913106186792454026995210139, 6, 1, 3, 2 * 463 * 2087 * 2089 * 6159269311697)]

theorem excludes_461 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%922≠461 := by
  intro h
  have hd : 2^461+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=461) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h110641 : 110641∈P := seed 110641 prime_110641 (by decide) (by decide) ((by decide +kernel : 110641∣2^461+1).trans hd)
  exact square 7 PrimeCert.prime_7 (by decide) (by decide) 110641 h110641 (by decide +kernel)
theorem excludes_463 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%926≠463 := by
  intro h
  have hd : 2^463+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=463) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h497532604551403800659718805165333685595913106186792454026995210139 : 497532604551403800659718805165333685595913106186792454026995210139∈P := seed 497532604551403800659718805165333685595913106186792454026995210139 prime_497532604551403800659718805165333685595913106186792454026995210139 (by decide) (by decide) ((by decide +kernel : 497532604551403800659718805165333685595913106186792454026995210139∣2^463+1).trans hd)
  have h76834966209858049526107 : 76834966209858049526107∈P := seed 76834966209858049526107 prime_76834966209858049526107 (by decide) (by decide) ((by decide +kernel : 76834966209858049526107∣2^463+1).trans hd)
  have h37 : 37∈P := step 37 PrimeCert.prime_37 (by decide) (by decide) 76834966209858049526107 h76834966209858049526107 (by decide +kernel)
  have h19 : 19∈P := step 19 PrimeCert.prime_19 (by decide) (by decide) 37 h37 (by decide +kernel)
  have h5 : 5∈P := step 5 PrimeCert.prime_5 (by decide) (by decide) 497532604551403800659718805165333685595913106186792454026995210139 h497532604551403800659718805165333685595913106186792454026995210139 (by decide +kernel)
  exact (by decide : 19≠497532604551403800659718805165333685595913106186792454026995210139) (unique 5 PrimeCert.prime_5 (by decide) (by decide) 19 h19 497532604551403800659718805165333685595913106186792454026995210139 h497532604551403800659718805165333685595913106186792454026995210139 (by decide +kernel) (by decide +kernel))
theorem excludes_464 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%928≠464 := by
  intro h
  have hd : 2^464+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=464) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h6033312171721035031651315652130497 : 6033312171721035031651315652130497∈P := seed 6033312171721035031651315652130497 prime_6033312171721035031651315652130497 (by decide) (by decide) ((by decide +kernel : 6033312171721035031651315652130497∣2^464+1).trans hd)
  exact square 7 PrimeCert.prime_7 (by decide) (by decide) 6033312171721035031651315652130497 h6033312171721035031651315652130497 (by decide +kernel)
theorem excludes_466 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%932≠466 := by
  intro h
  have hd : 2^466+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=466) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h30757 : 30757∈P := seed 30757 prime_30757 (by decide) (by decide) ((by decide +kernel : 30757∣2^466+1).trans hd)
  exact square 13 PrimeCert.prime_13 (by decide) (by decide) 30757 h30757 (by decide +kernel)
theorem excludes_467 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%934≠467 := by
  intro h
  have hd : 2^467+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=467) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h48919673417 : 48919673417∈P := seed 48919673417 prime_48919673417 (by decide) (by decide) ((by decide +kernel : 48919673417∣2^467+1).trans hd)
  exact square 7 PrimeCert.prime_7 (by decide) (by decide) 48919673417 h48919673417 (by decide +kernel)
theorem excludes_472 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%944≠472 := by
  intro h
  have hd : 2^472+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=472) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h25342605037666235678081 : 25342605037666235678081∈P := seed 25342605037666235678081 prime_25342605037666235678081 (by decide) (by decide) ((by decide +kernel : 25342605037666235678081∣2^472+1).trans hd)
  have h2964586199370767 : 2964586199370767∈P := step 2964586199370767 prime_2964586199370767 (by decide) (by decide) 25342605037666235678081 h25342605037666235678081 (by decide +kernel)
  exact square 7 PrimeCert.prime_7 (by decide) (by decide) 2964586199370767 h2964586199370767 (by decide +kernel)
theorem excludes_478 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%956≠478 := by
  intro h
  have hd : 2^478+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=478) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h77852679293 : 77852679293∈P := seed 77852679293 prime_77852679293 (by decide) (by decide) ((by decide +kernel : 77852679293∣2^478+1).trans hd)
  have h193 : 193∈P := step 193 PrimeCert.prime_193 (by decide) (by decide) 77852679293 h77852679293 (by decide +kernel)
  have h97 : 97∈P := step 97 PrimeCert.prime_97 (by decide) (by decide) 193 h193 (by decide +kernel)
  exact square 7 PrimeCert.prime_7 (by decide) (by decide) 97 h97 (by decide +kernel)
theorem excludes_479 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%958≠479 := by
  intro h
  have hd : 2^479+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=479) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h54657255048286677488033160851148008819 : 54657255048286677488033160851148008819∈P := seed 54657255048286677488033160851148008819 prime_54657255048286677488033160851148008819 (by decide) (by decide) ((by decide +kernel : 54657255048286677488033160851148008819∣2^479+1).trans hd)
  have h38321 : 38321∈P := seed 38321 prime_38321 (by decide) (by decide) ((by decide +kernel : 38321∣2^479+1).trans hd)
  have h2129 : 2129∈P := step 2129 PrimeCert.prime_2129 (by decide) (by decide) 38321 h38321 (by decide +kernel)
  have h5 : 5∈P := step 5 PrimeCert.prime_5 (by decide) (by decide) 54657255048286677488033160851148008819 h54657255048286677488033160851148008819 (by decide +kernel)
  exact (by decide : 2129≠54657255048286677488033160851148008819) (unique 5 PrimeCert.prime_5 (by decide) (by decide) 2129 h2129 54657255048286677488033160851148008819 h54657255048286677488033160851148008819 (by decide +kernel) (by decide +kernel))
#print axioms excludes_479
end Batch23
end Erdos1052.BinarySieve
