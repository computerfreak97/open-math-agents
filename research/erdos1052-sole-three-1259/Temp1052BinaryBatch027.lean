import Temp1052BinarySmallPrimes
import OMAReductions.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1
/-! Exact binary congruence exclusions, with cube-root Pocklington certificates. -/
open OMA.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1
namespace Erdos1052.BinarySieve
set_option maxRecDepth 16000
set_option maxHeartbeats 4000000
set_option exponentiation.threshold 5000
namespace Batch27
theorem prime_4159 : Nat.Prime 4159 := prime_cert%
  [small {3},
   pock3 (4159, 3, 1, 0, 2 * 3 ^ 3)]

theorem prime_124769 : Nat.Prime 124769 := prime_cert%
  [small {3; 7},
   pock3 (124769, 3, 1, 3, 2 ^ 5 * 7)]

theorem prime_38226289 : Nat.Prime 38226289 := prime_cert%
  [small {3; 137},
   pock3 (38226289, 7, 1, 0, 2 ^ 4 * 3 * 137)]

theorem prime_1533926272849 : Nat.Prime 1533926272849 := prime_cert%
  [small {3; 17; 547},
   pock3 (1533926272849, 7, 1, 17, 2 ^ 4 * 3 * 547)]

theorem prime_84163674336698854450433 : Nat.Prime 84163674336698854450433 := prime_cert%
  [small {3; 11; 31; 193; 281},
   pock3 (84163674336698854450433, 3, 1, 3, 2 ^ 8 * 11 * 31 * 193 * 281)]

theorem prime_104167755499168696693743867494211841 : Nat.Prime 104167755499168696693743867494211841 := prime_cert%
  [small {3; 5; 17; 271},
   pock3 (426331, 2, 1, 17, 2 * 3 ^ 3 * 5),
   pock3 (104167755499168696693743867494211841, 39, 1, 5, 2 ^ 8 * 3 ^ 5 * 5 * 271 * 426331)]

theorem prime_1716319040365034397790860195913303021663915471096474850983729 : Nat.Prime 1716319040365034397790860195913303021663915471096474850983729 := prime_cert%
  [small {3; 5; 83; 131; 139},
   pock3 (363710497, 5, 1, 3, 2 ^ 5 * 3 * 131),
   pock3 (571640921, 3, 1, 3, 2 ^ 3 * 5 * 83),
   pock3 (833452462819, 2, 1, 0, 2 * 3 ^ 6 * 571640921),
   pock3 (1716319040365034397790860195913303021663915471096474850983729, 17, 1, 3, 2 ^ 4 * 3 ^ 2 * 139 * 363710497 * 833452462819)]

theorem excludes_541 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%1082≠541 := by
  intro h
  have hd : 2^541+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=541) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h84163674336698854450433 : 84163674336698854450433∈P := seed 84163674336698854450433 prime_84163674336698854450433 (by decide) (by decide) ((by decide +kernel : 84163674336698854450433∣2^541+1).trans hd)
  exact square 7 PrimeCert.prime_7 (by decide) (by decide) 84163674336698854450433 h84163674336698854450433 (by decide +kernel)
theorem excludes_542 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%1084≠542 := by
  intro h
  have hd : 2^542+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=542) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h104167755499168696693743867494211841 : 104167755499168696693743867494211841∈P := seed 104167755499168696693743867494211841 prime_104167755499168696693743867494211841 (by decide) (by decide) ((by decide +kernel : 104167755499168696693743867494211841∣2^542+1).trans hd)
  have h397 : 397∈P := step 397 PrimeCert.prime_397 (by decide) (by decide) 104167755499168696693743867494211841 h104167755499168696693743867494211841 (by decide +kernel)
  have h199 : 199∈P := step 199 PrimeCert.prime_199 (by decide) (by decide) 397 h397 (by decide +kernel)
  exact square 5 PrimeCert.prime_5 (by decide) (by decide) 199 h199 (by decide +kernel)
theorem excludes_547 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%1094≠547 := by
  intro h
  have hd : 2^547+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=547) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h1533926272849 : 1533926272849∈P := seed 1533926272849 prime_1533926272849 (by decide) (by decide) ((by decide +kernel : 1533926272849∣2^547+1).trans hd)
  exact square 5 PrimeCert.prime_5 (by decide) (by decide) 1533926272849 h1533926272849 (by decide +kernel)
theorem excludes_548 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%1096≠548 := by
  intro h
  have hd : 2^548+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=548) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h38226289 : 38226289∈P := seed 38226289 prime_38226289 (by decide) (by decide) ((by decide +kernel : 38226289∣2^548+1).trans hd)
  exact square 19 PrimeCert.prime_19 (by decide) (by decide) 38226289 h38226289 (by decide +kernel)
theorem excludes_554 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%1108≠554 := by
  intro h
  have hd : 2^554+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=554) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h1109 : 1109∈P := seed 1109 PrimeCert.prime_1109 (by decide) (by decide) ((by decide +kernel : 1109∣2^554+1).trans hd)
  have h5 : 5∈P := seed 5 PrimeCert.prime_5 (by decide) (by decide) ((by decide +kernel : 5∣2^554+1).trans hd)
  exact dis 5 PrimeCert.prime_5 (by decide) (by decide) ((by decide +kernel : 5∣2^554+1).trans hd) 1109 h1109 (by decide +kernel)
theorem excludes_556 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%1112≠556 := by
  intro h
  have hd : 2^556+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=556) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h1716319040365034397790860195913303021663915471096474850983729 : 1716319040365034397790860195913303021663915471096474850983729∈P := seed 1716319040365034397790860195913303021663915471096474850983729 prime_1716319040365034397790860195913303021663915471096474850983729 (by decide) (by decide) ((by decide +kernel : 1716319040365034397790860195913303021663915471096474850983729∣2^556+1).trans hd)
  exact square 7 PrimeCert.prime_7 (by decide) (by decide) 1716319040365034397790860195913303021663915471096474850983729 h1716319040365034397790860195913303021663915471096474850983729 (by decide +kernel)
theorem excludes_557 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%1114≠557 := by
  intro h
  have hd : 2^557+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=557) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h124769 : 124769∈P := seed 124769 prime_124769 (by decide) (by decide) ((by decide +kernel : 124769∣2^557+1).trans hd)
  have h4159 : 4159∈P := step 4159 prime_4159 (by decide) (by decide) 124769 h124769 (by decide +kernel)
  have h5 : 5∈P := step 5 PrimeCert.prime_5 (by decide) (by decide) 124769 h124769 (by decide +kernel)
  exact (by decide : 4159≠124769) (unique 5 PrimeCert.prime_5 (by decide) (by decide) 4159 h4159 124769 h124769 (by decide +kernel) (by decide +kernel))
#print axioms excludes_557
end Batch27
end Erdos1052.BinarySieve
