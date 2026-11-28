import Temp1052BinarySmallPrimes
import OMAReductions.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1
/-! Exact binary congruence exclusions, with cube-root Pocklington certificates. -/
open OMA.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1
namespace Erdos1052.BinarySieve
set_option maxRecDepth 16000
set_option maxHeartbeats 4000000
set_option exponentiation.threshold 5000
namespace Batch43
theorem prime_29819 : Nat.Prime 29819 := prime_cert%
  [small {7; 17},
   pock3 (29819, 6, 1, 7, 2 * 17)]

theorem prime_150554282629 : Nat.Prime 150554282629 := prime_cert%
  [small {3; 19; 439},
   pock3 (150554282629, 6, 1, 3, 2 ^ 2 * 3 * 19 * 439)]

theorem prime_535070645969 : Nat.Prime 535070645969 := prime_cert%
  [small {101; 593},
   pock3 (535070645969, 3, 1, 0, 2 ^ 4 * 101 * 593)]

theorem prime_12895071553121 : Nat.Prime 12895071553121 := prime_cert%
  [small {3; 5; 19; 41},
   pock3 (12895071553121, 3, 1, 3, 2 ^ 5 * 5 * 19 * 41)]

theorem prime_42355831233323 : Nat.Prime 42355831233323 := prime_cert%
  [small {3; 7; 17; 19; 73; 877},
   pock3 (111253, 2, 1, 0, 2 ^ 2 * 3 * 73),
   pock3 (4672627, 2, 1, 0, 2 * 3 * 7 * 111253),
   pock3 (635477273, 3, 1, 0, 2 ^ 3 * 17 * 4672627),
   pock3 (1270954547, 2, 1, 0, 2 * 635477273),
   pock3 (42355831233323, 5, 1, 0, 2 * 19 * 877 * 1270954547)]

theorem prime_17547835073985096343806660481 : Nat.Prime 17547835073985096343806660481 := prime_cert%
  [small {3; 5; 109; 881; 2687},
   pock3 (17547835073985096343806660481, 11, 1, 5, 2 ^ 7 * 3 ^ 2 * 5 * 109 * 881 * 2687)]

theorem excludes_862 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%1724≠862 := by
  intro h
  have hd : 2^862+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=862) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h12895071553121 : 12895071553121∈P := seed 12895071553121 prime_12895071553121 (by decide) (by decide) ((by decide +kernel : 12895071553121∣2^862+1).trans hd)
  exact square 11 PrimeCert.prime_11 (by decide) (by decide) 12895071553121 h12895071553121 (by decide +kernel)
theorem excludes_863 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%1726≠863 := by
  intro h
  have hd : 2^863+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=863) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h535070645969 : 535070645969∈P := seed 535070645969 prime_535070645969 (by decide) (by decide) ((by decide +kernel : 535070645969∣2^863+1).trans hd)
  have h29 : 29∈P := step 29 PrimeCert.prime_29 (by decide) (by decide) 535070645969 h535070645969 (by decide +kernel)
  have h5 : 5∈P := step 5 PrimeCert.prime_5 (by decide) (by decide) 535070645969 h535070645969 (by decide +kernel)
  exact (by decide : 29≠535070645969) (unique 5 PrimeCert.prime_5 (by decide) (by decide) 29 h29 535070645969 h535070645969 (by decide +kernel) (by decide +kernel))
theorem excludes_866 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%1732≠866 := by
  intro h
  have hd : 2^866+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=866) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h1733 : 1733∈P := seed 1733 PrimeCert.prime_1733 (by decide) (by decide) ((by decide +kernel : 1733∣2^866+1).trans hd)
  exact square 17 PrimeCert.prime_17 (by decide) (by decide) 1733 h1733 (by decide +kernel)
theorem excludes_872 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%1744≠872 := by
  intro h
  have hd : 2^872+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=872) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h17547835073985096343806660481 : 17547835073985096343806660481∈P := seed 17547835073985096343806660481 prime_17547835073985096343806660481 (by decide) (by decide) ((by decide +kernel : 17547835073985096343806660481∣2^872+1).trans hd)
  have h257 : 257∈P := seed 257 PrimeCert.prime_257 (by decide) (by decide) ((by decide +kernel : 257∣2^872+1).trans hd)
  have h43 : 43∈P := step 43 PrimeCert.prime_43 (by decide) (by decide) 257 h257 (by decide +kernel)
  have h11 : 11∈P := step 11 PrimeCert.prime_11 (by decide) (by decide) 17547835073985096343806660481 h17547835073985096343806660481 (by decide +kernel)
  exact (by decide : 43≠17547835073985096343806660481) (unique 11 PrimeCert.prime_11 (by decide) (by decide) 43 h43 17547835073985096343806660481 h17547835073985096343806660481 (by decide +kernel) (by decide +kernel))
theorem excludes_877 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%1754≠877 := by
  intro h
  have hd : 2^877+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=877) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h42355831233323 : 42355831233323∈P := seed 42355831233323 prime_42355831233323 (by decide) (by decide) ((by decide +kernel : 42355831233323∣2^877+1).trans hd)
  have h29819 : 29819∈P := seed 29819 prime_29819 (by decide) (by decide) ((by decide +kernel : 29819∣2^877+1).trans hd)
  have h7 : 7∈P := step 7 PrimeCert.prime_7 (by decide) (by decide) 29819 h29819 (by decide +kernel)
  exact (by decide : 42355831233323≠29819) (unique 7 PrimeCert.prime_7 (by decide) (by decide) 42355831233323 h42355831233323 29819 h29819 (by decide +kernel) (by decide +kernel))
theorem excludes_878 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%1756≠878 := by
  intro h
  have hd : 2^878+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=878) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h150554282629 : 150554282629∈P := seed 150554282629 prime_150554282629 (by decide) (by decide) ((by decide +kernel : 150554282629∣2^878+1).trans hd)
  have h5 : 5∈P := seed 5 PrimeCert.prime_5 (by decide) (by decide) ((by decide +kernel : 5∣2^878+1).trans hd)
  exact dis 5 PrimeCert.prime_5 (by decide) (by decide) ((by decide +kernel : 5∣2^878+1).trans hd) 150554282629 h150554282629 (by decide +kernel)
#print axioms excludes_878
end Batch43
end Erdos1052.BinarySieve
