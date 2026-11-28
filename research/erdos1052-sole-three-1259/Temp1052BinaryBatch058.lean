import Temp1052BinarySmallPrimes
import OMAReductions.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1
/-! Exact binary congruence exclusions, with cube-root Pocklington certificates. -/
open OMA.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1
namespace Erdos1052.BinarySieve
set_option maxRecDepth 16000
set_option maxHeartbeats 4000000
set_option exponentiation.threshold 5000
namespace Batch58
theorem prime_4231 : Nat.Prime 4231 := prime_cert%
  [small {3; 5},
   pock3 (4231, 3, 1, 5, 2 * 3 ^ 2)]

theorem prime_4673 : Nat.Prime 4673 := prime_cert%
  [small {73},
   pock3 (4673, 3, 1, 0, 2 ^ 6 * 73)]

theorem prime_25763 : Nat.Prime 25763 := prime_cert%
  [small {11; 1171},
   pock3 (25763, 5, 1, 0, 2 * 11 * 1171)]

theorem prime_1345457 : Nat.Prime 1345457 := prime_cert%
  [small {3; 7},
   pock3 (1345457, 3, 1, 3, 2 ^ 4 * 7)]

theorem prime_6829159 : Nat.Prime 6829159 := prime_cert%
  [small {3; 7; 277},
   pock3 (6829159, 3, 1, 0, 2 * 3 * 7 * 277)]

theorem prime_13658317 : Nat.Prime 13658317 := prime_cert%
  [small {3; 7; 277},
   pock3 (13658317, 6, 1, 0, 2 ^ 2 * 3 * 7 * 277)]

theorem prime_59301371 : Nat.Prime 59301371 := prime_cert%
  [small {5; 1163},
   pock3 (59301371, 6, 1, 0, 2 * 5 * 1163)]

theorem prime_10534255862017 : Nat.Prime 10534255862017 := prime_cert%
  [small {3; 5; 1163},
   pock3 (10534255862017, 5, 1, 5, 2 ^ 8 * 3 * 1163)]

theorem prime_1137948235396559809 : Nat.Prime 1137948235396559809 := prime_cert%
  [small {3; 11; 13; 73; 349},
   pock3 (1137948235396559809, 19, 1, 11, 2 ^ 6 * 3 * 13 * 73 * 349)]

theorem excludes_1163 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%2326≠1163 := by
  intro h
  have hd : 2^1163+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=1163) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h10534255862017 : 10534255862017∈P := seed 10534255862017 prime_10534255862017 (by decide) (by decide) ((by decide +kernel : 10534255862017∣2^1163+1).trans hd)
  have h59301371 : 59301371∈P := seed 59301371 prime_59301371 (by decide) (by decide) ((by decide +kernel : 59301371∣2^1163+1).trans hd)
  have h13 : 13∈P := step 13 PrimeCert.prime_13 (by decide) (by decide) 59301371 h59301371 (by decide +kernel)
  have h7 : 7∈P := step 7 PrimeCert.prime_7 (by decide) (by decide) 10534255862017 h10534255862017 (by decide +kernel)
  exact (by decide : 13≠10534255862017) (unique 7 PrimeCert.prime_7 (by decide) (by decide) 13 h13 10534255862017 h10534255862017 (by decide +kernel) (by decide +kernel))
theorem excludes_1168 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%2336≠1168 := by
  intro h
  have hd : 2^1168+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=1168) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h1137948235396559809 : 1137948235396559809∈P := seed 1137948235396559809 prime_1137948235396559809 (by decide) (by decide) ((by decide +kernel : 1137948235396559809∣2^1168+1).trans hd)
  have h4673 : 4673∈P := seed 4673 prime_4673 (by decide) (by decide) ((by decide +kernel : 4673∣2^1168+1).trans hd)
  have h19 : 19∈P := step 19 PrimeCert.prime_19 (by decide) (by decide) 4673 h4673 (by decide +kernel)
  have h5 : 5∈P := step 5 PrimeCert.prime_5 (by decide) (by decide) 1137948235396559809 h1137948235396559809 (by decide +kernel)
  exact (by decide : 19≠1137948235396559809) (unique 5 PrimeCert.prime_5 (by decide) (by decide) 19 h19 1137948235396559809 h1137948235396559809 (by decide +kernel) (by decide +kernel))
theorem excludes_1171 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%2342≠1171 := by
  intro h
  have hd : 2^1171+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=1171) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h25763 : 25763∈P := seed 25763 prime_25763 (by decide) (by decide) ((by decide +kernel : 25763∣2^1171+1).trans hd)
  have h113 : 113∈P := step 113 PrimeCert.prime_113 (by decide) (by decide) 25763 h25763 (by decide +kernel)
  have h19 : 19∈P := step 19 PrimeCert.prime_19 (by decide) (by decide) 25763 h25763 (by decide +kernel)
  exact (by decide : 113≠25763) (unique 19 PrimeCert.prime_19 (by decide) (by decide) 113 h113 25763 h25763 (by decide +kernel) (by decide +kernel))
theorem excludes_1172 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%2344≠1172 := by
  intro h
  have hd : 2^1172+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=1172) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h1345457 : 1345457∈P := seed 1345457 prime_1345457 (by decide) (by decide) ((by decide +kernel : 1345457∣2^1172+1).trans hd)
  have h4231 : 4231∈P := step 4231 prime_4231 (by decide) (by decide) 1345457 h1345457 (by decide +kernel)
  exact square 23 PrimeCert.prime_23 (by decide) (by decide) 4231 h4231 (by decide +kernel)
theorem excludes_1174 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%2348≠1174 := by
  intro h
  have hd : 2^1174+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=1174) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h13658317 : 13658317∈P := seed 13658317 prime_13658317 (by decide) (by decide) ((by decide +kernel : 13658317∣2^1174+1).trans hd)
  have h6829159 : 6829159∈P := step 6829159 prime_6829159 (by decide) (by decide) 13658317 h13658317 (by decide +kernel)
  have h5 : 5∈P := seed 5 PrimeCert.prime_5 (by decide) (by decide) ((by decide +kernel : 5∣2^1174+1).trans hd)
  exact dis 5 PrimeCert.prime_5 (by decide) (by decide) ((by decide +kernel : 5∣2^1174+1).trans hd) 6829159 h6829159 (by decide +kernel)
#print axioms excludes_1174
end Batch58
end Erdos1052.BinarySieve
