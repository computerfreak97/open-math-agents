import Temp1052BinarySmallPrimes
import OMAReductions.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1
/-! Exact binary congruence exclusions, with cube-root Pocklington certificates. -/
open OMA.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1
namespace Erdos1052.BinarySieve
set_option maxRecDepth 16000
set_option maxHeartbeats 4000000
set_option exponentiation.threshold 5000
namespace Batch62
theorem prime_3539 : Nat.Prime 3539 := prime_cert%
  [small {29},
   pock3 (3539, 2, 1, 0, 2 * 29)]

theorem prime_5009 : Nat.Prime 5009 := prime_cert%
  [small {313},
   pock3 (5009, 3, 1, 0, 2 ^ 4 * 313)]

theorem prime_42467 : Nat.Prime 42467 := prime_cert%
  [small {17; 1249},
   pock3 (42467, 5, 1, 0, 2 * 17 * 1249)]

theorem prime_1988170086631 : Nat.Prime 1988170086631 := prime_cert%
  [small {3; 5; 7; 13; 457},
   pock3 (1988170086631, 6, 1, 0, 2 * 3 * 5 * 7 * 13 * 457)]

theorem prime_721315994374961 : Nat.Prime 721315994374961 := prime_cert%
  [small {3; 5; 7; 13; 311},
   pock3 (301997921, 3, 1, 13, 2 ^ 5 * 5 * 7),
   pock3 (28991800417, 10, 1, 0, 2 ^ 5 * 3 * 301997921),
   pock3 (721315994374961, 3, 1, 0, 2 ^ 4 * 5 * 311 * 28991800417)]

theorem prime_6059942424051287 : Nat.Prime 6059942424051287 := prime_cert%
  [small {3; 83; 983},
   pock3 (3727, 3, 1, 0, 2 * 3 ^ 4),
   pock3 (59005559, 7, 1, 3, 2 * 983),
   pock3 (439827436787, 2, 1, 0, 2 * 3727 * 59005559),
   pock3 (6059942424051287, 5, 1, 0, 2 * 83 ^ 2 * 439827436787)]

theorem prime_28681711822293529 : Nat.Prime 28681711822293529 := prime_cert%
  [small {3; 19; 41; 313},
   pock3 (28681711822293529, 11, 1, 3, 2 ^ 3 * 3 * 19 * 41 * 313)]

theorem prime_57363423644587057 : Nat.Prime 57363423644587057 := prime_cert%
  [small {3; 5; 19; 41; 313},
   pock3 (57363423644587057, 11, 1, 5, 2 ^ 4 * 3 * 19 * 41 * 313)]

theorem prime_2024020769633129857 : Nat.Prime 2024020769633129857 := prime_cert%
  [small {3; 83; 157},
   pock3 (2024020769633129857, 5, 1, 3, 2 ^ 7 * 3 * 83 * 157)]

theorem prime_496556598069752920725106299217 : Nat.Prime 496556598069752920725106299217 := prime_cert%
  [small {3; 5; 7; 11; 13; 29; 311},
   pock3 (2528160493, 2, 1, 7, 2 ^ 2 * 3 * 11 * 13),
   pock3 (1147015093297836328688293, 2, 1, 5, 2 ^ 2 * 3 * 2528160493),
   pock3 (496556598069752920725106299217, 5, 1, 0, 2 ^ 4 * 3 * 29 * 311 * 1147015093297836328688293)]

theorem excludes_1244 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%2488≠1244 := by
  intro h
  have hd : 2^1244+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=1244) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h496556598069752920725106299217 : 496556598069752920725106299217∈P := seed 496556598069752920725106299217 prime_496556598069752920725106299217 (by decide) (by decide) ((by decide +kernel : 496556598069752920725106299217∣2^1244+1).trans hd)
  have h721315994374961 : 721315994374961∈P := seed 721315994374961 prime_721315994374961 (by decide) (by decide) ((by decide +kernel : 721315994374961∣2^1244+1).trans hd)
  have h7 : 7∈P := step 7 PrimeCert.prime_7 (by decide) (by decide) 721315994374961 h721315994374961 (by decide +kernel)
  exact (by decide : 496556598069752920725106299217≠721315994374961) (unique 7 PrimeCert.prime_7 (by decide) (by decide) 496556598069752920725106299217 h496556598069752920725106299217 721315994374961 h721315994374961 (by decide +kernel) (by decide +kernel))
theorem excludes_1249 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%2498≠1249 := by
  intro h
  have hd : 2^1249+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=1249) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h42467 : 42467∈P := seed 42467 prime_42467 (by decide) (by decide) ((by decide +kernel : 42467∣2^1249+1).trans hd)
  have h3539 : 3539∈P := step 3539 prime_3539 (by decide) (by decide) 42467 h42467 (by decide +kernel)
  have h59 : 59∈P := step 59 PrimeCert.prime_59 (by decide) (by decide) 3539 h3539 (by decide +kernel)
  have h5 : 5∈P := step 5 PrimeCert.prime_5 (by decide) (by decide) 3539 h3539 (by decide +kernel)
  exact (by decide : 59≠3539) (unique 5 PrimeCert.prime_5 (by decide) (by decide) 59 h59 3539 h3539 (by decide +kernel) (by decide +kernel))
theorem excludes_1252 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%2504≠1252 := by
  intro h
  have hd : 2^1252+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=1252) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h57363423644587057 : 57363423644587057∈P := seed 57363423644587057 prime_57363423644587057 (by decide) (by decide) ((by decide +kernel : 57363423644587057∣2^1252+1).trans hd)
  have h28681711822293529 : 28681711822293529∈P := step 28681711822293529 prime_28681711822293529 (by decide) (by decide) 57363423644587057 h57363423644587057 (by decide +kernel)
  have h5009 : 5009∈P := seed 5009 prime_5009 (by decide) (by decide) ((by decide +kernel : 5009∣2^1252+1).trans hd)
  have h5 : 5∈P := step 5 PrimeCert.prime_5 (by decide) (by decide) 5009 h5009 (by decide +kernel)
  exact (by decide : 28681711822293529≠5009) (unique 5 PrimeCert.prime_5 (by decide) (by decide) 28681711822293529 h28681711822293529 5009 h5009 (by decide +kernel) (by decide +kernel))
theorem excludes_1256 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%2512≠1256 := by
  intro h
  have hd : 2^1256+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=1256) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h2024020769633129857 : 2024020769633129857∈P := seed 2024020769633129857 prime_2024020769633129857 (by decide) (by decide) ((by decide +kernel : 2024020769633129857∣2^1256+1).trans hd)
  have h6059942424051287 : 6059942424051287∈P := step 6059942424051287 prime_6059942424051287 (by decide) (by decide) 2024020769633129857 h2024020769633129857 (by decide +kernel)
  have h1988170086631 : 1988170086631∈P := step 1988170086631 prime_1988170086631 (by decide) (by decide) 6059942424051287 h6059942424051287 (by decide +kernel)
  have h257 : 257∈P := seed 257 PrimeCert.prime_257 (by decide) (by decide) ((by decide +kernel : 257∣2^1256+1).trans hd)
  exact dis 257 PrimeCert.prime_257 (by decide) (by decide) ((by decide +kernel : 257∣2^1256+1).trans hd) 1988170086631 h1988170086631 (by decide +kernel)
#print axioms excludes_1256
end Batch62
end Erdos1052.BinarySieve
