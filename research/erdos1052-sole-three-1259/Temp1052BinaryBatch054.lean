import Temp1052BinarySmallPrimes
import OMAReductions.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1
/-! Exact binary congruence exclusions, with cube-root Pocklington certificates. -/
open OMA.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1
namespace Erdos1052.BinarySieve
set_option maxRecDepth 16000
set_option maxHeartbeats 4000000
set_option exponentiation.threshold 5000
namespace Batch54
theorem prime_4337 : Nat.Prime 4337 := prime_cert%
  [small {271},
   pock3 (4337, 3, 1, 0, 2 ^ 4 * 271)]

theorem prime_120223 : Nat.Prime 120223 := prime_cert%
  [small {3; 7},
   pock3 (6679, 7, 1, 0, 2 * 3 ^ 2 * 7),
   pock3 (120223, 6, 1, 0, 2 * 3 ^ 2 * 6679)]

theorem prime_1237417 : Nat.Prime 1237417 := prime_cert%
  [small {3; 47},
   pock3 (1237417, 7, 1, 0, 2 ^ 3 * 3 * 47)]

theorem prime_1281089 : Nat.Prime 1281089 := prime_cert%
  [small {37},
   pock3 (1281089, 3, 1, 0, 2 ^ 6 * 37)]

theorem prime_2404459 : Nat.Prime 2404459 := prime_cert%
  [small {3; 7},
   pock3 (2404459, 2, 1, 7, 2 * 3 ^ 3 * 7)]

theorem prime_149076457 : Nat.Prime 149076457 := prime_cert%
  [small {3; 1093},
   pock3 (149076457, 5, 1, 0, 2 ^ 3 * 3 * 1093)]

theorem prime_44354322359 : Nat.Prime 44354322359 := prime_cert%
  [small {3; 83; 199},
   pock3 (44354322359, 7, 1, 3, 2 * 83 * 199)]

theorem prime_121398914459 : Nat.Prime 121398914459 := prime_cert%
  [small {3; 107; 1087},
   pock3 (121398914459, 6, 1, 3, 2 * 107 * 1087)]

theorem prime_457024161409 : Nat.Prime 457024161409 := prime_cert%
  [small {3; 19; 137},
   pock3 (457024161409, 11, 1, 0, 2 ^ 7 * 3 * 19 * 137)]

theorem prime_1551998961839 : Nat.Prime 1551998961839 := prime_cert%
  [small {5; 13; 1487},
   pock3 (1551998961839, 7, 1, 5, 2 * 13 * 1487)]

theorem prime_45232564075409 : Nat.Prime 45232564075409 := prime_cert%
  [small {3; 337; 547},
   pock3 (45232564075409, 3, 1, 3, 2 ^ 4 * 337 * 547)]

theorem prime_3395773728503731 : Nat.Prime 3395773728503731 := prime_cert%
  [small {3; 5; 7; 13; 127},
   pock3 (3395773728503731, 2, 1, 13, 2 * 3 ^ 3 * 5 * 7 * 127)]

theorem prime_4176767728322304092689 : Nat.Prime 4176767728322304092689 := prime_cert%
  [small {3; 5; 7; 101; 353; 1091},
   pock3 (4943, 7, 1, 0, 2 * 7 * 353),
   pock3 (9887, 5, 1, 0, 2 * 4943),
   pock3 (79758014977129241, 15, 1, 5, 2 ^ 3 * 5 * 101 * 9887),
   pock3 (4176767728322304092689, 7, 1, 0, 2 ^ 4 * 3 * 1091 * 79758014977129241)]

theorem prime_1096221689473668741885320079498807903080025340837128557919390251 : Nat.Prime 1096221689473668741885320079498807903080025340837128557919390251 := prime_cert%
  [small {3; 5; 7; 11; 13; 349; 409; 1087},
   pock3 (36457, 5, 1, 0, 2 ^ 3 * 3 * 7 ^ 2),
   pock3 (12302863, 3, 1, 0, 2 * 3 * 11 * 13 ^ 2),
   pock3 (1096221689473668741885320079498807903080025340837128557919390251, 6, 1, 11, 2 * 5 ^ 3 * 349 * 409 * 1087 * 36457 * 12302863)]

theorem excludes_1082 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%2164≠1082 := by
  intro h
  have hd : 2^1082+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=1082) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h1281089 : 1281089∈P := seed 1281089 prime_1281089 (by decide) (by decide) ((by decide +kernel : 1281089∣2^1082+1).trans hd)
  have h5 : 5∈P := seed 5 PrimeCert.prime_5 (by decide) (by decide) ((by decide +kernel : 5∣2^1082+1).trans hd)
  exact dis 5 PrimeCert.prime_5 (by decide) (by decide) ((by decide +kernel : 5∣2^1082+1).trans hd) 1281089 h1281089 (by decide +kernel)
theorem excludes_1084 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%2168≠1084 := by
  intro h
  have hd : 2^1084+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=1084) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h4337 : 4337∈P := seed 4337 prime_4337 (by decide) (by decide) ((by decide +kernel : 4337∣2^1084+1).trans hd)
  have h241 : 241∈P := step 241 PrimeCert.prime_241 (by decide) (by decide) 4337 h4337 (by decide +kernel)
  exact square 11 PrimeCert.prime_11 (by decide) (by decide) 241 h241 (by decide +kernel)
theorem excludes_1087 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%2174≠1087 := by
  intro h
  have hd : 2^1087+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=1087) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h1096221689473668741885320079498807903080025340837128557919390251 : 1096221689473668741885320079498807903080025340837128557919390251∈P := seed 1096221689473668741885320079498807903080025340837128557919390251 prime_1096221689473668741885320079498807903080025340837128557919390251 (by decide) (by decide) ((by decide +kernel : 1096221689473668741885320079498807903080025340837128557919390251∣2^1087+1).trans hd)
  have h121398914459 : 121398914459∈P := seed 121398914459 prime_121398914459 (by decide) (by decide) ((by decide +kernel : 121398914459∣2^1087+1).trans hd)
  have h44354322359 : 44354322359∈P := step 44354322359 prime_44354322359 (by decide) (by decide) 1096221689473668741885320079498807903080025340837128557919390251 h1096221689473668741885320079498807903080025340837128557919390251 (by decide +kernel)
  have h5 : 5∈P := step 5 PrimeCert.prime_5 (by decide) (by decide) 121398914459 h121398914459 (by decide +kernel)
  exact (by decide : 44354322359≠121398914459) (unique 5 PrimeCert.prime_5 (by decide) (by decide) 44354322359 h44354322359 121398914459 h121398914459 (by decide +kernel) (by decide +kernel))
theorem excludes_1091 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%2182≠1091 := by
  intro h
  have hd : 2^1091+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=1091) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h4176767728322304092689 : 4176767728322304092689∈P := seed 4176767728322304092689 prime_4176767728322304092689 (by decide) (by decide) ((by decide +kernel : 4176767728322304092689∣2^1091+1).trans hd)
  have h3395773728503731 : 3395773728503731∈P := step 3395773728503731 prime_3395773728503731 (by decide) (by decide) 4176767728322304092689 h4176767728322304092689 (by decide +kernel)
  have h1551998961839 : 1551998961839∈P := step 1551998961839 prime_1551998961839 (by decide) (by decide) 3395773728503731 h3395773728503731 (by decide +kernel)
  have h5 : 5∈P := step 5 PrimeCert.prime_5 (by decide) (by decide) 4176767728322304092689 h4176767728322304092689 (by decide +kernel)
  exact (by decide : 1551998961839≠4176767728322304092689) (unique 5 PrimeCert.prime_5 (by decide) (by decide) 1551998961839 h1551998961839 4176767728322304092689 h4176767728322304092689 (by decide +kernel) (by decide +kernel))
theorem excludes_1093 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%2186≠1093 := by
  intro h
  have hd : 2^1093+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=1093) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h149076457 : 149076457∈P := seed 149076457 prime_149076457 (by decide) (by decide) ((by decide +kernel : 149076457∣2^1093+1).trans hd)
  have h2404459 : 2404459∈P := step 2404459 prime_2404459 (by decide) (by decide) 149076457 h149076457 (by decide +kernel)
  have h120223 : 120223∈P := step 120223 prime_120223 (by decide) (by decide) 2404459 h2404459 (by decide +kernel)
  exact square 17 PrimeCert.prime_17 (by decide) (by decide) 120223 h120223 (by decide +kernel)
theorem excludes_1094 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%2188≠1094 := by
  intro h
  have hd : 2^1094+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=1094) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h45232564075409 : 45232564075409∈P := seed 45232564075409 prime_45232564075409 (by decide) (by decide) ((by decide +kernel : 45232564075409∣2^1094+1).trans hd)
  have h5 : 5∈P := seed 5 PrimeCert.prime_5 (by decide) (by decide) ((by decide +kernel : 5∣2^1094+1).trans hd)
  exact dis 5 PrimeCert.prime_5 (by decide) (by decide) ((by decide +kernel : 5∣2^1094+1).trans hd) 45232564075409 h45232564075409 (by decide +kernel)
theorem excludes_1096 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%2192≠1096 := by
  intro h
  have hd : 2^1096+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=1096) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h457024161409 : 457024161409∈P := seed 457024161409 prime_457024161409 (by decide) (by decide) ((by decide +kernel : 457024161409∣2^1096+1).trans hd)
  have h257 : 257∈P := seed 257 PrimeCert.prime_257 (by decide) (by decide) ((by decide +kernel : 257∣2^1096+1).trans hd)
  have h43 : 43∈P := step 43 PrimeCert.prime_43 (by decide) (by decide) 257 h257 (by decide +kernel)
  exact (by decide : 457024161409≠257) (unique 43 PrimeCert.prime_43 (by decide) (by decide) 457024161409 h457024161409 257 h257 (by decide +kernel) (by decide +kernel))
theorem excludes_1097 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%2194≠1097 := by
  intro h
  have hd : 2^1097+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=1097) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h1237417 : 1237417∈P := seed 1237417 prime_1237417 (by decide) (by decide) ((by decide +kernel : 1237417∣2^1097+1).trans hd)
  exact square 13 PrimeCert.prime_13 (by decide) (by decide) 1237417 h1237417 (by decide +kernel)
#print axioms excludes_1097
end Batch54
end Erdos1052.BinarySieve
