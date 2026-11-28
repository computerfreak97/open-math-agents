import Temp1052BinarySmallPrimes
import OMAReductions.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1
/-! Exact binary congruence exclusions, with cube-root Pocklington certificates. -/
open OMA.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1
namespace Erdos1052.BinarySieve
set_option maxRecDepth 16000
set_option maxHeartbeats 4000000
set_option exponentiation.threshold 5000
namespace Batch26
theorem prime_3229 : Nat.Prime 3229 := prime_cert%
  [small {3; 269},
   pock3 (3229, 6, 1, 0, 2 ^ 2 * 3 * 269)]

theorem prime_4289 : Nat.Prime 4289 := prime_cert%
  [small {67},
   pock3 (4289, 3, 1, 0, 2 ^ 6 * 67)]

theorem prime_17987 : Nat.Prime 17987 := prime_cert%
  [small {3; 17},
   pock3 (17987, 5, 1, 3, 2 * 17)]

theorem prime_119929 : Nat.Prime 119929 := prime_cert%
  [small {3; 19},
   pock3 (119929, 7, 1, 0, 2 ^ 3 * 3 * 19)]

theorem prime_36667531 : Nat.Prime 36667531 := prime_cert%
  [small {3; 5; 11; 19},
   pock3 (36667531, 10, 1, 11, 2 * 3 ^ 2 * 5 * 19)]

theorem prime_129175771 : Nat.Prime 129175771 := prime_cert%
  [small {3; 5; 523},
   pock3 (129175771, 10, 1, 0, 2 * 3 * 5 * 523)]

theorem prime_443418473521 : Nat.Prime 443418473521 := prime_cert%
  [small {3; 5; 7; 11},
   pock3 (443418473521, 29, 1, 7, 2 ^ 4 * 3 ^ 2 * 5 * 11)]

theorem prime_311532723090035002320027134588551176448471666435989092897 : Nat.Prime 311532723090035002320027134588551176448471666435989092897 := prime_cert%
  [small {3; 5; 7; 23; 67; 307},
   pock3 (178244369404501, 2, 1, 3, 2 ^ 2 * 3 * 5 ^ 3 * 7 * 23),
   pock3 (311532723090035002320027134588551176448471666435989092897, 3, 1, 3, 2 ^ 5 * 7 * 67 * 307 * 178244369404501)]

theorem prime_786754396494306877551409790749000906808183097801133060108602658143355250410059953 : Nat.Prime 786754396494306877551409790749000906808183097801133060108602658143355250410059953 := prime_cert%
  [small {3; 5; 7; 11; 17; 23; 131; 401},
   pock3 (21013, 2, 1, 0, 2 ^ 2 * 3 * 17),
   pock3 (36343, 13, 1, 5, 2 * 3 ^ 3),
   pock3 (61074538849567, 3, 1, 5, 2 * 3 ^ 2 * 11 * 401),
   pock3 (786754396494306877551409790749000906808183097801133060108602658143355250410059953, 3, 1, 3, 2 ^ 4 * 7 * 23 * 131 * 21013 * 36343 * 61074538849567)]

theorem prime_114062739354387553292910924965889823099187127149057482935407583490192322022502109238664809064671779 : Nat.Prime 114062739354387553292910924965889823099187127149057482935407583490192322022502109238664809064671779 := prime_cert%
  [small {3; 5; 13; 61; 89; 167; 521; 823},
   pock3 (3422392829, 2, 1, 0, 2 ^ 2 * 89 * 823),
   pock3 (41068713949, 10, 1, 0, 2 ^ 2 * 3 * 3422392829),
   pock3 (5077, 2, 1, 0, 2 ^ 2 * 3 ^ 3),
   pock3 (63423228342058973, 2, 1, 5, 2 ^ 2 * 61 * 5077),
   pock3 (114062739354387553292910924965889823099187127149057482935407583490192322022502109238664809064671779, 6, 1, 3, 2 * 13 * 167 * 521 * 41068713949 * 63423228342058973)]

theorem excludes_521 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%1042≠521 := by
  intro h
  have hd : 2^521+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=521) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h114062739354387553292910924965889823099187127149057482935407583490192322022502109238664809064671779 : 114062739354387553292910924965889823099187127149057482935407583490192322022502109238664809064671779∈P := seed 114062739354387553292910924965889823099187127149057482935407583490192322022502109238664809064671779 prime_114062739354387553292910924965889823099187127149057482935407583490192322022502109238664809064671779 (by decide) (by decide) ((by decide +kernel : 114062739354387553292910924965889823099187127149057482935407583490192322022502109238664809064671779∣2^521+1).trans hd)
  have h443418473521 : 443418473521∈P := seed 443418473521 prime_443418473521 (by decide) (by decide) ((by decide +kernel : 443418473521∣2^521+1).trans hd)
  have h739 : 739∈P := step 739 PrimeCert.prime_739 (by decide) (by decide) 443418473521 h443418473521 (by decide +kernel)
  have h5 : 5∈P := step 5 PrimeCert.prime_5 (by decide) (by decide) 114062739354387553292910924965889823099187127149057482935407583490192322022502109238664809064671779 h114062739354387553292910924965889823099187127149057482935407583490192322022502109238664809064671779 (by decide +kernel)
  exact (by decide : 739≠114062739354387553292910924965889823099187127149057482935407583490192322022502109238664809064671779) (unique 5 PrimeCert.prime_5 (by decide) (by decide) 739 h739 114062739354387553292910924965889823099187127149057482935407583490192322022502109238664809064671779 h114062739354387553292910924965889823099187127149057482935407583490192322022502109238664809064671779 (by decide +kernel) (by decide +kernel))
theorem excludes_523 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%1046≠523 := by
  intro h
  have hd : 2^523+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=523) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h129175771 : 129175771∈P := seed 129175771 prime_129175771 (by decide) (by decide) ((by decide +kernel : 129175771∣2^523+1).trans hd)
  have h36667531 : 36667531∈P := seed 36667531 prime_36667531 (by decide) (by decide) ((by decide +kernel : 36667531∣2^523+1).trans hd)
  have h11 : 11∈P := step 11 PrimeCert.prime_11 (by decide) (by decide) 36667531 h36667531 (by decide +kernel)
  exact (by decide : 129175771≠36667531) (unique 11 PrimeCert.prime_11 (by decide) (by decide) 129175771 h129175771 36667531 h36667531 (by decide +kernel) (by decide +kernel))
theorem excludes_524 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%1048≠524 := by
  intro h
  have hd : 2^524+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=524) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h786754396494306877551409790749000906808183097801133060108602658143355250410059953 : 786754396494306877551409790749000906808183097801133060108602658143355250410059953∈P := seed 786754396494306877551409790749000906808183097801133060108602658143355250410059953 prime_786754396494306877551409790749000906808183097801133060108602658143355250410059953 (by decide) (by decide) ((by decide +kernel : 786754396494306877551409790749000906808183097801133060108602658143355250410059953∣2^524+1).trans hd)
  have h17 : 17∈P := seed 17 PrimeCert.prime_17 (by decide) (by decide) ((by decide +kernel : 17∣2^524+1).trans hd)
  exact dis 17 PrimeCert.prime_17 (by decide) (by decide) ((by decide +kernel : 17∣2^524+1).trans hd) 786754396494306877551409790749000906808183097801133060108602658143355250410059953 h786754396494306877551409790749000906808183097801133060108602658143355250410059953 (by decide +kernel)
theorem excludes_526 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%1052≠526 := by
  intro h
  have hd : 2^526+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=526) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h119929 : 119929∈P := seed 119929 prime_119929 (by decide) (by decide) ((by decide +kernel : 119929∣2^526+1).trans hd)
  have h5 : 5∈P := seed 5 PrimeCert.prime_5 (by decide) (by decide) ((by decide +kernel : 5∣2^526+1).trans hd)
  exact dis 5 PrimeCert.prime_5 (by decide) (by decide) ((by decide +kernel : 5∣2^526+1).trans hd) 119929 h119929 (by decide +kernel)
theorem excludes_529 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%1058≠529 := by
  intro h
  have hd : 2^529+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=529) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h17987 : 17987∈P := seed 17987 prime_17987 (by decide) (by decide) ((by decide +kernel : 17987∣2^529+1).trans hd)
  have h1499 : 1499∈P := step 1499 PrimeCert.prime_1499 (by decide) (by decide) 17987 h17987 (by decide +kernel)
  exact square 5 PrimeCert.prime_5 (by decide) (by decide) 1499 h1499 (by decide +kernel)
theorem excludes_536 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%1072≠536 := by
  intro h
  have hd : 2^536+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=536) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h311532723090035002320027134588551176448471666435989092897 : 311532723090035002320027134588551176448471666435989092897∈P := seed 311532723090035002320027134588551176448471666435989092897 prime_311532723090035002320027134588551176448471666435989092897 (by decide) (by decide) ((by decide +kernel : 311532723090035002320027134588551176448471666435989092897∣2^536+1).trans hd)
  have h4289 : 4289∈P := seed 4289 prime_4289 (by decide) (by decide) ((by decide +kernel : 4289∣2^536+1).trans hd)
  have h11 : 11∈P := step 11 PrimeCert.prime_11 (by decide) (by decide) 4289 h4289 (by decide +kernel)
  exact (by decide : 311532723090035002320027134588551176448471666435989092897≠4289) (unique 11 PrimeCert.prime_11 (by decide) (by decide) 311532723090035002320027134588551176448471666435989092897 h311532723090035002320027134588551176448471666435989092897 4289 h4289 (by decide +kernel) (by decide +kernel))
theorem excludes_538 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%1076≠538 := by
  intro h
  have hd : 2^538+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=538) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h3229 : 3229∈P := seed 3229 prime_3229 (by decide) (by decide) ((by decide +kernel : 3229∣2^538+1).trans hd)
  have h5 : 5∈P := seed 5 PrimeCert.prime_5 (by decide) (by decide) ((by decide +kernel : 5∣2^538+1).trans hd)
  exact dis 5 PrimeCert.prime_5 (by decide) (by decide) ((by decide +kernel : 5∣2^538+1).trans hd) 3229 h3229 (by decide +kernel)
#print axioms excludes_538
end Batch26
end Erdos1052.BinarySieve
