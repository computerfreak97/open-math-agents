import Temp1052BinarySmallPrimes
import OMAReductions.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1
/-! Exact binary congruence exclusions, with cube-root Pocklington certificates. -/
open OMA.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1
namespace Erdos1052.BinarySieve
set_option maxRecDepth 16000
set_option maxHeartbeats 4000000
set_option exponentiation.threshold 5000
namespace Batch32
theorem prime_21881 : Nat.Prime 21881 := prime_cert%
  [small {5; 7},
   pock3 (21881, 3, 1, 7, 2 ^ 3 * 5)]

theorem prime_67219 : Nat.Prime 67219 := prime_cert%
  [small {3; 11; 17},
   pock3 (67219, 11, 1, 11, 2 * 3 * 17)]

theorem prime_87523 : Nat.Prime 87523 := prime_cert%
  [small {3; 29},
   pock3 (87523, 2, 1, 3, 2 * 3 * 29)]

theorem prime_284689 : Nat.Prime 284689 := prime_cert%
  [small {3},
   pock3 (284689, 7, 1, 0, 2 ^ 4 * 3 ^ 3)]

theorem prime_4570409 : Nat.Prime 4570409 := prime_cert%
  [small {647},
   pock3 (4570409, 3, 1, 0, 2 ^ 3 * 647)]

theorem prime_9021769 : Nat.Prime 9021769 := prime_cert%
  [small {3; 7; 83},
   pock3 (9021769, 17, 1, 0, 2 ^ 3 * 3 * 7 * 83)]

theorem prime_28322881 : Nat.Prime 28322881 := prime_cert%
  [small {3; 5; 11},
   pock3 (28322881, 7, 1, 11, 2 ^ 6 * 3 * 5)]

theorem prime_47402561 : Nat.Prime 47402561 := prime_cert%
  [small {5; 41},
   pock3 (47402561, 11, 1, 0, 2 ^ 6 * 5 * 41)]

theorem prime_12550478467 : Nat.Prime 12550478467 := prime_cert%
  [small {3; 59; 653},
   pock3 (12550478467, 3, 1, 0, 2 * 3 * 59 * 653)]

theorem prime_1081756861144651 : Nat.Prime 1081756861144651 := prime_cert%
  [small {3; 5; 53; 643},
   pock3 (1081756861144651, 14, 1, 5, 2 * 3 ^ 2 * 5 ^ 2 * 53 * 643)]

theorem prime_506060190832207779694850270816882633281 : Nat.Prime 506060190832207779694850270816882633281 := prime_cert%
  [small {3; 5; 7; 41; 1213},
   pock3 (10099, 2, 1, 3, 2 * 3 ^ 3),
   pock3 (107813198851, 3, 1, 0, 2 * 3 * 5 ^ 2 * 7 * 1213),
   pock3 (506060190832207779694850270816882633281, 11, 1, 0, 2 ^ 6 * 3 * 5 * 41 * 10099 * 107813198851)]

theorem prime_18795947089943685289042850201861326689719641302766796883477502913493254840480457593719603600834006204492522841 : Nat.Prime 18795947089943685289042850201861326689719641302766796883477502913493254840480457593719603600834006204492522841 := prime_cert%
  [small {3; 5; 7; 11; 17; 37; 641; 797},
   pock3 (21407, 5, 1, 0, 2 * 7 * 11),
   pock3 (4027031058508877, 2, 1, 3, 2 ^ 2 * 11 * 21407),
   pock3 (4783, 6, 1, 0, 2 * 3 * 797),
   pock3 (16763, 2, 1, 0, 2 * 17 ^ 2),
   pock3 (185453320581850752144685397, 2, 1, 3, 2 ^ 2 * 37 * 4783 * 16763),
   pock3 (18795947089943685289042850201861326689719641302766796883477502913493254840480457593719603600834006204492522841, 3, 1, 3, 2 ^ 3 * 5 * 641 * 4027031058508877 * 185453320581850752144685397)]

theorem excludes_641 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%1282≠641 := by
  intro h
  have hd : 2^641+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=641) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h18795947089943685289042850201861326689719641302766796883477502913493254840480457593719603600834006204492522841 : 18795947089943685289042850201861326689719641302766796883477502913493254840480457593719603600834006204492522841∈P := seed 18795947089943685289042850201861326689719641302766796883477502913493254840480457593719603600834006204492522841 prime_18795947089943685289042850201861326689719641302766796883477502913493254840480457593719603600834006204492522841 (by decide) (by decide) ((by decide +kernel : 18795947089943685289042850201861326689719641302766796883477502913493254840480457593719603600834006204492522841∣2^641+1).trans hd)
  exact square 13 PrimeCert.prime_13 (by decide) (by decide) 18795947089943685289042850201861326689719641302766796883477502913493254840480457593719603600834006204492522841 h18795947089943685289042850201861326689719641302766796883477502913493254840480457593719603600834006204492522841 (by decide +kernel)
theorem excludes_643 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%1286≠643 := by
  intro h
  have hd : 2^643+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=643) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h1081756861144651 : 1081756861144651∈P := seed 1081756861144651 prime_1081756861144651 (by decide) (by decide) ((by decide +kernel : 1081756861144651∣2^643+1).trans hd)
  have h87523 : 87523∈P := step 87523 prime_87523 (by decide) (by decide) 1081756861144651 h1081756861144651 (by decide +kernel)
  have h21881 : 21881∈P := step 21881 prime_21881 (by decide) (by decide) 87523 h87523 (by decide +kernel)
  have h7 : 7∈P := step 7 PrimeCert.prime_7 (by decide) (by decide) 1081756861144651 h1081756861144651 (by decide +kernel)
  exact (by decide : 21881≠1081756861144651) (unique 7 PrimeCert.prime_7 (by decide) (by decide) 21881 h21881 1081756861144651 h1081756861144651 (by decide +kernel) (by decide +kernel))
theorem excludes_647 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%1294≠647 := by
  intro h
  have hd : 2^647+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=647) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h9021769 : 9021769∈P := seed 9021769 prime_9021769 (by decide) (by decide) ((by decide +kernel : 9021769∣2^647+1).trans hd)
  have h4570409 : 4570409∈P := seed 4570409 prime_4570409 (by decide) (by decide) ((by decide +kernel : 4570409∣2^647+1).trans hd)
  have h5 : 5∈P := step 5 PrimeCert.prime_5 (by decide) (by decide) 4570409 h4570409 (by decide +kernel)
  exact (by decide : 9021769≠4570409) (unique 5 PrimeCert.prime_5 (by decide) (by decide) 9021769 h9021769 4570409 h4570409 (by decide +kernel) (by decide +kernel))
theorem excludes_652 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%1304≠652 := by
  intro h
  have hd : 2^652+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=652) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h28322881 : 28322881∈P := seed 28322881 prime_28322881 (by decide) (by decide) ((by decide +kernel : 28322881∣2^652+1).trans hd)
  exact square 7 PrimeCert.prime_7 (by decide) (by decide) 28322881 h28322881 (by decide +kernel)
theorem excludes_653 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%1306≠653 := by
  intro h
  have hd : 2^653+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=653) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h12550478467 : 12550478467∈P := seed 12550478467 prime_12550478467 (by decide) (by decide) ((by decide +kernel : 12550478467∣2^653+1).trans hd)
  have h1307 : 1307∈P := seed 1307 PrimeCert.prime_1307 (by decide) (by decide) ((by decide +kernel : 1307∣2^653+1).trans hd)
  have h109 : 109∈P := step 109 PrimeCert.prime_109 (by decide) (by decide) 1307 h1307 (by decide +kernel)
  have h11 : 11∈P := step 11 PrimeCert.prime_11 (by decide) (by decide) 12550478467 h12550478467 (by decide +kernel)
  exact (by decide : 109≠12550478467) (unique 11 PrimeCert.prime_11 (by decide) (by decide) 109 h109 12550478467 h12550478467 (by decide +kernel) (by decide +kernel))
theorem excludes_656 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%1312≠656 := by
  intro h
  have hd : 2^656+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=656) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h506060190832207779694850270816882633281 : 506060190832207779694850270816882633281∈P := seed 506060190832207779694850270816882633281 prime_506060190832207779694850270816882633281 (by decide) (by decide) ((by decide +kernel : 506060190832207779694850270816882633281∣2^656+1).trans hd)
  have h47402561 : 47402561∈P := seed 47402561 prime_47402561 (by decide) (by decide) ((by decide +kernel : 47402561∣2^656+1).trans hd)
  have h17 : 17∈P := step 17 PrimeCert.prime_17 (by decide) (by decide) 47402561 h47402561 (by decide +kernel)
  exact (by decide : 506060190832207779694850270816882633281≠47402561) (unique 17 PrimeCert.prime_17 (by decide) (by decide) 506060190832207779694850270816882633281 h506060190832207779694850270816882633281 47402561 h47402561 (by decide +kernel) (by decide +kernel))
theorem excludes_659 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%1318≠659 := by
  intro h
  have hd : 2^659+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=659) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h284689 : 284689∈P := seed 284689 prime_284689 (by decide) (by decide) ((by decide +kernel : 284689∣2^659+1).trans hd)
  have h67219 : 67219∈P := seed 67219 prime_67219 (by decide) (by decide) ((by decide +kernel : 67219∣2^659+1).trans hd)
  have h5 : 5∈P := step 5 PrimeCert.prime_5 (by decide) (by decide) 67219 h67219 (by decide +kernel)
  exact (by decide : 284689≠67219) (unique 5 PrimeCert.prime_5 (by decide) (by decide) 284689 h284689 67219 h67219 (by decide +kernel) (by decide +kernel))
#print axioms excludes_659
end Batch32
end Erdos1052.BinarySieve
