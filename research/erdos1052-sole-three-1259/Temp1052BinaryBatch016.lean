import Temp1052BinarySmallPrimes
import OMAReductions.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1
/-! Exact binary congruence exclusions, with cube-root Pocklington certificates. -/
open OMA.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1
namespace Erdos1052.BinarySieve
set_option maxRecDepth 16000
set_option maxHeartbeats 4000000
set_option exponentiation.threshold 5000
namespace Batch16
theorem prime_11953 : Nat.Prime 11953 := prime_cert%
  [small {3},
   pock3 (11953, 5, 1, 0, 2 ^ 4 * 3 ^ 2)]

theorem prime_43691 : Nat.Prime 43691 := prime_cert%
  [small {5; 17},
   pock3 (43691, 6, 1, 0, 2 * 5 * 17)]

theorem prime_174763 : Nat.Prime 174763 := prime_cert%
  [small {3; 7},
   pock3 (174763, 17, 1, 7, 2 * 3 ^ 2 * 7)]

theorem prime_7807049 : Nat.Prime 7807049 := prime_cert%
  [small {3; 163},
   pock3 (7807049, 3, 1, 3, 2 ^ 3 * 163)]

theorem prime_75005713 : Nat.Prime 75005713 := prime_cert%
  [small {3; 167},
   pock3 (75005713, 5, 1, 0, 2 ^ 4 * 3 ^ 2 * 167)]

theorem prime_7520796641 : Nat.Prime 7520796641 := prime_cert%
  [small {5; 7; 331},
   pock3 (7520796641, 3, 1, 0, 2 ^ 5 * 5 * 7 * 331)]

theorem prime_964094242760707 : Nat.Prime 964094242760707 := prime_cert%
  [small {3; 7; 29; 337},
   pock3 (8389, 6, 1, 7, 2 ^ 2 * 3 ^ 2),
   pock3 (964094242760707, 3, 1, 0, 2 * 3 * 29 * 337 * 8389)]

theorem prime_27395325377910797 : Nat.Prime 27395325377910797 := prime_cert%
  [small {3; 5; 13; 43; 167; 307},
   pock3 (2821726031, 11, 1, 3, 2 * 5 * 307),
   pock3 (953743398479, 7, 1, 0, 2 * 13 ^ 2 * 2821726031),
   pock3 (27395325377910797, 3, 1, 0, 2 ^ 2 * 43 * 167 * 953743398479)]

theorem prime_18093927039368350337 : Nat.Prime 18093927039368350337 := prime_cert%
  [small {3; 29; 41; 139},
   pock3 (554887, 3, 1, 3, 2 * 3 ^ 2 * 29),
   pock3 (18093927039368350337, 3, 1, 0, 2 ^ 7 * 41 * 139 * 554887)]

theorem prime_14767689550320172808742174828062347720350769 : Nat.Prime 14767689550320172808742174828062347720350769 := prime_cert%
  [small {3; 83},
   pock3 (10909, 2, 1, 0, 2 ^ 2 * 3 ^ 3),
   pock3 (5233, 10, 1, 3, 2 ^ 4 * 3),
   pock3 (490520489, 3, 1, 0, 2 ^ 3 * 5233),
   pock3 (14767689550320172808742174828062347720350769, 7, 1, 3, 2 ^ 4 * 3 * 83 * 10909 * 490520489)]

theorem prime_378321539354637595471013489406983903120592833 : Nat.Prime 378321539354637595471013489406983903120592833 := prime_cert%
  [small {3; 11; 41; 47; 179; 241},
   pock3 (608758289, 3, 1, 0, 2 ^ 4 * 47 * 241),
   pock3 (378321539354637595471013489406983903120592833, 3, 1, 3, 2 ^ 6 * 11 * 41 * 179 * 608758289)]

theorem excludes_323 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%646≠323 := by
  intro h
  have hd : 2^323+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=323) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h174763 : 174763∈P := seed 174763 prime_174763 (by decide) (by decide) ((by decide +kernel : 174763∣2^323+1).trans hd)
  have h43691 : 43691∈P := seed 43691 prime_43691 (by decide) (by decide) ((by decide +kernel : 43691∣2^323+1).trans hd)
  exact dis 43691 prime_43691 (by decide) (by decide) ((by decide +kernel : 43691∣2^323+1).trans hd) 174763 h174763 (by decide +kernel)
theorem excludes_326 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%652≠326 := by
  intro h
  have hd : 2^326+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=326) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h7807049 : 7807049∈P := seed 7807049 prime_7807049 (by decide) (by decide) ((by decide +kernel : 7807049∣2^326+1).trans hd)
  exact square 5 PrimeCert.prime_5 (by decide) (by decide) 7807049 h7807049 (by decide +kernel)
theorem excludes_328 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%656≠328 := by
  intro h
  have hd : 2^328+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=328) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h378321539354637595471013489406983903120592833 : 378321539354637595471013489406983903120592833∈P := seed 378321539354637595471013489406983903120592833 prime_378321539354637595471013489406983903120592833 (by decide) (by decide) ((by decide +kernel : 378321539354637595471013489406983903120592833∣2^328+1).trans hd)
  have h18093927039368350337 : 18093927039368350337∈P := seed 18093927039368350337 prime_18093927039368350337 (by decide) (by decide) ((by decide +kernel : 18093927039368350337∣2^328+1).trans hd)
  have h7 : 7∈P := step 7 PrimeCert.prime_7 (by decide) (by decide) 18093927039368350337 h18093927039368350337 (by decide +kernel)
  exact (by decide : 378321539354637595471013489406983903120592833≠18093927039368350337) (unique 7 PrimeCert.prime_7 (by decide) (by decide) 378321539354637595471013489406983903120592833 h378321539354637595471013489406983903120592833 18093927039368350337 h18093927039368350337 (by decide +kernel) (by decide +kernel))
theorem excludes_331 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%662≠331 := by
  intro h
  have hd : 2^331+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=331) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h7520796641 : 7520796641∈P := seed 7520796641 prime_7520796641 (by decide) (by decide) ((by decide +kernel : 7520796641∣2^331+1).trans hd)
  have h97 : 97∈P := step 97 PrimeCert.prime_97 (by decide) (by decide) 7520796641 h7520796641 (by decide +kernel)
  exact square 7 PrimeCert.prime_7 (by decide) (by decide) 97 h97 (by decide +kernel)
theorem excludes_332 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%664≠332 := by
  intro h
  have hd : 2^332+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=332) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h14767689550320172808742174828062347720350769 : 14767689550320172808742174828062347720350769∈P := seed 14767689550320172808742174828062347720350769 prime_14767689550320172808742174828062347720350769 (by decide) (by decide) ((by decide +kernel : 14767689550320172808742174828062347720350769∣2^332+1).trans hd)
  have h11953 : 11953∈P := seed 11953 prime_11953 (by decide) (by decide) ((by decide +kernel : 11953∣2^332+1).trans hd)
  have h139 : 139∈P := step 139 PrimeCert.prime_139 (by decide) (by decide) 11953 h11953 (by decide +kernel)
  have h5 : 5∈P := step 5 PrimeCert.prime_5 (by decide) (by decide) 14767689550320172808742174828062347720350769 h14767689550320172808742174828062347720350769 (by decide +kernel)
  exact (by decide : 139≠14767689550320172808742174828062347720350769) (unique 5 PrimeCert.prime_5 (by decide) (by decide) 139 h139 14767689550320172808742174828062347720350769 h14767689550320172808742174828062347720350769 (by decide +kernel) (by decide +kernel))
theorem excludes_334 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%668≠334 := by
  intro h
  have hd : 2^334+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=334) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h27395325377910797 : 27395325377910797∈P := seed 27395325377910797 prime_27395325377910797 (by decide) (by decide) ((by decide +kernel : 27395325377910797∣2^334+1).trans hd)
  have h75005713 : 75005713∈P := seed 75005713 prime_75005713 (by decide) (by decide) ((by decide +kernel : 75005713∣2^334+1).trans hd)
  have h7 : 7∈P := step 7 PrimeCert.prime_7 (by decide) (by decide) 75005713 h75005713 (by decide +kernel)
  exact (by decide : 27395325377910797≠75005713) (unique 7 PrimeCert.prime_7 (by decide) (by decide) 27395325377910797 h27395325377910797 75005713 h75005713 (by decide +kernel) (by decide +kernel))
theorem excludes_337 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%674≠337 := by
  intro h
  have hd : 2^337+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=337) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h964094242760707 : 964094242760707∈P := seed 964094242760707 prime_964094242760707 (by decide) (by decide) ((by decide +kernel : 964094242760707∣2^337+1).trans hd)
  exact square 23 PrimeCert.prime_23 (by decide) (by decide) 964094242760707 h964094242760707 (by decide +kernel)
#print axioms excludes_337
end Batch16
end Erdos1052.BinarySieve
