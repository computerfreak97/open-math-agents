import Temp1052BinarySmallPrimes
import OMAReductions.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1
/-! Exact binary congruence exclusions, with cube-root Pocklington certificates. -/
open OMA.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1
namespace Erdos1052.BinarySieve
set_option maxRecDepth 16000
set_option maxHeartbeats 4000000
set_option exponentiation.threshold 5000
namespace Batch21
theorem prime_7867 : Nat.Prime 7867 := prime_cert%
  [small {3; 19},
   pock3 (7867, 3, 1, 0, 2 * 3 ^ 2 * 19)]

theorem prime_19979 : Nat.Prime 19979 := prime_cert%
  [small {7; 1427},
   pock3 (19979, 2, 1, 0, 2 * 7 * 1427)]

theorem prime_2837017 : Nat.Prime 2837017 := prime_cert%
  [small {3; 7},
   pock3 (2837017, 15, 1, 7, 2 ^ 3 * 3 ^ 2 * 7)]

theorem prime_3740281 : Nat.Prime 3740281 := prime_cert%
  [small {3; 5; 71},
   pock3 (3740281, 21, 1, 0, 2 ^ 3 * 3 * 5 * 71)]

theorem prime_5612260289 : Nat.Prime 5612260289 := prime_cert%
  [small {7; 439},
   pock3 (5612260289, 3, 1, 7, 2 ^ 6 * 439)]

theorem prime_1807447391779 : Nat.Prime 1807447391779 := prime_cert%
  [small {3; 7; 71; 313},
   pock3 (1807447391779, 15, 1, 3, 2 * 3 * 7 * 71 * 313)]

theorem prime_37452571239931 : Nat.Prime 37452571239931 := prime_cert%
  [small {3; 5; 7; 11; 211},
   pock3 (37452571239931, 3, 1, 3, 2 * 3 * 5 * 7 ^ 2 * 11 * 211)]

theorem prime_668214452631436913 : Nat.Prime 668214452631436913 := prime_cert%
  [small {3; 19; 23},
   pock3 (3083, 2, 1, 0, 2 * 23),
   pock3 (668214452631436913, 3, 1, 3, 2 ^ 4 * 19 * 23 * 3083)]

theorem prime_576694829762330794568961139476826913 : Nat.Prime 576694829762330794568961139476826913 := prime_cert%
  [small {3; 11; 109; 127; 313},
   pock3 (945389, 2, 1, 3, 2 ^ 2 * 127),
   pock3 (576694829762330794568961139476826913, 3, 1, 3, 2 ^ 5 * 11 * 109 * 313 * 945389)]

theorem prime_992005069953996722026755979686303668059315249 : Nat.Prime 992005069953996722026755979686303668059315249 := prime_cert%
  [small {3; 5; 7; 17; 89; 107; 1721},
   pock3 (55073, 3, 1, 0, 2 ^ 5 * 1721),
   pock3 (631483, 2, 1, 7, 2 * 3 * 17),
   pock3 (265303153063451, 6, 1, 0, 2 * 5 ^ 2 * 631483),
   pock3 (992005069953996722026755979686303668059315249, 17, 1, 0, 2 ^ 4 * 3 ^ 4 * 89 * 107 * 55073 * 265303153063451)]

theorem prime_29720954147698018732262246076413827542797079593459 : Nat.Prime 29720954147698018732262246076413827542797079593459 := prime_cert%
  [small {3; 5; 7; 11; 13; 17; 53; 257; 283; 431},
   pock3 (191865521, 3, 1, 3, 2 ^ 4 * 5 * 7 * 11),
   pock3 (915198535171, 19, 1, 0, 2 * 3 ^ 2 * 5 * 53 * 191865521),
   pock3 (4447, 3, 1, 5, 2 * 3 ^ 2),
   pock3 (168123283, 2, 1, 0, 2 * 3 * 4447),
   pock3 (16237435379059482340967636664651618899, 2, 1, 17, 2 * 13 * 257 * 283 * 431 * 168123283),
   pock3 (29720954147698018732262246076413827542797079593459, 2, 1, 0, 2 * 915198535171 * 16237435379059482340967636664651618899)]

theorem prime_178325724886188112393573476458482965256782477560753 : Nat.Prime 178325724886188112393573476458482965256782477560753 := prime_cert%
  [small {3; 5; 7; 19; 211; 601},
   pock3 (59043433, 10, 1, 5, 2 ^ 3 * 3 * 7 ^ 2),
   pock3 (236173733, 2, 1, 0, 2 ^ 2 * 59043433),
   pock3 (283880827067, 2, 1, 0, 2 * 601 * 236173733),
   pock3 (178325724886188112393573476458482965256782477560753, 3, 1, 3, 2 ^ 4 * 7 * 19 * 211 * 283880827067)]

theorem prime_12996623037294014057591212988182028173802393910829199191218499846140826287303581583005154159743906016002531 : Nat.Prime 12996623037294014057591212988182028173802393910829199191218499846140826287303581583005154159743906016002531 := prime_cert%
  [small {3; 5; 7; 23; 31; 61; 113; 157; 167; 227; 421; 1151},
   pock3 (612494579, 2, 1, 0, 2 * 113 * 227),
   pock3 (74724338639, 11, 1, 0, 2 * 61 * 612494579),
   pock3 (5347, 3, 1, 0, 2 * 3 ^ 5),
   pock3 (1531250279731, 2, 1, 5, 2 * 3 ^ 2 * 5 * 5347),
   pock3 (5232713671, 3, 1, 3, 2 * 3 ^ 3 * 5 * 23),
   pock3 (12045706870643, 2, 1, 0, 2 * 1151 * 5232713671),
   pock3 (22694111744291413, 2, 1, 0, 2 ^ 2 * 3 * 157 * 12045706870643),
   pock3 (247383013534426872950568044322039695488065683903375838530519938543871971906425482770014961, 17, 1, 7, 2 ^ 4 * 3 * 5 * 31 * 1531250279731 * 22694111744291413),
   pock3 (12996623037294014057591212988182028173802393910829199191218499846140826287303581583005154159743906016002531, 6, 1, 0, 2 * 5 * 167 * 421 * 74724338639 * 247383013534426872950568044322039695488065683903375838530519938543871971906425482770014961)]

theorem prime_99335205800663868215396640964567095667094665346141013294320587365443384719802857319737050495099341955640963272958071602273 : Nat.Prime 99335205800663868215396640964567095667094665346141013294320587365443384719802857319737050495099341955640963272958071602273 := prime_cert%
  [small {3; 5; 7; 11; 13; 29; 53; 127; 281; 431; 659},
   pock3 (2690041, 11, 1, 0, 2 ^ 3 * 3 * 5 * 29),
   pock3 (212312431, 3, 1, 7, 2 * 3 ^ 2 * 5 * 11),
   pock3 (5527, 5, 1, 5, 2 * 3 ^ 2),
   pock3 (7151, 7, 1, 3, 2 * 5 ^ 2),
   pock3 (14303, 5, 1, 0, 2 * 7151),
   pock3 (85819, 2, 1, 0, 2 * 3 * 14303),
   pock3 (7070469846317, 2, 1, 13, 2 ^ 2 * 85819),
   pock3 (601209015715120237651, 3, 1, 13, 2 * 3 ^ 2 * 5 ^ 2 * 127 * 659),
   pock3 (4664179543917902803696459, 3, 1, 0, 2 * 3 ^ 2 * 431 * 601209015715120237651),
   pock3 (364952804762350789652056388335706085906866537730605804378200398905343501574125893607188953728622142057, 3, 1, 11, 2 ^ 3 * 7 * 5527 * 7070469846317 * 4664179543917902803696459),
   pock3 (99335205800663868215396640964567095667094665346141013294320587365443384719802857319737050495099341955640963272958071602273, 3, 1, 0, 2 ^ 5 * 53 * 281 * 2690041 * 212312431 * 364952804762350789652056388335706085906866537730605804378200398905343501574125893607188953728622142057)]

theorem excludes_421 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%842≠421 := by
  intro h
  have hd : 2^421+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=421) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h12996623037294014057591212988182028173802393910829199191218499846140826287303581583005154159743906016002531 : 12996623037294014057591212988182028173802393910829199191218499846140826287303581583005154159743906016002531∈P := seed 12996623037294014057591212988182028173802393910829199191218499846140826287303581583005154159743906016002531 prime_12996623037294014057591212988182028173802393910829199191218499846140826287303581583005154159743906016002531 (by decide) (by decide) ((by decide +kernel : 12996623037294014057591212988182028173802393910829199191218499846140826287303581583005154159743906016002531∣2^421+1).trans hd)
  exact square 7 PrimeCert.prime_7 (by decide) (by decide) 12996623037294014057591212988182028173802393910829199191218499846140826287303581583005154159743906016002531 h12996623037294014057591212988182028173802393910829199191218499846140826287303581583005154159743906016002531 (by decide +kernel)
theorem excludes_422 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%844≠422 := by
  intro h
  have hd : 2^422+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=422) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h178325724886188112393573476458482965256782477560753 : 178325724886188112393573476458482965256782477560753∈P := seed 178325724886188112393573476458482965256782477560753 prime_178325724886188112393573476458482965256782477560753 (by decide) (by decide) ((by decide +kernel : 178325724886188112393573476458482965256782477560753∣2^422+1).trans hd)
  have h29720954147698018732262246076413827542797079593459 : 29720954147698018732262246076413827542797079593459∈P := step 29720954147698018732262246076413827542797079593459 prime_29720954147698018732262246076413827542797079593459 (by decide) (by decide) 178325724886188112393573476458482965256782477560753 h178325724886188112393573476458482965256782477560753 (by decide +kernel)
  have h5 : 5∈P := seed 5 PrimeCert.prime_5 (by decide) (by decide) ((by decide +kernel : 5∣2^422+1).trans hd)
  exact dis 5 PrimeCert.prime_5 (by decide) (by decide) ((by decide +kernel : 5∣2^422+1).trans hd) 29720954147698018732262246076413827542797079593459 h29720954147698018732262246076413827542797079593459 (by decide +kernel)
theorem excludes_424 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%848≠424 := by
  intro h
  have hd : 2^424+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=424) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h99335205800663868215396640964567095667094665346141013294320587365443384719802857319737050495099341955640963272958071602273 : 99335205800663868215396640964567095667094665346141013294320587365443384719802857319737050495099341955640963272958071602273∈P := seed 99335205800663868215396640964567095667094665346141013294320587365443384719802857319737050495099341955640963272958071602273 prime_99335205800663868215396640964567095667094665346141013294320587365443384719802857319737050495099341955640963272958071602273 (by decide) (by decide) ((by decide +kernel : 99335205800663868215396640964567095667094665346141013294320587365443384719802857319737050495099341955640963272958071602273∣2^424+1).trans hd)
  have h1129 : 1129∈P := step 1129 PrimeCert.prime_1129 (by decide) (by decide) 99335205800663868215396640964567095667094665346141013294320587365443384719802857319737050495099341955640963272958071602273 h99335205800663868215396640964567095667094665346141013294320587365443384719802857319737050495099341955640963272958071602273 (by decide +kernel)
  have h113 : 113∈P := step 113 PrimeCert.prime_113 (by decide) (by decide) 1129 h1129 (by decide +kernel)
  have h19 : 19∈P := step 19 PrimeCert.prime_19 (by decide) (by decide) 113 h113 (by decide +kernel)
  have h5 : 5∈P := step 5 PrimeCert.prime_5 (by decide) (by decide) 1129 h1129 (by decide +kernel)
  exact (by decide : 19≠1129) (unique 5 PrimeCert.prime_5 (by decide) (by decide) 19 h19 1129 h1129 (by decide +kernel) (by decide +kernel))
theorem excludes_428 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%856≠428 := by
  intro h
  have hd : 2^428+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=428) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h992005069953996722026755979686303668059315249 : 992005069953996722026755979686303668059315249∈P := seed 992005069953996722026755979686303668059315249 prime_992005069953996722026755979686303668059315249 (by decide) (by decide) ((by decide +kernel : 992005069953996722026755979686303668059315249∣2^428+1).trans hd)
  exact square 5 PrimeCert.prime_5 (by decide) (by decide) 992005069953996722026755979686303668059315249 h992005069953996722026755979686303668059315249 (by decide +kernel)
theorem excludes_431 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%862≠431 := by
  intro h
  have hd : 2^431+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=431) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h37452571239931 : 37452571239931∈P := seed 37452571239931 prime_37452571239931 (by decide) (by decide) ((by decide +kernel : 37452571239931∣2^431+1).trans hd)
  have h1807447391779 : 1807447391779∈P := seed 1807447391779 prime_1807447391779 (by decide) (by decide) ((by decide +kernel : 1807447391779∣2^431+1).trans hd)
  have h859 : 859∈P := step 859 PrimeCert.prime_859 (by decide) (by decide) 37452571239931 h37452571239931 (by decide +kernel)
  have h5 : 5∈P := step 5 PrimeCert.prime_5 (by decide) (by decide) 1807447391779 h1807447391779 (by decide +kernel)
  exact (by decide : 859≠1807447391779) (unique 5 PrimeCert.prime_5 (by decide) (by decide) 859 h859 1807447391779 h1807447391779 (by decide +kernel) (by decide +kernel))
theorem excludes_433 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%866≠433 := by
  intro h
  have hd : 2^433+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=433) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h2837017 : 2837017∈P := seed 2837017 prime_2837017 (by decide) (by decide) ((by decide +kernel : 2837017∣2^433+1).trans hd)
  have h19979 : 19979∈P := step 19979 prime_19979 (by decide) (by decide) 2837017 h2837017 (by decide +kernel)
  have h37 : 37∈P := step 37 PrimeCert.prime_37 (by decide) (by decide) 19979 h19979 (by decide +kernel)
  have h19 : 19∈P := step 19 PrimeCert.prime_19 (by decide) (by decide) 37 h37 (by decide +kernel)
  have h5 : 5∈P := step 5 PrimeCert.prime_5 (by decide) (by decide) 19979 h19979 (by decide +kernel)
  exact (by decide : 19≠19979) (unique 5 PrimeCert.prime_5 (by decide) (by decide) 19 h19 19979 h19979 (by decide +kernel) (by decide +kernel))
theorem excludes_436 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%872≠436 := by
  intro h
  have hd : 2^436+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=436) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h576694829762330794568961139476826913 : 576694829762330794568961139476826913∈P := seed 576694829762330794568961139476826913 prime_576694829762330794568961139476826913 (by decide) (by decide) ((by decide +kernel : 576694829762330794568961139476826913∣2^436+1).trans hd)
  have h17 : 17∈P := seed 17 PrimeCert.prime_17 (by decide) (by decide) ((by decide +kernel : 17∣2^436+1).trans hd)
  exact dis 17 PrimeCert.prime_17 (by decide) (by decide) ((by decide +kernel : 17∣2^436+1).trans hd) 576694829762330794568961139476826913 h576694829762330794568961139476826913 (by decide +kernel)
theorem excludes_437 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%874≠437 := by
  intro h
  have hd : 2^437+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=437) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h668214452631436913 : 668214452631436913∈P := seed 668214452631436913 prime_668214452631436913 (by decide) (by decide) ((by decide +kernel : 668214452631436913∣2^437+1).trans hd)
  have h7867 : 7867∈P := seed 7867 prime_7867 (by decide) (by decide) ((by decide +kernel : 7867∣2^437+1).trans hd)
  have h7 : 7∈P := step 7 PrimeCert.prime_7 (by decide) (by decide) 7867 h7867 (by decide +kernel)
  exact (by decide : 668214452631436913≠7867) (unique 7 PrimeCert.prime_7 (by decide) (by decide) 668214452631436913 h668214452631436913 7867 h7867 (by decide +kernel) (by decide +kernel))
theorem excludes_439 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%878≠439 := by
  intro h
  have hd : 2^439+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=439) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h5612260289 : 5612260289∈P := seed 5612260289 prime_5612260289 (by decide) (by decide) ((by decide +kernel : 5612260289∣2^439+1).trans hd)
  have h3740281 : 3740281∈P := seed 3740281 prime_3740281 (by decide) (by decide) ((by decide +kernel : 3740281∣2^439+1).trans hd)
  have h7 : 7∈P := step 7 PrimeCert.prime_7 (by decide) (by decide) 3740281 h3740281 (by decide +kernel)
  exact (by decide : 5612260289≠3740281) (unique 7 PrimeCert.prime_7 (by decide) (by decide) 5612260289 h5612260289 3740281 h3740281 (by decide +kernel) (by decide +kernel))
#print axioms excludes_439
end Batch21
end Erdos1052.BinarySieve
