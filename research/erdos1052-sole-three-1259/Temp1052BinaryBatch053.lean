import Temp1052BinarySmallPrimes
import OMAReductions.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1
/-! Exact binary congruence exclusions, with cube-root Pocklington certificates. -/
open OMA.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1
namespace Erdos1052.BinarySieve
set_option maxRecDepth 16000
set_option maxHeartbeats 4000000
set_option exponentiation.threshold 5000
namespace Batch53
theorem prime_7573 : Nat.Prime 7573 := prime_cert%
  [small {3; 631},
   pock3 (7573, 2, 1, 0, 2 ^ 2 * 3 * 631)]

theorem prime_29611 : Nat.Prime 29611 := prime_cert%
  [small {3; 5},
   pock3 (29611, 3, 1, 3, 2 * 3 ^ 2 * 5)]

theorem prime_65537 : Nat.Prime 65537 := prime_cert%
  [small {2},
   small {65537}]

theorem prime_107201 : Nat.Prime 107201 := prime_cert%
  [small {5},
   pock3 (107201, 7, 1, 0, 2 ^ 6 * 5 ^ 2)]

theorem prime_4678537 : Nat.Prime 4678537 := prime_cert%
  [small {3; 5; 17},
   pock3 (4678537, 7, 1, 5, 2 ^ 3 * 3 * 17)]

theorem prime_13071427 : Nat.Prime 13071427 := prime_cert%
  [small {3; 5; 101},
   pock3 (2178571, 3, 1, 0, 2 * 3 * 5 * 101),
   pock3 (13071427, 2, 1, 0, 2 * 3 * 2178571)]

theorem prime_7681945177 : Nat.Prime 7681945177 := prime_cert%
  [small {3; 5; 17},
   pock3 (7681945177, 15, 1, 5, 2 ^ 3 * 3 ^ 3 * 17)]

theorem prime_114584129081 : Nat.Prime 114584129081 := prime_cert%
  [small {3; 5; 1063},
   pock3 (114584129081, 3, 1, 3, 2 ^ 3 * 5 * 1063)]

theorem prime_366432532861 : Nat.Prime 366432532861 := prime_cert%
  [small {3; 5; 541},
   pock3 (366432532861, 6, 1, 5, 2 ^ 2 * 3 * 5 * 541)]

theorem prime_3428736325987808713 : Nat.Prime 3428736325987808713 := prime_cert%
  [small {3; 131; 1061},
   pock3 (3428736325987808713, 5, 1, 3, 2 ^ 3 * 3 * 131 * 1061)]

theorem prime_208611133232063053649 : Nat.Prime 208611133232063053649 := prime_cert%
  [small {3; 7; 13; 239; 269},
   pock3 (3347, 2, 1, 0, 2 * 7 * 239),
   pock3 (26777, 3, 1, 0, 2 ^ 3 * 3347),
   pock3 (208611133232063053649, 3, 1, 3, 2 ^ 4 * 13 * 269 * 26777)]

theorem prime_26210488518118323164267329859 : Nat.Prime 26210488518118323164267329859 := prime_cert%
  [small {3; 5; 463; 1063},
   pock3 (76771, 2, 1, 3, 2 * 3 ^ 2 * 5),
   pock3 (26210488518118323164267329859, 6, 1, 3, 2 * 463 * 1063 * 76771)]

theorem prime_27793430506131075606692275603032027848987 : Nat.Prime 27793430506131075606692275603032027848987 := prime_cert%
  [small {3; 37; 193; 547; 1069; 2531},
   pock3 (20249, 3, 1, 0, 2 ^ 3 * 2531),
   pock3 (27793430506131075606692275603032027848987, 5, 1, 3, 2 * 37 ^ 2 * 193 * 547 * 1069 * 20249)]

theorem excludes_1061 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%2122≠1061 := by
  intro h
  have hd : 2^1061+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=1061) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h3428736325987808713 : 3428736325987808713∈P := seed 3428736325987808713 prime_3428736325987808713 (by decide) (by decide) ((by decide +kernel : 3428736325987808713∣2^1061+1).trans hd)
  have h366432532861 : 366432532861∈P := step 366432532861 prime_366432532861 (by decide) (by decide) 3428736325987808713 h3428736325987808713 (by decide +kernel)
  have h4678537 : 4678537∈P := step 4678537 prime_4678537 (by decide) (by decide) 3428736325987808713 h3428736325987808713 (by decide +kernel)
  have h29611 : 29611∈P := step 29611 prime_29611 (by decide) (by decide) 4678537 h4678537 (by decide +kernel)
  have h11 : 11∈P := step 11 PrimeCert.prime_11 (by decide) (by decide) 366432532861 h366432532861 (by decide +kernel)
  exact (by decide : 29611≠366432532861) (unique 11 PrimeCert.prime_11 (by decide) (by decide) 29611 h29611 366432532861 h366432532861 (by decide +kernel) (by decide +kernel))
theorem excludes_1063 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%2126≠1063 := by
  intro h
  have hd : 2^1063+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=1063) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h26210488518118323164267329859 : 26210488518118323164267329859∈P := seed 26210488518118323164267329859 prime_26210488518118323164267329859 (by decide) (by decide) ((by decide +kernel : 26210488518118323164267329859∣2^1063+1).trans hd)
  have h114584129081 : 114584129081∈P := seed 114584129081 prime_114584129081 (by decide) (by decide) ((by decide +kernel : 114584129081∣2^1063+1).trans hd)
  have h13071427 : 13071427∈P := step 13071427 prime_13071427 (by decide) (by decide) 114584129081 h114584129081 (by decide +kernel)
  have h1741 : 1741∈P := step 1741 PrimeCert.prime_1741 (by decide) (by decide) 13071427 h13071427 (by decide +kernel)
  have h13 : 13∈P := step 13 PrimeCert.prime_13 (by decide) (by decide) 26210488518118323164267329859 h26210488518118323164267329859 (by decide +kernel)
  exact (by decide : 1741≠26210488518118323164267329859) (unique 13 PrimeCert.prime_13 (by decide) (by decide) 1741 h1741 26210488518118323164267329859 h26210488518118323164267329859 (by decide +kernel) (by decide +kernel))
theorem excludes_1069 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%2138≠1069 := by
  intro h
  have hd : 2^1069+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=1069) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h27793430506131075606692275603032027848987 : 27793430506131075606692275603032027848987∈P := seed 27793430506131075606692275603032027848987 prime_27793430506131075606692275603032027848987 (by decide) (by decide) ((by decide +kernel : 27793430506131075606692275603032027848987∣2^1069+1).trans hd)
  have h7681945177 : 7681945177∈P := seed 7681945177 prime_7681945177 (by decide) (by decide) ((by decide +kernel : 7681945177∣2^1069+1).trans hd)
  have h7573 : 7573∈P := step 7573 prime_7573 (by decide) (by decide) 7681945177 h7681945177 (by decide +kernel)
  have h2213 : 2213∈P := step 2213 PrimeCert.prime_2213 (by decide) (by decide) 27793430506131075606692275603032027848987 h27793430506131075606692275603032027848987 (by decide +kernel)
  have h41 : 41∈P := step 41 PrimeCert.prime_41 (by decide) (by decide) 2213 h2213 (by decide +kernel)
  have h7 : 7∈P := step 7 PrimeCert.prime_7 (by decide) (by decide) 7573 h7573 (by decide +kernel)
  exact (by decide : 41≠7573) (unique 7 PrimeCert.prime_7 (by decide) (by decide) 41 h41 7573 h7573 (by decide +kernel) (by decide +kernel))
theorem excludes_1072 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%2144≠1072 := by
  intro h
  have hd : 2^1072+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=1072) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h107201 : 107201∈P := seed 107201 prime_107201 (by decide) (by decide) ((by decide +kernel : 107201∣2^1072+1).trans hd)
  have h65537 : 65537∈P := seed 65537 prime_65537 (by decide) (by decide) ((by decide +kernel : 65537∣2^1072+1).trans hd)
  have h1051 : 1051∈P := step 1051 PrimeCert.prime_1051 (by decide) (by decide) 107201 h107201 (by decide +kernel)
  have h263 : 263∈P := step 263 PrimeCert.prime_263 (by decide) (by decide) 1051 h1051 (by decide +kernel)
  have h11 : 11∈P := step 11 PrimeCert.prime_11 (by decide) (by decide) 65537 h65537 (by decide +kernel)
  exact (by decide : 263≠65537) (unique 11 PrimeCert.prime_11 (by decide) (by decide) 263 h263 65537 h65537 (by decide +kernel) (by decide +kernel))
theorem excludes_1076 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%2152≠1076 := by
  intro h
  have hd : 2^1076+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=1076) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h208611133232063053649 : 208611133232063053649∈P := seed 208611133232063053649 prime_208611133232063053649 (by decide) (by decide) ((by decide +kernel : 208611133232063053649∣2^1076+1).trans hd)
  exact square 5 PrimeCert.prime_5 (by decide) (by decide) 208611133232063053649 h208611133232063053649 (by decide +kernel)
#print axioms excludes_1076
end Batch53
end Erdos1052.BinarySieve
