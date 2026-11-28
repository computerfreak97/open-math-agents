import Temp1052BinarySmallPrimes
import OMAReductions.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1
/-! Exact binary congruence exclusions, with cube-root Pocklington certificates. -/
open OMA.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1
namespace Erdos1052.BinarySieve
set_option maxRecDepth 16000
set_option maxHeartbeats 4000000
set_option exponentiation.threshold 5000
namespace Batch13
theorem prime_13513 : Nat.Prime 13513 := prime_cert%
  [small {3; 5},
   pock3 (13513, 5, 1, 5, 2 ^ 3 * 3)]

theorem prime_65537 : Nat.Prime 65537 := prime_cert%
  [small {2},
   small {65537}]

theorem prime_1408349 : Nat.Prime 1408349 := prime_cert%
  [small {17; 139},
   pock3 (1408349, 3, 1, 0, 2 ^ 2 * 17 * 139)]

theorem prime_2745098189 : Nat.Prime 2745098189 := prime_cert%
  [small {7; 13; 17},
   pock3 (2745098189, 3, 1, 13, 2 ^ 2 * 7 ^ 2 * 17)]

theorem prime_25792643401363 : Nat.Prime 25792643401363 := prime_cert%
  [small {3; 67; 277},
   pock3 (25792643401363, 3, 1, 3, 2 * 3 ^ 2 * 67 * 277)]

theorem prime_168434085820849 : Nat.Prime 168434085820849 := prime_cert%
  [small {3; 101; 137},
   pock3 (168434085820849, 11, 1, 3, 2 ^ 4 * 3 * 101 * 137)]

theorem prime_333808138537249 : Nat.Prime 333808138537249 := prime_cert%
  [small {3; 5; 67; 241},
   pock3 (333808138537249, 7, 1, 5, 2 ^ 5 * 3 * 67 * 241)]

theorem prime_424255915796187428893811 : Nat.Prime 424255915796187428893811 := prime_cert%
  [small {3; 5; 13; 181; 269},
   pock3 (32873221, 6, 1, 0, 2 ^ 2 * 3 ^ 2 * 5 * 181),
   pock3 (424255915796187428893811, 7, 1, 0, 2 * 5 * 13 * 269 * 32873221)]

theorem prime_55938637841133040901767288356452843 : Nat.Prime 55938637841133040901767288356452843 := prime_cert%
  [small {3; 5; 7; 11; 31},
   pock3 (22481, 3, 1, 3, 2 ^ 4 * 5),
   pock3 (401347, 2, 1, 7, 2 * 3 ^ 2 * 11),
   pock3 (240808201, 17, 1, 0, 2 ^ 3 * 3 * 5 ^ 2 * 401347),
   pock3 (286666230598481015826407473, 15, 1, 7, 2 ^ 4 * 3 * 7 ^ 2 * 240808201),
   pock3 (27969318920566520450883644178226421, 2, 1, 0, 2 ^ 2 * 5 * 7 * 31 * 22481 * 286666230598481015826407473),
   pock3 (55938637841133040901767288356452843, 2, 1, 0, 2 * 27969318920566520450883644178226421)]

theorem prime_335631827046798245410603730138717057 : Nat.Prime 335631827046798245410603730138717057 := prime_cert%
  [small {3; 17; 149; 569; 1949},
   pock3 (109367, 5, 1, 0, 2 * 149),
   pock3 (335631827046798245410603730138717057, 3, 1, 3, 2 ^ 7 * 17 * 569 * 1949 * 109367)]

theorem prime_1453023029482044854944519555964740294049 : Nat.Prime 1453023029482044854944519555964740294049 := prime_cert%
  [small {3; 5; 7; 13; 107; 271; 2063},
   pock3 (4127, 5, 1, 0, 2 * 2063),
   pock3 (18041, 3, 1, 3, 2 ^ 3 * 5),
   pock3 (216493, 2, 1, 0, 2 ^ 2 * 3 * 18041),
   pock3 (2934583, 5, 1, 0, 2 * 3 * 7 * 107),
   pock3 (1561512307516024940642967698779, 2, 1, 3, 2 * 3 * 13 ^ 2 * 216493 * 2934583),
   pock3 (167553393621084508180871720014384259, 2, 1, 0, 2 * 13 * 4127 * 1561512307516024940642967698779),
   pock3 (1453023029482044854944519555964740294049, 3, 1, 0, 2 ^ 5 * 271 * 167553393621084508180871720014384259)]

theorem prime_1161625406204540347970098063703363946902736086742697099 : Nat.Prime 1161625406204540347970098063703363946902736086742697099 := prime_cert%
  [small {3; 13; 43; 263; 421},
   pock3 (40534849, 7, 1, 3, 2 ^ 6 * 3 ^ 2),
   pock3 (39399873229, 6, 1, 0, 2 ^ 2 * 3 ^ 5 * 40534849),
   pock3 (1161625406204540347970098063703363946902736086742697099, 3, 1, 3, 2 * 3 * 13 * 43 * 263 * 421 * 39399873229)]

theorem prime_3138280009399679017344631051542622769205877134953845128202334345822857 : Nat.Prime 3138280009399679017344631051542622769205877134953845128202334345822857 := prime_cert%
  [small {3; 5; 7; 11; 19; 41; 59; 131; 263; 277; 577; 829},
   pock3 (8291, 2, 1, 0, 2 * 5 * 829),
   pock3 (315059, 2, 1, 0, 2 * 19 * 8291),
   pock3 (32497, 7, 1, <, 2 ^ 4 * 3),
   pock3 (137114819, 2, 1, 0, 2 * 131 * 577),
   pock3 (24680667421, 2, 1, 0, 2 ^ 2 * 3 ^ 2 * 5 * 137114819),
   pock3 (1826023859810107, 2, 1, 0, 2 * 3 * 11 * 19 * 59 * 24680667421),
   pock3 (1048137695531001419, 2, 1, 0, 2 * 7 * 41 * 1826023859810107),
   pock3 (1498334534147365637034212866579536294255395465722849561378133, 2, 1, 3, 2 ^ 2 * 263 * 32497 * 1048137695531001419),
   pock3 (3138280009399679017344631051542622769205877134953845128202334345822857, 11, 1, 0, 2 ^ 3 * 3 * 277 * 315059 * 1498334534147365637034212866579536294255395465722849561378133)]

theorem excludes_262 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%524≠262 := by
  intro h
  have hd : 2^262+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=262) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h2745098189 : 2745098189∈P := seed 2745098189 prime_2745098189 (by decide) (by decide) ((by decide +kernel : 2745098189∣2^262+1).trans hd)
  have h5 : 5∈P := seed 5 PrimeCert.prime_5 (by decide) (by decide) ((by decide +kernel : 5∣2^262+1).trans hd)
  exact dis 5 PrimeCert.prime_5 (by decide) (by decide) ((by decide +kernel : 5∣2^262+1).trans hd) 2745098189 h2745098189 (by decide +kernel)
theorem excludes_263 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%526≠263 := by
  intro h
  have hd : 2^263+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=263) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h1161625406204540347970098063703363946902736086742697099 : 1161625406204540347970098063703363946902736086742697099∈P := seed 1161625406204540347970098063703363946902736086742697099 prime_1161625406204540347970098063703363946902736086742697099 (by decide) (by decide) ((by decide +kernel : 1161625406204540347970098063703363946902736086742697099∣2^263+1).trans hd)
  exact square 5 PrimeCert.prime_5 (by decide) (by decide) 1161625406204540347970098063703363946902736086742697099 h1161625406204540347970098063703363946902736086742697099 (by decide +kernel)
theorem excludes_268 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%536≠268 := by
  intro h
  have hd : 2^268+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=268) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h333808138537249 : 333808138537249∈P := seed 333808138537249 prime_333808138537249 (by decide) (by decide) ((by decide +kernel : 333808138537249∣2^268+1).trans hd)
  exact square 5 PrimeCert.prime_5 (by decide) (by decide) 333808138537249 h333808138537249 (by decide +kernel)
theorem excludes_269 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%538≠269 := by
  intro h
  have hd : 2^269+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=269) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h424255915796187428893811 : 424255915796187428893811∈P := seed 424255915796187428893811 prime_424255915796187428893811 (by decide) (by decide) ((by decide +kernel : 424255915796187428893811∣2^269+1).trans hd)
  have h13513 : 13513∈P := step 13513 prime_13513 (by decide) (by decide) 424255915796187428893811 h424255915796187428893811 (by decide +kernel)
  have h233 : 233∈P := step 233 PrimeCert.prime_233 (by decide) (by decide) 424255915796187428893811 h424255915796187428893811 (by decide +kernel)
  exact (by decide : 13513≠424255915796187428893811) (unique 233 PrimeCert.prime_233 (by decide) (by decide) 13513 h13513 424255915796187428893811 h424255915796187428893811 (by decide +kernel) (by decide +kernel))
theorem excludes_271 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%542≠271 := by
  intro h
  have hd : 2^271+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=271) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h1453023029482044854944519555964740294049 : 1453023029482044854944519555964740294049∈P := seed 1453023029482044854944519555964740294049 prime_1453023029482044854944519555964740294049 (by decide) (by decide) ((by decide +kernel : 1453023029482044854944519555964740294049∣2^271+1).trans hd)
  exact square 5 PrimeCert.prime_5 (by decide) (by decide) 1453023029482044854944519555964740294049 h1453023029482044854944519555964740294049 (by decide +kernel)
theorem excludes_272 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%544≠272 := by
  intro h
  have hd : 2^272+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=272) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h335631827046798245410603730138717057 : 335631827046798245410603730138717057∈P := seed 335631827046798245410603730138717057 prime_335631827046798245410603730138717057 (by decide) (by decide) ((by decide +kernel : 335631827046798245410603730138717057∣2^272+1).trans hd)
  have h55938637841133040901767288356452843 : 55938637841133040901767288356452843∈P := step 55938637841133040901767288356452843 prime_55938637841133040901767288356452843 (by decide) (by decide) 335631827046798245410603730138717057 h335631827046798245410603730138717057 (by decide +kernel)
  have h65537 : 65537∈P := seed 65537 prime_65537 (by decide) (by decide) ((by decide +kernel : 65537∣2^272+1).trans hd)
  have h11 : 11∈P := step 11 PrimeCert.prime_11 (by decide) (by decide) 65537 h65537 (by decide +kernel)
  exact (by decide : 55938637841133040901767288356452843≠65537) (unique 11 PrimeCert.prime_11 (by decide) (by decide) 55938637841133040901767288356452843 h55938637841133040901767288356452843 65537 h65537 (by decide +kernel) (by decide +kernel))
theorem excludes_274 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%548≠274 := by
  intro h
  have hd : 2^274+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=274) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h168434085820849 : 168434085820849∈P := seed 168434085820849 prime_168434085820849 (by decide) (by decide) ((by decide +kernel : 168434085820849∣2^274+1).trans hd)
  exact square 5 PrimeCert.prime_5 (by decide) (by decide) 168434085820849 h168434085820849 (by decide +kernel)
theorem excludes_277 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%554≠277 := by
  intro h
  have hd : 2^277+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=277) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h3138280009399679017344631051542622769205877134953845128202334345822857 : 3138280009399679017344631051542622769205877134953845128202334345822857∈P := seed 3138280009399679017344631051542622769205877134953845128202334345822857 prime_3138280009399679017344631051542622769205877134953845128202334345822857 (by decide) (by decide) ((by decide +kernel : 3138280009399679017344631051542622769205877134953845128202334345822857∣2^277+1).trans hd)
  have h25792643401363 : 25792643401363∈P := seed 25792643401363 prime_25792643401363 (by decide) (by decide) ((by decide +kernel : 25792643401363∣2^277+1).trans hd)
  have h7 : 7∈P := step 7 PrimeCert.prime_7 (by decide) (by decide) 25792643401363 h25792643401363 (by decide +kernel)
  exact (by decide : 3138280009399679017344631051542622769205877134953845128202334345822857≠25792643401363) (unique 7 PrimeCert.prime_7 (by decide) (by decide) 3138280009399679017344631051542622769205877134953845128202334345822857 h3138280009399679017344631051542622769205877134953845128202334345822857 25792643401363 h25792643401363 (by decide +kernel) (by decide +kernel))
theorem excludes_278 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%556≠278 := by
  intro h
  have hd : 2^278+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=278) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h1408349 : 1408349∈P := seed 1408349 prime_1408349 (by decide) (by decide) ((by decide +kernel : 1408349∣2^278+1).trans hd)
  exact square 5 PrimeCert.prime_5 (by decide) (by decide) 1408349 h1408349 (by decide +kernel)
#print axioms excludes_278
end Batch13
end Erdos1052.BinarySieve
