import Temp1052BinarySmallPrimes
import OMAReductions.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1
/-! Exact binary congruence exclusions, with cube-root Pocklington certificates. -/
open OMA.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1
namespace Erdos1052.BinarySieve
set_option maxRecDepth 16000
set_option maxHeartbeats 4000000
set_option exponentiation.threshold 5000
namespace Batch46
theorem prime_74561 : Nat.Prime 74561 := prime_cert%
  [small {5},
   pock3 (74561, 3, 1, 0, 2 ^ 6 * 5)]

theorem prime_252181 : Nat.Prime 252181 := prime_cert%
  [small {3},
   pock3 (252181, 6, 1, 3, 2 ^ 2 * 3 ^ 3)]

theorem prime_1372981 : Nat.Prime 1372981 := prime_cert%
  [small {3; 5; 7},
   pock3 (1372981, 26, 1, 0, 2 ^ 2 * 3 * 5 * 7 ^ 2)]

theorem prime_7278269 : Nat.Prime 7278269 := prime_cert%
  [small {3; 461},
   pock3 (7278269, 2, 1, 3, 2 ^ 2 * 461)]

theorem prime_20795779 : Nat.Prime 20795779 := prime_cert%
  [small {3; 137},
   pock3 (20795779, 3, 1, 0, 2 * 3 ^ 4 * 137)]

theorem prime_40172939 : Nat.Prime 40172939 := prime_cert%
  [small {7; 13; 17},
   pock3 (40172939, 6, 1, 7, 2 * 13 * 17)]

theorem prime_92273133899101 : Nat.Prime 92273133899101 := prime_cert%
  [small {3; 5; 7; 11; 463},
   pock3 (92273133899101, 6, 1, 0, 2 ^ 2 * 3 * 5 ^ 2 * 7 * 11 * 463)]

theorem prime_389593452245969 : Nat.Prime 389593452245969 := prime_cert%
  [small {3; 11; 929; 983},
   pock3 (595694069, 2, 1, 3, 2 ^ 2 * 983),
   pock3 (26210539037, 2, 1, 0, 2 ^ 2 * 11 * 595694069),
   pock3 (389593452245969, 3, 1, 0, 2 ^ 4 * 929 * 26210539037)]

theorem prime_3844815826238691055385197298596714515071097181 : Nat.Prime 3844815826238691055385197298596714515071097181 := prime_cert%
  [small {3; 5; 19; 463; 877; 883},
   pock3 (362863, 3, 1, 3, 2 * 3 ^ 2 * 19),
   pock3 (23563237, 2, 1, 0, 2 ^ 2 * 3 * 877),
   pock3 (3844815826238691055385197298596714515071097181, 6, 1, 3, 2 ^ 2 * 3 ^ 2 * 5 * 463 * 883 * 362863 * 23563237)]

theorem excludes_922 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%1844≠922 := by
  intro h
  have hd : 2^922+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=922) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h7278269 : 7278269∈P := seed 7278269 prime_7278269 (by decide) (by decide) ((by decide +kernel : 7278269∣2^922+1).trans hd)
  have h5 : 5∈P := seed 5 PrimeCert.prime_5 (by decide) (by decide) ((by decide +kernel : 5∣2^922+1).trans hd)
  exact dis 5 PrimeCert.prime_5 (by decide) (by decide) ((by decide +kernel : 5∣2^922+1).trans hd) 7278269 h7278269 (by decide +kernel)
theorem excludes_926 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%1852≠926 := by
  intro h
  have hd : 2^926+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=926) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h3844815826238691055385197298596714515071097181 : 3844815826238691055385197298596714515071097181∈P := seed 3844815826238691055385197298596714515071097181 prime_3844815826238691055385197298596714515071097181 (by decide) (by decide) ((by decide +kernel : 3844815826238691055385197298596714515071097181∣2^926+1).trans hd)
  have h92273133899101 : 92273133899101∈P := seed 92273133899101 prime_92273133899101 (by decide) (by decide) ((by decide +kernel : 92273133899101∣2^926+1).trans hd)
  have h13 : 13∈P := step 13 PrimeCert.prime_13 (by decide) (by decide) 92273133899101 h92273133899101 (by decide +kernel)
  exact (by decide : 3844815826238691055385197298596714515071097181≠92273133899101) (unique 13 PrimeCert.prime_13 (by decide) (by decide) 3844815826238691055385197298596714515071097181 h3844815826238691055385197298596714515071097181 92273133899101 h92273133899101 (by decide +kernel) (by decide +kernel))
theorem excludes_929 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%1858≠929 := by
  intro h
  have hd : 2^929+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=929) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h389593452245969 : 389593452245969∈P := seed 389593452245969 prime_389593452245969 (by decide) (by decide) ((by decide +kernel : 389593452245969∣2^929+1).trans hd)
  exact square 7 PrimeCert.prime_7 (by decide) (by decide) 389593452245969 h389593452245969 (by decide +kernel)
theorem excludes_932 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%1864≠932 := by
  intro h
  have hd : 2^932+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=932) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h74561 : 74561∈P := seed 74561 prime_74561 (by decide) (by decide) ((by decide +kernel : 74561∣2^932+1).trans hd)
  exact square 17 PrimeCert.prime_17 (by decide) (by decide) 74561 h74561 (by decide +kernel)
theorem excludes_934 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%1868≠934 := by
  intro h
  have hd : 2^934+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=934) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h1372981 : 1372981∈P := seed 1372981 prime_1372981 (by decide) (by decide) ((by decide +kernel : 1372981∣2^934+1).trans hd)
  have h252181 : 252181∈P := seed 252181 prime_252181 (by decide) (by decide) ((by decide +kernel : 252181∣2^934+1).trans hd)
  have h13 : 13∈P := step 13 PrimeCert.prime_13 (by decide) (by decide) 1372981 h1372981 (by decide +kernel)
  have h7 : 7∈P := step 7 PrimeCert.prime_7 (by decide) (by decide) 252181 h252181 (by decide +kernel)
  exact (by decide : 13≠252181) (unique 7 PrimeCert.prime_7 (by decide) (by decide) 13 h13 252181 h252181 (by decide +kernel) (by decide +kernel))
theorem excludes_937 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%1874≠937 := by
  intro h
  have hd : 2^937+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=937) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h40172939 : 40172939∈P := seed 40172939 prime_40172939 (by decide) (by decide) ((by decide +kernel : 40172939∣2^937+1).trans hd)
  have h20795779 : 20795779∈P := seed 20795779 prime_20795779 (by decide) (by decide) ((by decide +kernel : 20795779∣2^937+1).trans hd)
  have h5 : 5∈P := step 5 PrimeCert.prime_5 (by decide) (by decide) 20795779 h20795779 (by decide +kernel)
  exact (by decide : 40172939≠20795779) (unique 5 PrimeCert.prime_5 (by decide) (by decide) 40172939 h40172939 20795779 h20795779 (by decide +kernel) (by decide +kernel))
#print axioms excludes_937
end Batch46
end Erdos1052.BinarySieve
