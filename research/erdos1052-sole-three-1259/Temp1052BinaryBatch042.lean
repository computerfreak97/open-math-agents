import Temp1052BinarySmallPrimes
import OMAReductions.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1
/-! Exact binary congruence exclusions, with cube-root Pocklington certificates. -/
open OMA.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1
namespace Erdos1052.BinarySieve
set_option maxRecDepth 16000
set_option maxHeartbeats 4000000
set_option exponentiation.threshold 5000
namespace Batch42
theorem prime_12739 : Nat.Prime 12739 := prime_cert%
  [small {3; 11},
   pock3 (12739, 2, 1, 3, 2 * 3 * 11)]

theorem prime_65537 : Nat.Prime 65537 := prime_cert%
  [small {2},
   small {65537}]

theorem prime_744721 : Nat.Prime 744721 := prime_cert%
  [small {3; 5; 13},
   pock3 (744721, 33, 1, 13, 2 ^ 4 * 3 * 5)]

theorem prime_1489441 : Nat.Prime 1489441 := prime_cert%
  [small {3; 5; 7},
   pock3 (1489441, 11, 1, 7, 2 ^ 5 * 3 * 5)]

theorem prime_35908211 : Nat.Prime 35908211 := prime_cert%
  [small {5; 13; 41},
   pock3 (35908211, 6, 1, 0, 2 * 5 * 13 * 41)]

theorem prime_91185761 : Nat.Prime 91185761 := prime_cert%
  [small {3; 5; 37},
   pock3 (91185761, 15, 1, 3, 2 ^ 5 * 5 * 37)]

theorem prime_267946153 : Nat.Prime 267946153 := prime_cert%
  [small {3; 5; 41},
   pock3 (267946153, 7, 1, 5, 2 ^ 3 * 3 * 41)]

theorem prime_5442059869 : Nat.Prime 5442059869 := prime_cert%
  [small {3; 7; 421},
   pock3 (5442059869, 6, 1, 7, 2 ^ 2 * 3 * 7 * 421)]

theorem prime_72068132891 : Nat.Prime 72068132891 := prime_cert%
  [small {3; 5; 13; 859},
   pock3 (72068132891, 6, 1, 3, 2 * 5 * 13 * 859)]

theorem prime_528209783809 : Nat.Prime 528209783809 := prime_cert%
  [small {3; 7},
   pock3 (528209783809, 13, 1, 3, 2 ^ 10 * 3 * 7)]

theorem prime_7155452470451 : Nat.Prime 7155452470451 := prime_cert%
  [small {5; 7; 17; 23},
   pock3 (7155452470451, 6, 1, 7, 2 * 5 ^ 2 * 17 * 23)]

theorem prime_252182368360125289180898199073630970779 : Nat.Prime 252182368360125289180898199073630970779 := prime_cert%
  [small {3; 5; 7; 11; 139; 349; 857},
   pock3 (393247, 3, 1, 5, 2 * 3 ^ 2 * 7),
   pock3 (30140194213, 2, 1, 11, 2 ^ 2 * 3 ^ 2 * 349),
   pock3 (252182368360125289180898199073630970779, 10, 1, 0, 2 * 3 * 139 * 857 * 393247 * 30140194213)]

theorem prime_553004924366546858573851495377436601050694641 : Nat.Prime 553004924366546858573851495377436601050694641 := prime_cert%
  [small {3; 5; 281; 317; 619; 857},
   pock3 (138433, 5, 1, 3, 2 ^ 6 * 3),
   pock3 (387326934377, 3, 1, 0, 2 ^ 3 * 317 * 619),
   pock3 (553004924366546858573851495377436601050694641, 7, 1, 0, 2 ^ 4 * 3 * 5 * 281 * 857 * 138433 * 387326934377)]

theorem excludes_842 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%1684≠842 := by
  intro h
  have hd : 2^842+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=842) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h5442059869 : 5442059869∈P := seed 5442059869 prime_5442059869 (by decide) (by decide) ((by decide +kernel : 5442059869∣2^842+1).trans hd)
  have h5 : 5∈P := seed 5 PrimeCert.prime_5 (by decide) (by decide) ((by decide +kernel : 5∣2^842+1).trans hd)
  exact dis 5 PrimeCert.prime_5 (by decide) (by decide) ((by decide +kernel : 5∣2^842+1).trans hd) 5442059869 h5442059869 (by decide +kernel)
theorem excludes_844 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%1688≠844 := by
  intro h
  have hd : 2^844+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=844) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h91185761 : 91185761∈P := seed 91185761 prime_91185761 (by decide) (by decide) ((by decide +kernel : 91185761∣2^844+1).trans hd)
  have h12739 : 12739∈P := step 12739 prime_12739 (by decide) (by decide) 91185761 h91185761 (by decide +kernel)
  exact square 7 PrimeCert.prime_7 (by decide) (by decide) 12739 h12739 (by decide +kernel)
theorem excludes_848 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%1696≠848 := by
  intro h
  have hd : 2^848+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=848) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h528209783809 : 528209783809∈P := seed 528209783809 prime_528209783809 (by decide) (by decide) ((by decide +kernel : 528209783809∣2^848+1).trans hd)
  have h35908211 : 35908211∈P := step 35908211 prime_35908211 (by decide) (by decide) 528209783809 h528209783809 (by decide +kernel)
  have h65537 : 65537∈P := seed 65537 prime_65537 (by decide) (by decide) ((by decide +kernel : 65537∣2^848+1).trans hd)
  have h461 : 461∈P := step 461 PrimeCert.prime_461 (by decide) (by decide) 35908211 h35908211 (by decide +kernel)
  have h331 : 331∈P := step 331 PrimeCert.prime_331 (by decide) (by decide) 65537 h65537 (by decide +kernel)
  have h83 : 83∈P := step 83 PrimeCert.prime_83 (by decide) (by decide) 331 h331 (by decide +kernel)
  have h7 : 7∈P := step 7 PrimeCert.prime_7 (by decide) (by decide) 83 h83 (by decide +kernel)
  exact (by decide : 461≠83) (unique 7 PrimeCert.prime_7 (by decide) (by decide) 461 h461 83 h83 (by decide +kernel) (by decide +kernel))
theorem excludes_853 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%1706≠853 := by
  intro h
  have hd : 2^853+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=853) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h7155452470451 : 7155452470451∈P := seed 7155452470451 prime_7155452470451 (by decide) (by decide) ((by decide +kernel : 7155452470451∣2^853+1).trans hd)
  have h2351 : 2351∈P := step 2351 PrimeCert.prime_2351 (by decide) (by decide) 7155452470451 h7155452470451 (by decide +kernel)
  exact square 7 PrimeCert.prime_7 (by decide) (by decide) 2351 h2351 (by decide +kernel)
theorem excludes_856 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%1712≠856 := by
  intro h
  have hd : 2^856+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=856) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h1489441 : 1489441∈P := seed 1489441 prime_1489441 (by decide) (by decide) ((by decide +kernel : 1489441∣2^856+1).trans hd)
  have h744721 : 744721∈P := step 744721 prime_744721 (by decide) (by decide) 1489441 h1489441 (by decide +kernel)
  have h257 : 257∈P := seed 257 PrimeCert.prime_257 (by decide) (by decide) ((by decide +kernel : 257∣2^856+1).trans hd)
  have h43 : 43∈P := step 43 PrimeCert.prime_43 (by decide) (by decide) 257 h257 (by decide +kernel)
  have h11 : 11∈P := step 11 PrimeCert.prime_11 (by decide) (by decide) 43 h43 (by decide +kernel)
  exact (by decide : 744721≠43) (unique 11 PrimeCert.prime_11 (by decide) (by decide) 744721 h744721 43 h43 (by decide +kernel) (by decide +kernel))
theorem excludes_857 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%1714≠857 := by
  intro h
  have hd : 2^857+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=857) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h553004924366546858573851495377436601050694641 : 553004924366546858573851495377436601050694641∈P := seed 553004924366546858573851495377436601050694641 prime_553004924366546858573851495377436601050694641 (by decide) (by decide) ((by decide +kernel : 553004924366546858573851495377436601050694641∣2^857+1).trans hd)
  have h252182368360125289180898199073630970779 : 252182368360125289180898199073630970779∈P := seed 252182368360125289180898199073630970779 prime_252182368360125289180898199073630970779 (by decide) (by decide) ((by decide +kernel : 252182368360125289180898199073630970779∣2^857+1).trans hd)
  have h13 : 13∈P := step 13 PrimeCert.prime_13 (by decide) (by decide) 553004924366546858573851495377436601050694641 h553004924366546858573851495377436601050694641 (by decide +kernel)
  have h7 : 7∈P := step 7 PrimeCert.prime_7 (by decide) (by decide) 252182368360125289180898199073630970779 h252182368360125289180898199073630970779 (by decide +kernel)
  exact (by decide : 13≠252182368360125289180898199073630970779) (unique 7 PrimeCert.prime_7 (by decide) (by decide) 13 h13 252182368360125289180898199073630970779 h252182368360125289180898199073630970779 (by decide +kernel) (by decide +kernel))
theorem excludes_859 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%1718≠859 := by
  intro h
  have hd : 2^859+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=859) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h72068132891 : 72068132891∈P := seed 72068132891 prime_72068132891 (by decide) (by decide) ((by decide +kernel : 72068132891∣2^859+1).trans hd)
  have h267946153 : 267946153∈P := seed 267946153 prime_267946153 (by decide) (by decide) ((by decide +kernel : 267946153∣2^859+1).trans hd)
  have h7 : 7∈P := step 7 PrimeCert.prime_7 (by decide) (by decide) 267946153 h267946153 (by decide +kernel)
  exact (by decide : 72068132891≠267946153) (unique 7 PrimeCert.prime_7 (by decide) (by decide) 72068132891 h72068132891 267946153 h267946153 (by decide +kernel) (by decide +kernel))
#print axioms excludes_859
end Batch42
end Erdos1052.BinarySieve
