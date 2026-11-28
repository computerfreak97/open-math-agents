import Temp1052BinarySmallPrimes
import OMAReductions.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1
/-! Exact binary congruence exclusions, with cube-root Pocklington certificates. -/
open OMA.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1
namespace Erdos1052.BinarySieve
set_option maxRecDepth 16000
set_option maxHeartbeats 4000000
set_option exponentiation.threshold 5000
namespace Batch68
theorem prime_10889 : Nat.Prime 10889 := prime_cert%
  [small {1361},
   pock3 (10889, 3, 1, 0, 2 ^ 3 * 1361)]

theorem prime_56711 : Nat.Prime 56711 := prime_cert%
  [small {5; 53},
   pock3 (56711, 7, 1, 0, 2 * 5 * 53)]

theorem prime_1951402384429 : Nat.Prime 1951402384429 := prime_cert%
  [small {3; 7; 41; 317},
   pock3 (1951402384429, 14, 1, 0, 2 ^ 2 * 3 * 7 * 41 * 317)]

theorem prime_18101258329085891 : Nat.Prime 18101258329085891 := prime_cert%
  [small {3; 5; 7; 79; 1367},
   pock3 (18101258329085891, 6, 1, 3, 2 * 5 * 7 * 79 * 1367)]

theorem prime_339882140463445759 : Nat.Prime 339882140463445759 := prime_cert%
  [small {3; 5},
   pock3 (143551, 3, 1, 0, 2 * 3 ^ 2 * 5 ^ 2),
   pock3 (25839181, 2, 1, 0, 2 ^ 2 * 3 ^ 2 * 5 * 143551),
   pock3 (339882140463445759, 6, 1, 3, 2 * 3 * 25839181)]

theorem prime_542204060920476295985452379 : Nat.Prime 542204060920476295985452379 := prime_cert%
  [small {3; 11; 17; 73; 919; 1373},
   pock3 (20219, 2, 1, 0, 2 * 11 * 919),
   pock3 (97743643, 2, 1, 0, 2 * 3 * 17 * 73),
   pock3 (542204060920476295985452379, 6, 1, 0, 2 * 1373 * 20219 * 97743643)]

theorem excludes_1361 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%2722≠1361 := by
  intro h
  have hd : 2^1361+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=1361) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h10889 : 10889∈P := seed 10889 prime_10889 (by decide) (by decide) ((by decide +kernel : 10889∣2^1361+1).trans hd)
  exact square 11 PrimeCert.prime_11 (by decide) (by decide) 10889 h10889 (by decide +kernel)
theorem excludes_1366 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%2732≠1366 := by
  intro h
  have hd : 2^1366+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=1366) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h1951402384429 : 1951402384429∈P := seed 1951402384429 prime_1951402384429 (by decide) (by decide) ((by decide +kernel : 1951402384429∣2^1366+1).trans hd)
  have h5 : 5∈P := seed 5 PrimeCert.prime_5 (by decide) (by decide) ((by decide +kernel : 5∣2^1366+1).trans hd)
  exact dis 5 PrimeCert.prime_5 (by decide) (by decide) ((by decide +kernel : 5∣2^1366+1).trans hd) 1951402384429 h1951402384429 (by decide +kernel)
theorem excludes_1367 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%2734≠1367 := by
  intro h
  have hd : 2^1367+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=1367) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h18101258329085891 : 18101258329085891∈P := seed 18101258329085891 prime_18101258329085891 (by decide) (by decide) ((by decide +kernel : 18101258329085891∣2^1367+1).trans hd)
  have h56711 : 56711∈P := step 56711 prime_56711 (by decide) (by decide) 18101258329085891 h18101258329085891 (by decide +kernel)
  have h67 : 67∈P := step 67 PrimeCert.prime_67 (by decide) (by decide) 18101258329085891 h18101258329085891 (by decide +kernel)
  have h17 : 17∈P := step 17 PrimeCert.prime_17 (by decide) (by decide) 67 h67 (by decide +kernel)
  exact (by decide : 56711≠67) (unique 17 PrimeCert.prime_17 (by decide) (by decide) 56711 h56711 67 h67 (by decide +kernel) (by decide +kernel))
theorem excludes_1373 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%2746≠1373 := by
  intro h
  have hd : 2^1373+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=1373) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h542204060920476295985452379 : 542204060920476295985452379∈P := seed 542204060920476295985452379 prime_542204060920476295985452379 (by decide) (by decide) ((by decide +kernel : 542204060920476295985452379∣2^1373+1).trans hd)
  have h339882140463445759 : 339882140463445759∈P := step 339882140463445759 prime_339882140463445759 (by decide) (by decide) 542204060920476295985452379 h542204060920476295985452379 (by decide +kernel)
  have h5 : 5∈P := step 5 PrimeCert.prime_5 (by decide) (by decide) 542204060920476295985452379 h542204060920476295985452379 (by decide +kernel)
  exact (by decide : 339882140463445759≠542204060920476295985452379) (unique 5 PrimeCert.prime_5 (by decide) (by decide) 339882140463445759 h339882140463445759 542204060920476295985452379 h542204060920476295985452379 (by decide +kernel) (by decide +kernel))
#print axioms excludes_1373
end Batch68
end Erdos1052.BinarySieve
