import Temp1052BinarySmallPrimes
import OMAReductions.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1
/-! Exact binary congruence exclusions, with cube-root Pocklington certificates. -/
open OMA.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1
namespace Erdos1052.BinarySieve
set_option maxRecDepth 16000
set_option maxHeartbeats 4000000
set_option exponentiation.threshold 5000
namespace Batch22
theorem prime_5449 : Nat.Prime 5449 := prime_cert%
  [small {3},
   pock3 (5449, 7, 1, 3, 2 ^ 3 * 3)]

theorem prime_12647 : Nat.Prime 12647 := prime_cert%
  [small {29},
   pock3 (6323, 2, 1, 0, 2 * 29),
   pock3 (12647, 5, 1, 0, 2 * 6323)]

theorem prime_95768689 : Nat.Prime 95768689 := prime_cert%
  [small {3; 5; 23},
   pock3 (95768689, 31, 1, 5, 2 ^ 4 * 3 * 23)]

theorem prime_30500013280577 : Nat.Prime 30500013280577 := prime_cert%
  [small {3; 7; 43},
   pock3 (30500013280577, 3, 1, 3, 2 ^ 6 * 7 ^ 2 * 43)]

theorem prime_2036829768181123 : Nat.Prime 2036829768181123 := prime_cert%
  [small {3; 7; 443; 991},
   pock3 (2280659653, 2, 1, 0, 2 ^ 2 * 3 ^ 4 * 991),
   pock3 (766301643409, 51, 1, 0, 2 ^ 4 * 3 * 7 * 2280659653),
   pock3 (2036829768181123, 3, 1, 0, 2 * 3 * 443 * 766301643409)]

theorem prime_89646976570911679053829 : Nat.Prime 89646976570911679053829 := prime_cert%
  [small {3; 5; 7; 47; 449},
   pock3 (61141, 6, 1, 5, 2 ^ 2 * 3 * 5),
   pock3 (2567923, 3, 1, 0, 2 * 3 * 7 * 61141),
   pock3 (89646976570911679053829, 2, 1, 0, 2 ^ 2 * 3 ^ 3 * 47 * 449 * 2567923)]

theorem prime_179293953141823358107657 : Nat.Prime 179293953141823358107657 := prime_cert%
  [small {3; 5; 7; 47; 449},
   pock3 (61141, 6, 1, 5, 2 ^ 2 * 3 * 5),
   pock3 (2567923, 3, 1, 0, 2 * 3 * 7 * 61141),
   pock3 (179293953141823358107657, 5, 1, 0, 2 ^ 3 * 3 ^ 3 * 47 * 449 * 2567923)]

theorem prime_6885357560205319573060633896800918448254904729193 : Nat.Prime 6885357560205319573060633896800918448254904729193 := prime_cert%
  [small {3; 7; 19; 31; 127; 457},
   pock3 (4903, 3, 1, 0, 2 * 3 * 19),
   pock3 (45957593887, 3, 1, 0, 2 * 3 * 127 * 4903),
   pock3 (25644337388947, 2, 1, 0, 2 * 3 ^ 2 * 31 * 45957593887),
   pock3 (6885357560205319573060633896800918448254904729193, 5, 1, 7, 2 ^ 3 * 3 ^ 2 * 457 * 25644337388947)]

theorem prime_3200877854760201765189686240178650665787305384308641898388890911033891323416400473331390370691357659 : Nat.Prime 3200877854760201765189686240178650665787305384308641898388890911033891323416400473331390370691357659 := prime_cert%
  [small {3; 5; 7; 19; 23; 29; 53; 449; 761; 1601; 1987; 2309},
   pock3 (5843, 2, 1, 3, 2 * 23),
   pock3 (31793, 3, 1, 0, 2 ^ 4 * 1987),
   pock3 (1017377, 3, 1, 0, 2 ^ 5 * 31793),
   pock3 (6089, 3, 1, 0, 2 ^ 3 * 761),
   pock3 (340897, 5, 1, 7, 2 ^ 5 * 3),
   pock3 (921989, 2, 1, 3, 2 ^ 2 * 53),
   pock3 (58607582861, 2, 1, 3, 2 ^ 2 * 5 * 1601),
   pock3 (45343195484548472371220286062342504938903469285525524125150365670825478359089413327, 3, 1, 3, 2 * 3 * 2309 * 6089 * 340897 * 921989 * 58607582861),
   pock3 (1107146980619603308214759543357947935533443076911202427788954485802097904716847441497198697, 5, 1, 0, 2 ^ 3 * 3 * 1017377 * 45343195484548472371220286062342504938903469285525524125150365670825478359089413327),
   pock3 (3200877854760201765189686240178650665787305384308641898388890911033891323416400473331390370691357659, 6, 1, 0, 2 * 19 * 29 * 449 * 5843 * 1107146980619603308214759543357947935533443076911202427788954485802097904716847441497198697)]

theorem excludes_443 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%886≠443 := by
  intro h
  have hd : 2^443+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=443) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h2036829768181123 : 2036829768181123∈P := seed 2036829768181123 prime_2036829768181123 (by decide) (by decide) ((by decide +kernel : 2036829768181123∣2^443+1).trans hd)
  exact square 7 PrimeCert.prime_7 (by decide) (by decide) 2036829768181123 h2036829768181123 (by decide +kernel)
theorem excludes_446 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%892≠446 := by
  intro h
  have hd : 2^446+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=446) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h95768689 : 95768689∈P := seed 95768689 prime_95768689 (by decide) (by decide) ((by decide +kernel : 95768689∣2^446+1).trans hd)
  have h5 : 5∈P := seed 5 PrimeCert.prime_5 (by decide) (by decide) ((by decide +kernel : 5∣2^446+1).trans hd)
  exact dis 5 PrimeCert.prime_5 (by decide) (by decide) ((by decide +kernel : 5∣2^446+1).trans hd) 95768689 h95768689 (by decide +kernel)
theorem excludes_449 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%898≠449 := by
  intro h
  have hd : 2^449+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=449) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h3200877854760201765189686240178650665787305384308641898388890911033891323416400473331390370691357659 : 3200877854760201765189686240178650665787305384308641898388890911033891323416400473331390370691357659∈P := seed 3200877854760201765189686240178650665787305384308641898388890911033891323416400473331390370691357659 prime_3200877854760201765189686240178650665787305384308641898388890911033891323416400473331390370691357659 (by decide) (by decide) ((by decide +kernel : 3200877854760201765189686240178650665787305384308641898388890911033891323416400473331390370691357659∣2^449+1).trans hd)
  have h179293953141823358107657 : 179293953141823358107657∈P := seed 179293953141823358107657 prime_179293953141823358107657 (by decide) (by decide) ((by decide +kernel : 179293953141823358107657∣2^449+1).trans hd)
  have h89646976570911679053829 : 89646976570911679053829∈P := step 89646976570911679053829 prime_89646976570911679053829 (by decide) (by decide) 179293953141823358107657 h179293953141823358107657 (by decide +kernel)
  have h5 : 5∈P := step 5 PrimeCert.prime_5 (by decide) (by decide) 3200877854760201765189686240178650665787305384308641898388890911033891323416400473331390370691357659 h3200877854760201765189686240178650665787305384308641898388890911033891323416400473331390370691357659 (by decide +kernel)
  exact (by decide : 89646976570911679053829≠3200877854760201765189686240178650665787305384308641898388890911033891323416400473331390370691357659) (unique 5 PrimeCert.prime_5 (by decide) (by decide) 89646976570911679053829 h89646976570911679053829 3200877854760201765189686240178650665787305384308641898388890911033891323416400473331390370691357659 h3200877854760201765189686240178650665787305384308641898388890911033891323416400473331390370691357659 (by decide +kernel) (by decide +kernel))
theorem excludes_452 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%904≠452 := by
  intro h
  have hd : 2^452+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=452) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h30500013280577 : 30500013280577∈P := seed 30500013280577 prime_30500013280577 (by decide) (by decide) ((by decide +kernel : 30500013280577∣2^452+1).trans hd)
  have h12647 : 12647∈P := step 12647 prime_12647 (by decide) (by decide) 30500013280577 h30500013280577 (by decide +kernel)
  have h17 : 17∈P := seed 17 PrimeCert.prime_17 (by decide) (by decide) ((by decide +kernel : 17∣2^452+1).trans hd)
  exact dis 17 PrimeCert.prime_17 (by decide) (by decide) ((by decide +kernel : 17∣2^452+1).trans hd) 12647 h12647 (by decide +kernel)
theorem excludes_454 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%908≠454 := by
  intro h
  have hd : 2^454+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=454) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h5449 : 5449∈P := seed 5449 prime_5449 (by decide) (by decide) ((by decide +kernel : 5449∣2^454+1).trans hd)
  exact square 5 PrimeCert.prime_5 (by decide) (by decide) 5449 h5449 (by decide +kernel)
theorem excludes_457 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%914≠457 := by
  intro h
  have hd : 2^457+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=457) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h6885357560205319573060633896800918448254904729193 : 6885357560205319573060633896800918448254904729193∈P := seed 6885357560205319573060633896800918448254904729193 prime_6885357560205319573060633896800918448254904729193 (by decide) (by decide) ((by decide +kernel : 6885357560205319573060633896800918448254904729193∣2^457+1).trans hd)
  have h1451 : 1451∈P := step 1451 PrimeCert.prime_1451 (by decide) (by decide) 6885357560205319573060633896800918448254904729193 h6885357560205319573060633896800918448254904729193 (by decide +kernel)
  exact square 11 PrimeCert.prime_11 (by decide) (by decide) 1451 h1451 (by decide +kernel)
theorem excludes_458 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%916≠458 := by
  intro h
  have hd : 2^458+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=458) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h2749 : 2749∈P := seed 2749 PrimeCert.prime_2749 (by decide) (by decide) ((by decide +kernel : 2749∣2^458+1).trans hd)
  exact square 5 PrimeCert.prime_5 (by decide) (by decide) 2749 h2749 (by decide +kernel)
#print axioms excludes_458
end Batch22
end Erdos1052.BinarySieve
