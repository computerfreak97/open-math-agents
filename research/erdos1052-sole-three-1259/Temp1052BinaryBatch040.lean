import Temp1052BinarySmallPrimes
import OMAReductions.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1
/-! Exact binary congruence exclusions, with cube-root Pocklington certificates. -/
open OMA.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1
namespace Erdos1052.BinarySieve
set_option maxRecDepth 16000
set_option maxHeartbeats 4000000
set_option exponentiation.threshold 5000
namespace Batch40
theorem prime_3209 : Nat.Prime 3209 := prime_cert%
  [small {401},
   pock3 (3209, 3, 1, 0, 2 ^ 3 * 401)]

theorem prime_4909 : Nat.Prime 4909 := prime_cert%
  [small {3; 409},
   pock3 (4909, 6, 1, 0, 2 ^ 2 * 3 * 409)]

theorem prime_14563 : Nat.Prime 14563 := prime_cert%
  [small {3; 809},
   pock3 (14563, 3, 1, 0, 2 * 3 ^ 2 * 809)]

theorem prime_601897 : Nat.Prime 601897 := prime_cert%
  [small {3; 31},
   pock3 (601897, 17, 1, 0, 2 ^ 3 * 3 * 31)]

theorem prime_7102927740195899 : Nat.Prime 7102927740195899 := prime_cert%
  [small {3; 13; 41; 811},
   pock3 (7102927740195899, 6, 1, 3, 2 * 13 * 41 * 811)]

theorem excludes_802 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%1604≠802 := by
  intro h
  have hd : 2^802+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=802) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h3209 : 3209∈P := seed 3209 prime_3209 (by decide) (by decide) ((by decide +kernel : 3209∣2^802+1).trans hd)
  have h5 : 5∈P := seed 5 PrimeCert.prime_5 (by decide) (by decide) ((by decide +kernel : 5∣2^802+1).trans hd)
  exact dis 5 PrimeCert.prime_5 (by decide) (by decide) ((by decide +kernel : 5∣2^802+1).trans hd) 3209 h3209 (by decide +kernel)
theorem excludes_809 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%1618≠809 := by
  intro h
  have hd : 2^809+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=809) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h601897 : 601897∈P := seed 601897 prime_601897 (by decide) (by decide) ((by decide +kernel : 601897∣2^809+1).trans hd)
  have h14563 : 14563∈P := seed 14563 prime_14563 (by decide) (by decide) ((by decide +kernel : 14563∣2^809+1).trans hd)
  have h11 : 11∈P := step 11 PrimeCert.prime_11 (by decide) (by decide) 14563 h14563 (by decide +kernel)
  exact (by decide : 601897≠14563) (unique 11 PrimeCert.prime_11 (by decide) (by decide) 601897 h601897 14563 h14563 (by decide +kernel) (by decide +kernel))
theorem excludes_811 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%1622≠811 := by
  intro h
  have hd : 2^811+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=811) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h7102927740195899 : 7102927740195899∈P := seed 7102927740195899 prime_7102927740195899 (by decide) (by decide) ((by decide +kernel : 7102927740195899∣2^811+1).trans hd)
  exact square 5 PrimeCert.prime_5 (by decide) (by decide) 7102927740195899 h7102927740195899 (by decide +kernel)
theorem excludes_818 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%1636≠818 := by
  intro h
  have hd : 2^818+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=818) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h4909 : 4909∈P := seed 4909 prime_4909 (by decide) (by decide) ((by decide +kernel : 4909∣2^818+1).trans hd)
  have h5 : 5∈P := seed 5 PrimeCert.prime_5 (by decide) (by decide) ((by decide +kernel : 5∣2^818+1).trans hd)
  exact dis 5 PrimeCert.prime_5 (by decide) (by decide) ((by decide +kernel : 5∣2^818+1).trans hd) 4909 h4909 (by decide +kernel)
#print axioms excludes_818
end Batch40
end Erdos1052.BinarySieve
