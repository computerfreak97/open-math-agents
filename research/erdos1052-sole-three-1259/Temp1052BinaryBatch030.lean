import Temp1052BinarySmallPrimes
import OMAReductions.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1
/-! Exact binary congruence exclusions, with cube-root Pocklington certificates. -/
open OMA.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1
namespace Erdos1052.BinarySieve
set_option maxRecDepth 16000
set_option maxHeartbeats 4000000
set_option exponentiation.threshold 5000
namespace Batch30
theorem prime_7517 : Nat.Prime 7517 := prime_cert%
  [small {1879},
   pock3 (7517, 2, 1, 0, 2 ^ 2 * 1879)]

theorem prime_11159 : Nat.Prime 11159 := prime_cert%
  [small {7; 797},
   pock3 (11159, 7, 1, 0, 2 * 7 * 797)]

theorem prime_2181649 : Nat.Prime 2181649 := prime_cert%
  [small {3; 5; 7},
   pock3 (2181649, 13, 1, 5, 2 ^ 4 * 3 * 7)]

theorem prime_4363297 : Nat.Prime 4363297 := prime_cert%
  [small {3; 7},
   pock3 (4363297, 5, 1, 3, 2 ^ 5 * 3 * 7)]

theorem prime_70814514893 : Nat.Prime 70814514893 := prime_cert%
  [small {7; 11; 1399},
   pock3 (1609420793, 3, 1, 0, 2 ^ 3 * 7 * 1399),
   pock3 (70814514893, 2, 1, 0, 2 ^ 2 * 11 * 1609420793)]

theorem prime_202769117249 : Nat.Prime 202769117249 := prime_cert%
  [small {23; 607},
   pock3 (202769117249, 3, 1, 0, 2 ^ 6 * 23 * 607)]

theorem prime_1189379579257 : Nat.Prime 1189379579257 := prime_cert%
  [small {3; 5; 11; 19},
   pock3 (1189379579257, 15, 1, 5, 2 ^ 3 * 3 ^ 3 * 11 * 19)]

theorem prime_2549322536147 : Nat.Prime 2549322536147 := prime_cert%
  [small {3; 7; 617},
   pock3 (2065901569, 11, 1, 7, 2 ^ 11 * 3),
   pock3 (2549322536147, 5, 1, 0, 2 * 617 * 2065901569)]

theorem prime_9293424294571360217 : Nat.Prime 9293424294571360217 := prime_cert%
  [small {5; 7; 13; 601},
   pock3 (25121, 3, 1, 0, 2 ^ 5 * 5),
   pock3 (2655094158137, 3, 1, 0, 2 ^ 3 * 7 ^ 2 * 25121),
   pock3 (21240753265097, 3, 1, 0, 2 ^ 3 * 2655094158137),
   pock3 (9293424294571360217, 3, 1, 0, 2 ^ 3 * 7 * 13 * 601 * 21240753265097)]

theorem prime_10027185908929463015674170150907686075601341000523807 : Nat.Prime 10027185908929463015674170150907686075601341000523807 := prime_cert%
  [small {3; 5; 7; 17; 19; 31; 59; 193; 491; 1511; 1543},
   pock3 (4669704341, 2, 1, 0, 2 ^ 2 * 5 * 7 * 1543),
   pock3 (3023, 5, 1, 0, 2 * 1511),
   pock3 (1200383, 5, 1, 0, 2 * 19 * 31),
   pock3 (324103411, 2, 1, 0, 2 * 3 ^ 3 * 5 * 1200383),
   pock3 (33058547923, 3, 1, 0, 2 * 3 * 17 * 324103411),
   pock3 (6743943776293, 5, 1, 0, 2 ^ 2 * 3 * 17 * 33058547923),
   pock3 (147043888953440306503965374497, 5, 1, 0, 2 ^ 5 * 3 * 6743943776293),
   pock3 (242960507140764925449391497299431478257, 5, 1, 0, 2 ^ 4 * 3 * 59 * 193 * 3023 * 147043888953440306503965374497),
   pock3 (10027185908929463015674170150907686075601341000523807, 3, 1, 0, 2 * 3 ^ 2 * 491 * 4669704341 * 242960507140764925449391497299431478257)]

theorem prime_27507403322030377199658665104409171465823376047109547 : Nat.Prime 27507403322030377199658665104409171465823376047109547 := prime_cert%
  [small {3; 5; 7; 11; 47; 617; 1217},
   pock3 (261791, 19, 1, 0, 2 * 5 * 47),
   pock3 (29209, 7, 1, 0, 2 ^ 3 * 3 * 1217),
   pock3 (27186393587, 2, 1, 0, 2 * 11 * 29209),
   pock3 (380609510219, 2, 1, 0, 2 * 7 * 27186393587),
   pock3 (12179504327009, 3, 1, 0, 2 ^ 5 * 380609510219),
   pock3 (27507403322030377199658665104409171465823376047109547, 5, 1, 5, 2 * 617 * 261791 * 12179504327009)]

theorem prime_6288254243965628477636023561015424303471232712386461634292714267317577 : Nat.Prime 6288254243965628477636023561015424303471232712386461634292714267317577 := prime_cert%
  [small {3; 5; 7; 17; 19; 29; 53; 113; 331; 613},
   pock3 (16702656934141, 2, 1, 5, 2 ^ 2 * 3 ^ 2 * 5 * 17 * 19 ^ 2),
   pock3 (376679, 7, 1, 0, 2 * 331),
   pock3 (1019297, 3, 1, 0, 2 ^ 5 * 53),
   pock3 (164369159, 11, 1, 5, 2 * 17 * 29),
   pock3 (25590149046774347981202272819030594888551561664601203, 2, 1, 3, 2 * 7 * 113 * 376679 * 1019297 * 164369159),
   pock3 (6288254243965628477636023561015424303471232712386461634292714267317577, 5, 1, 0, 2 ^ 3 * 3 * 613 * 16702656934141 * 25590149046774347981202272819030594888551561664601203)]

theorem prime_1257388159910804265763446600825278256318012249697661907431303034629811311740864601663325811 : Nat.Prime 1257388159910804265763446600825278256318012249697661907431303034629811311740864601663325811 := prime_cert%
  [small {3; 5; 11; 13; 17; 37; 59; 211; 293; 349; 619},
   pock3 (65033, 3, 1, 3, 2 ^ 3 * 11),
   pock3 (390194442361, 21, 1, 5, 2 ^ 3 * 3 ^ 2 * 5 * 211),
   pock3 (1011606064769, 3, 1, 3, 2 ^ 7 * 13 * 17),
   pock3 (28901, 3, 1, 3, 2 ^ 2 * 5 ^ 2),
   pock3 (8001317744027, 2, 1, 0, 2 * 349 * 28901),
   pock3 (1390592824293524364231980562441146229143737645544470260326177213, 2, 1, 3, 2 ^ 2 * 1011606064769 * 8001317744027),
   pock3 (1257388159910804265763446600825278256318012249697661907431303034629811311740864601663325811, 7, 1, 0, 2 * 3 ^ 2 * 5 * 37 * 59 * 293 * 619 * 65033 * 390194442361 * 1390592824293524364231980562441146229143737645544470260326177213)]

theorem excludes_601 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%1202≠601 := by
  intro h
  have hd : 2^601+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=601) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h9293424294571360217 : 9293424294571360217∈P := seed 9293424294571360217 prime_9293424294571360217 (by decide) (by decide) ((by decide +kernel : 9293424294571360217∣2^601+1).trans hd)
  have h1189379579257 : 1189379579257∈P := step 1189379579257 prime_1189379579257 (by decide) (by decide) 9293424294571360217 h9293424294571360217 (by decide +kernel)
  have h37 : 37∈P := step 37 PrimeCert.prime_37 (by decide) (by decide) 1189379579257 h1189379579257 (by decide +kernel)
  have h19 : 19∈P := step 19 PrimeCert.prime_19 (by decide) (by decide) 9293424294571360217 h9293424294571360217 (by decide +kernel)
  exact (by decide : 37≠9293424294571360217) (unique 19 PrimeCert.prime_19 (by decide) (by decide) 37 h37 9293424294571360217 h9293424294571360217 (by decide +kernel) (by decide +kernel))
theorem excludes_604 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%1208≠604 := by
  intro h
  have hd : 2^604+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=604) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h4363297 : 4363297∈P := seed 4363297 prime_4363297 (by decide) (by decide) ((by decide +kernel : 4363297∣2^604+1).trans hd)
  have h2181649 : 2181649∈P := step 2181649 prime_2181649 (by decide) (by decide) 4363297 h4363297 (by decide +kernel)
  exact square 5 PrimeCert.prime_5 (by decide) (by decide) 2181649 h2181649 (by decide +kernel)
theorem excludes_607 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%1214≠607 := by
  intro h
  have hd : 2^607+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=607) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h202769117249 : 202769117249∈P := seed 202769117249 prime_202769117249 (by decide) (by decide) ((by decide +kernel : 202769117249∣2^607+1).trans hd)
  exact square 5 PrimeCert.prime_5 (by decide) (by decide) 202769117249 h202769117249 (by decide +kernel)
theorem excludes_613 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%1226≠613 := by
  intro h
  have hd : 2^613+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=613) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h6288254243965628477636023561015424303471232712386461634292714267317577 : 6288254243965628477636023561015424303471232712386461634292714267317577∈P := seed 6288254243965628477636023561015424303471232712386461634292714267317577 prime_6288254243965628477636023561015424303471232712386461634292714267317577 (by decide) (by decide) ((by decide +kernel : 6288254243965628477636023561015424303471232712386461634292714267317577∣2^613+1).trans hd)
  have h10027185908929463015674170150907686075601341000523807 : 10027185908929463015674170150907686075601341000523807∈P := step 10027185908929463015674170150907686075601341000523807 prime_10027185908929463015674170150907686075601341000523807 (by decide) (by decide) 6288254243965628477636023561015424303471232712386461634292714267317577 h6288254243965628477636023561015424303471232712386461634292714267317577 (by decide +kernel)
  exact square 7 PrimeCert.prime_7 (by decide) (by decide) 10027185908929463015674170150907686075601341000523807 h10027185908929463015674170150907686075601341000523807 (by decide +kernel)
theorem excludes_614 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%1228≠614 := by
  intro h
  have hd : 2^614+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=614) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h1229 : 1229∈P := seed 1229 PrimeCert.prime_1229 (by decide) (by decide) ((by decide +kernel : 1229∣2^614+1).trans hd)
  have h5 : 5∈P := seed 5 PrimeCert.prime_5 (by decide) (by decide) ((by decide +kernel : 5∣2^614+1).trans hd)
  exact dis 5 PrimeCert.prime_5 (by decide) (by decide) ((by decide +kernel : 5∣2^614+1).trans hd) 1229 h1229 (by decide +kernel)
theorem excludes_617 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%1234≠617 := by
  intro h
  have hd : 2^617+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=617) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h27507403322030377199658665104409171465823376047109547 : 27507403322030377199658665104409171465823376047109547∈P := seed 27507403322030377199658665104409171465823376047109547 prime_27507403322030377199658665104409171465823376047109547 (by decide) (by decide) ((by decide +kernel : 27507403322030377199658665104409171465823376047109547∣2^617+1).trans hd)
  have h2549322536147 : 2549322536147∈P := seed 2549322536147 prime_2549322536147 (by decide) (by decide) ((by decide +kernel : 2549322536147∣2^617+1).trans hd)
  have h70814514893 : 70814514893∈P := step 70814514893 prime_70814514893 (by decide) (by decide) 2549322536147 h2549322536147 (by decide +kernel)
  have h7517 : 7517∈P := step 7517 prime_7517 (by decide) (by decide) 70814514893 h70814514893 (by decide +kernel)
  have h41 : 41∈P := step 41 PrimeCert.prime_41 (by decide) (by decide) 27507403322030377199658665104409171465823376047109547 h27507403322030377199658665104409171465823376047109547 (by decide +kernel)
  have h7 : 7∈P := step 7 PrimeCert.prime_7 (by decide) (by decide) 41 h41 (by decide +kernel)
  exact (by decide : 7517≠41) (unique 7 PrimeCert.prime_7 (by decide) (by decide) 7517 h7517 41 h41 (by decide +kernel) (by decide +kernel))
theorem excludes_619 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%1238≠619 := by
  intro h
  have hd : 2^619+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=619) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h1257388159910804265763446600825278256318012249697661907431303034629811311740864601663325811 : 1257388159910804265763446600825278256318012249697661907431303034629811311740864601663325811∈P := seed 1257388159910804265763446600825278256318012249697661907431303034629811311740864601663325811 prime_1257388159910804265763446600825278256318012249697661907431303034629811311740864601663325811 (by decide) (by decide) ((by decide +kernel : 1257388159910804265763446600825278256318012249697661907431303034629811311740864601663325811∣2^619+1).trans hd)
  have h11159 : 11159∈P := step 11159 prime_11159 (by decide) (by decide) 1257388159910804265763446600825278256318012249697661907431303034629811311740864601663325811 h1257388159910804265763446600825278256318012249697661907431303034629811311740864601663325811 (by decide +kernel)
  have h173 : 173∈P := step 173 PrimeCert.prime_173 (by decide) (by decide) 1257388159910804265763446600825278256318012249697661907431303034629811311740864601663325811 h1257388159910804265763446600825278256318012249697661907431303034629811311740864601663325811 (by decide +kernel)
  have h29 : 29∈P := step 29 PrimeCert.prime_29 (by decide) (by decide) 173 h173 (by decide +kernel)
  have h5 : 5∈P := step 5 PrimeCert.prime_5 (by decide) (by decide) 11159 h11159 (by decide +kernel)
  exact (by decide : 29≠11159) (unique 5 PrimeCert.prime_5 (by decide) (by decide) 29 h29 11159 h11159 (by decide +kernel) (by decide +kernel))
#print axioms excludes_619
end Batch30
end Erdos1052.BinarySieve
