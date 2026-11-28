import Temp1052BinarySmallPrimes
import OMAReductions.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1
/-! Exact binary congruence exclusions, with cube-root Pocklington certificates. -/
open OMA.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1
namespace Erdos1052.BinarySieve
set_option maxRecDepth 16000
set_option maxHeartbeats 4000000
set_option exponentiation.threshold 5000
namespace Batch31
theorem prime_21149 : Nat.Prime 21149 := prime_cert%
  [small {3; 17},
   pock3 (21149, 3, 1, 3, 2 ^ 2 * 17)]

theorem prime_42569 : Nat.Prime 42569 := prime_cert%
  [small {3; 17},
   pock3 (42569, 3, 1, 3, 2 ^ 3 * 17)]

theorem prime_8309009 : Nat.Prime 8309009 := prime_cert%
  [small {631},
   pock3 (8309009, 3, 1, 0, 2 ^ 4 * 631)]

theorem prime_262400181553 : Nat.Prime 262400181553 := prime_cert%
  [small {3; 157},
   pock3 (262400181553, 7, 1, 3, 2 ^ 4 * 3 ^ 2 * 157)]

theorem prime_286297736737 : Nat.Prime 286297736737 := prime_cert%
  [small {3; 11; 79},
   pock3 (286297736737, 7, 1, 0, 2 ^ 5 * 3 * 11 * 79 ^ 2)]

theorem prime_257429588298713 : Nat.Prime 257429588298713 := prime_cert%
  [small {3; 7; 13; 23; 29; 79},
   pock3 (489329, 3, 1, 3, 2 ^ 4 * 7),
   pock3 (45018269, 2, 1, 0, 2 ^ 2 * 23 * 489329),
   pock3 (14045699929, 11, 1, 0, 2 ^ 3 * 3 * 13 * 45018269),
   pock3 (257429588298713, 3, 1, 0, 2 ^ 3 * 29 * 79 * 14045699929)]

theorem prime_637996501286702584141 : Nat.Prime 637996501286702584141 := prime_cert%
  [small {3; 5; 317; 2357},
   pock3 (637996501286702584141, 6, 1, 5, 2 ^ 2 * 3 * 5 * 317 * 2357)]

theorem prime_384119803552518603047971 : Nat.Prime 384119803552518603047971 := prime_cert%
  [small {3; 5; 37; 317; 479},
   pock3 (384119803552518603047971, 2, 1, 3, 2 * 3 ^ 3 * 5 * 37 * 317 * 479)]

theorem prime_768239607105037206095941 : Nat.Prime 768239607105037206095941 := prime_cert%
  [small {3; 5; 37; 317; 479},
   pock3 (768239607105037206095941, 7, 1, 5, 2 ^ 2 * 3 ^ 3 * 5 * 37 * 317 * 479)]

theorem prime_471211668918301561515489208246219513333426679953187468148445645729 : Nat.Prime 471211668918301561515489208246219513333426679953187468148445645729 := prime_cert%
  [small {3; 7; 11; 13; 23; 59; 79; 107; 149; 233; 661; 2267},
   pock3 (1790539, 7, 1, 11, 2 * 3 * 107),
   pock3 (170353, 5, 1, 3, 2 ^ 4 * 3 ^ 2),
   pock3 (12729539, 2, 1, 7, 2 * 661),
   pock3 (22267324975555118037241283257146989, 2, 1, 3, 2 ^ 2 * 170353 * 12729539),
   pock3 (267207899706661416446895399085763869, 2, 1, 0, 2 ^ 2 * 3 * 22267324975555118037241283257146989),
   pock3 (3457985087701649672129542329150878771058091627, 2, 1, 0, 2 * 3 ^ 5 * 13 * 59 * 149 * 233 * 267207899706661416446895399085763869),
   pock3 (463840287723948480420768289862982274834648178479273, 7, 1, 0, 2 ^ 3 * 3 ^ 6 * 23 * 3457985087701649672129542329150878771058091627),
   pock3 (471211668918301561515489208246219513333426679953187468148445645729, 21, 1, 0, 2 ^ 5 * 3 ^ 2 * 11 * 79 * 2267 * 1790539 * 463840287723948480420768289862982274834648178479273)]

theorem prime_18588489900929574934476648358751621926656271298370048497888707768243765413208918177406491489 : Nat.Prime 18588489900929574934476648358751621926656271298370048497888707768243765413208918177406491489 := prime_cert%
  [small {3; 5; 71; 103; 373; 631; 1669},
   pock3 (16691, 6, 1, 0, 2 * 5 * 1669),
   pock3 (5449, 7, 1, 3, 2 ^ 3 * 3),
   pock3 (766620082451, 6, 1, 0, 2 * 5 ^ 2 * 71 * 5449),
   pock3 (18041174866555625335026121865508399893, 2, 1, 0, 2 ^ 2 * 103 * 373 * 16691 * 766620082451),
   pock3 (18588489900929574934476648358751621926656271298370048497888707768243765413208918177406491489, 7, 1, 3, 2 ^ 5 * 3 * 631 * 18041174866555625335026121865508399893)]

theorem excludes_622 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%1244≠622 := by
  intro h
  have hd : 2^622+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=622) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h21149 : 21149∈P := seed 21149 prime_21149 (by decide) (by decide) ((by decide +kernel : 21149∣2^622+1).trans hd)
  exact square 5 PrimeCert.prime_5 (by decide) (by decide) 21149 h21149 (by decide +kernel)
theorem excludes_626 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%1252≠626 := by
  intro h
  have hd : 2^626+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=626) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h42569 : 42569∈P := seed 42569 prime_42569 (by decide) (by decide) ((by decide +kernel : 42569∣2^626+1).trans hd)
  have h5 : 5∈P := seed 5 PrimeCert.prime_5 (by decide) (by decide) ((by decide +kernel : 5∣2^626+1).trans hd)
  exact dis 5 PrimeCert.prime_5 (by decide) (by decide) ((by decide +kernel : 5∣2^626+1).trans hd) 42569 h42569 (by decide +kernel)
theorem excludes_628 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%1256≠628 := by
  intro h
  have hd : 2^628+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=628) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h262400181553 : 262400181553∈P := seed 262400181553 prime_262400181553 (by decide) (by decide) ((by decide +kernel : 262400181553∣2^628+1).trans hd)
  exact square 7 PrimeCert.prime_7 (by decide) (by decide) 262400181553 h262400181553 (by decide +kernel)
theorem excludes_631 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%1262≠631 := by
  intro h
  have hd : 2^631+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=631) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h18588489900929574934476648358751621926656271298370048497888707768243765413208918177406491489 : 18588489900929574934476648358751621926656271298370048497888707768243765413208918177406491489∈P := seed 18588489900929574934476648358751621926656271298370048497888707768243765413208918177406491489 prime_18588489900929574934476648358751621926656271298370048497888707768243765413208918177406491489 (by decide) (by decide) ((by decide +kernel : 18588489900929574934476648358751621926656271298370048497888707768243765413208918177406491489∣2^631+1).trans hd)
  have h8309009 : 8309009∈P := seed 8309009 prime_8309009 (by decide) (by decide) ((by decide +kernel : 8309009∣2^631+1).trans hd)
  have h5 : 5∈P := step 5 PrimeCert.prime_5 (by decide) (by decide) 8309009 h8309009 (by decide +kernel)
  exact (by decide : 18588489900929574934476648358751621926656271298370048497888707768243765413208918177406491489≠8309009) (unique 5 PrimeCert.prime_5 (by decide) (by decide) 18588489900929574934476648358751621926656271298370048497888707768243765413208918177406491489 h18588489900929574934476648358751621926656271298370048497888707768243765413208918177406491489 8309009 h8309009 (by decide +kernel) (by decide +kernel))
theorem excludes_632 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%1264≠632 := by
  intro h
  have hd : 2^632+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=632) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h471211668918301561515489208246219513333426679953187468148445645729 : 471211668918301561515489208246219513333426679953187468148445645729∈P := seed 471211668918301561515489208246219513333426679953187468148445645729 prime_471211668918301561515489208246219513333426679953187468148445645729 (by decide) (by decide) ((by decide +kernel : 471211668918301561515489208246219513333426679953187468148445645729∣2^632+1).trans hd)
  have h286297736737 : 286297736737∈P := seed 286297736737 prime_286297736737 (by decide) (by decide) ((by decide +kernel : 286297736737∣2^632+1).trans hd)
  have h13 : 13∈P := step 13 PrimeCert.prime_13 (by decide) (by decide) 286297736737 h286297736737 (by decide +kernel)
  exact (by decide : 471211668918301561515489208246219513333426679953187468148445645729≠286297736737) (unique 13 PrimeCert.prime_13 (by decide) (by decide) 471211668918301561515489208246219513333426679953187468148445645729 h471211668918301561515489208246219513333426679953187468148445645729 286297736737 h286297736737 (by decide +kernel) (by decide +kernel))
theorem excludes_634 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%1268≠634 := by
  intro h
  have hd : 2^634+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=634) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h768239607105037206095941 : 768239607105037206095941∈P := seed 768239607105037206095941 prime_768239607105037206095941 (by decide) (by decide) ((by decide +kernel : 768239607105037206095941∣2^634+1).trans hd)
  have h384119803552518603047971 : 384119803552518603047971∈P := step 384119803552518603047971 prime_384119803552518603047971 (by decide) (by decide) 768239607105037206095941 h768239607105037206095941 (by decide +kernel)
  have h637996501286702584141 : 637996501286702584141∈P := seed 637996501286702584141 prime_637996501286702584141 (by decide) (by decide) ((by decide +kernel : 637996501286702584141∣2^634+1).trans hd)
  have h257429588298713 : 257429588298713∈P := step 257429588298713 prime_257429588298713 (by decide) (by decide) 637996501286702584141 h637996501286702584141 (by decide +kernel)
  have h13 : 13∈P := step 13 PrimeCert.prime_13 (by decide) (by decide) 257429588298713 h257429588298713 (by decide +kernel)
  exact (by decide : 384119803552518603047971≠257429588298713) (unique 13 PrimeCert.prime_13 (by decide) (by decide) 384119803552518603047971 h384119803552518603047971 257429588298713 h257429588298713 (by decide +kernel) (by decide +kernel))
#print axioms excludes_634
end Batch31
end Erdos1052.BinarySieve
