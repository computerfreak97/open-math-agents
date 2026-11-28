import Temp1052BinarySmallPrimes
import OMAReductions.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1
/-! Exact binary congruence exclusions, with cube-root Pocklington certificates. -/
open OMA.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1
namespace Erdos1052.BinarySieve
set_option maxRecDepth 16000
set_option maxHeartbeats 4000000
set_option exponentiation.threshold 5000
namespace Batch12
theorem prime_4049 : Nat.Prime 4049 := prime_cert%
  [small {11},
   pock3 (4049, 3, 1, 0, 2 ^ 4 * 11)]

theorem prime_8929 : Nat.Prime 8929 := prime_cert%
  [small {3},
   pock3 (8929, 11, 1, 0, 2 ^ 5 * 3 ^ 2)]

theorem prime_11621 : Nat.Prime 11621 := prime_cert%
  [small {5; 7},
   pock3 (11621, 2, 1, 0, 2 ^ 2 * 5 * 7)]

theorem prime_43691 : Nat.Prime 43691 := prime_cert%
  [small {5; 17},
   pock3 (43691, 6, 1, 0, 2 * 5 * 17)]

theorem prime_174763 : Nat.Prime 174763 := prime_cert%
  [small {3; 7},
   pock3 (174763, 17, 1, 7, 2 * 3 ^ 2 * 7)]

theorem prime_207481 : Nat.Prime 207481 := prime_cert%
  [small {3; 5},
   pock3 (207481, 31, 1, 3, 2 ^ 3 * 3 * 5)]

theorem prime_238451 : Nat.Prime 238451 := prime_cert%
  [small {5; 19},
   pock3 (238451, 6, 1, 0, 2 * 5 ^ 2 * 19)]

theorem prime_4442124751 : Nat.Prime 4442124751 := prime_cert%
  [small {3; 5; 7},
   pock3 (4442124751, 3, 1, 7, 2 * 3 * 5 ^ 3 * 7)]

theorem prime_37831175201 : Nat.Prime 37831175201 := prime_cert%
  [small {5; 7},
   pock3 (37831175201, 3, 1, 7, 2 ^ 5 * 5 ^ 2 * 7 ^ 2)]

theorem prime_206487726925483 : Nat.Prime 206487726925483 := prime_cert%
  [small {3; 5; 13},
   pock3 (18773, 2, 1, 5, 2 ^ 2 * 13),
   pock3 (206487726925483, 2, 1, 3, 2 * 3 ^ 2 * 18773)]

theorem prime_1238926361552897 : Nat.Prime 1238926361552897 := prime_cert%
  [small {5; 157},
   pock3 (1238926361552897, 3, 1, 5, 2 ^ 11 * 157)]

theorem prime_518144156602508243009 : Nat.Prime 518144156602508243009 := prime_cert%
  [small {3; 257; 797},
   pock3 (518144156602508243009, 3, 1, 3, 2 ^ 6 * 257 * 797)]

theorem prime_3115949925222900514664736941746248477210667 : Nat.Prime 3115949925222900514664736941746248477210667 := prime_cert%
  [small {3; 5; 7; 31; 241},
   pock3 (11657, 3, 1, 0, 2 ^ 3 * 31),
   pock3 (41593553, 5, 1, 0, 2 ^ 4 * 7 ^ 3),
   pock3 (83187107, 2, 1, 0, 2 * 41593553),
   pock3 (4991226421, 6, 1, 0, 2 ^ 2 * 3 * 5 * 83187107),
   pock3 (3115949925222900514664736941746248477210667, 3, 1, 7, 2 * 3 ^ 3 * 241 * 11657 * 4991226421)]

theorem prime_197107422273014301919781414466039325387889623676342705850752210599969 : Nat.Prime 197107422273014301919781414466039325387889623676342705850752210599969 := prime_cert%
  [small {3; 7; 11; 19; 23; 29; 31; 191; 263; 1033},
   pock3 (13640108067920568175723, 2, 1, 7, 2 * 3 ^ 3 * 11 * 19 * 23 * 29 * 263),
   pock3 (197107422273014301919781414466039325387889623676342705850752210599969, 11, 1, 3, 2 ^ 5 * 3 ^ 3 * 31 * 191 * 1033 * 13640108067920568175723)]

theorem prime_5058345723951854688505665428846313806490903121677364358901199128608233 : Nat.Prime 5058345723951854688505665428846313806490903121677364358901199128608233 := prime_cert%
  [small {3; 13; 19; 23; 47; 107; 149; 251; 2029},
   pock3 (23327, 5, 1, 0, 2 * 107),
   pock3 (606503, 5, 1, 0, 2 * 13 * 23327),
   pock3 (4835539, 2, 1, 0, 2 * 3 ^ 4 * 19),
   pock3 (1440990623, 5, 1, 0, 2 * 149 * 4835539),
   pock3 (5058345723951854688505665428846313806490903121677364358901199128608233, 15, 1, 3, 2 ^ 3 * 3 ^ 2 * 23 * 47 * 251 * 2029 * 606503 * 1440990623)]

theorem excludes_241 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%482≠241 := by
  intro h
  have hd : 2^241+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=241) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h3115949925222900514664736941746248477210667 : 3115949925222900514664736941746248477210667∈P := seed 3115949925222900514664736941746248477210667 prime_3115949925222900514664736941746248477210667 (by decide) (by decide) ((by decide +kernel : 3115949925222900514664736941746248477210667∣2^241+1).trans hd)
  have h2411 : 2411∈P := seed 2411 PrimeCert.prime_2411 (by decide) (by decide) ((by decide +kernel : 2411∣2^241+1).trans hd)
  have h67 : 67∈P := step 67 PrimeCert.prime_67 (by decide) (by decide) 2411 h2411 (by decide +kernel)
  have h17 : 17∈P := step 17 PrimeCert.prime_17 (by decide) (by decide) 3115949925222900514664736941746248477210667 h3115949925222900514664736941746248477210667 (by decide +kernel)
  exact (by decide : 67≠3115949925222900514664736941746248477210667) (unique 17 PrimeCert.prime_17 (by decide) (by decide) 67 h67 3115949925222900514664736941746248477210667 h3115949925222900514664736941746248477210667 (by decide +kernel) (by decide +kernel))
theorem excludes_244 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%488≠244 := by
  intro h
  have hd : 2^244+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=244) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h37831175201 : 37831175201∈P := seed 37831175201 prime_37831175201 (by decide) (by decide) ((by decide +kernel : 37831175201∣2^244+1).trans hd)
  have h67 : 67∈P := step 67 PrimeCert.prime_67 (by decide) (by decide) 37831175201 h37831175201 (by decide +kernel)
  have h17 : 17∈P := seed 17 PrimeCert.prime_17 (by decide) (by decide) ((by decide +kernel : 17∣2^244+1).trans hd)
  exact dis 17 PrimeCert.prime_17 (by decide) (by decide) ((by decide +kernel : 17∣2^244+1).trans hd) 67 h67 (by decide +kernel)
theorem excludes_247 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%494≠247 := by
  intro h
  have hd : 2^247+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=247) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h207481 : 207481∈P := seed 207481 prime_207481 (by decide) (by decide) ((by decide +kernel : 207481∣2^247+1).trans hd)
  have h174763 : 174763∈P := seed 174763 prime_174763 (by decide) (by decide) ((by decide +kernel : 174763∣2^247+1).trans hd)
  have h43691 : 43691∈P := step 43691 prime_43691 (by decide) (by decide) 174763 h174763 (by decide +kernel)
  have h11 : 11∈P := step 11 PrimeCert.prime_11 (by decide) (by decide) 207481 h207481 (by decide +kernel)
  exact (by decide : 43691≠207481) (unique 11 PrimeCert.prime_11 (by decide) (by decide) 43691 h43691 207481 h207481 (by decide +kernel) (by decide +kernel))
theorem excludes_248 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%496≠248 := by
  intro h
  have hd : 2^248+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=248) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h197107422273014301919781414466039325387889623676342705850752210599969 : 197107422273014301919781414466039325387889623676342705850752210599969∈P := seed 197107422273014301919781414466039325387889623676342705850752210599969 prime_197107422273014301919781414466039325387889623676342705850752210599969 (by decide) (by decide) ((by decide +kernel : 197107422273014301919781414466039325387889623676342705850752210599969∣2^248+1).trans hd)
  have h8929 : 8929∈P := seed 8929 prime_8929 (by decide) (by decide) ((by decide +kernel : 8929∣2^248+1).trans hd)
  have h5 : 5∈P := step 5 PrimeCert.prime_5 (by decide) (by decide) 8929 h8929 (by decide +kernel)
  exact (by decide : 197107422273014301919781414466039325387889623676342705850752210599969≠8929) (unique 5 PrimeCert.prime_5 (by decide) (by decide) 197107422273014301919781414466039325387889623676342705850752210599969 h197107422273014301919781414466039325387889623676342705850752210599969 8929 h8929 (by decide +kernel) (by decide +kernel))
theorem excludes_251 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%502≠251 := by
  intro h
  have hd : 2^251+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=251) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h5058345723951854688505665428846313806490903121677364358901199128608233 : 5058345723951854688505665428846313806490903121677364358901199128608233∈P := seed 5058345723951854688505665428846313806490903121677364358901199128608233 prime_5058345723951854688505665428846313806490903121677364358901199128608233 (by decide) (by decide) ((by decide +kernel : 5058345723951854688505665428846313806490903121677364358901199128608233∣2^251+1).trans hd)
  have h238451 : 238451∈P := seed 238451 prime_238451 (by decide) (by decide) ((by decide +kernel : 238451∣2^251+1).trans hd)
  have h31 : 31∈P := step 31 PrimeCert.prime_31 (by decide) (by decide) 238451 h238451 (by decide +kernel)
  exact (by decide : 5058345723951854688505665428846313806490903121677364358901199128608233≠238451) (unique 31 PrimeCert.prime_31 (by decide) (by decide) 5058345723951854688505665428846313806490903121677364358901199128608233 h5058345723951854688505665428846313806490903121677364358901199128608233 238451 h238451 (by decide +kernel) (by decide +kernel))
theorem excludes_253 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%506≠253 := by
  intro h
  have hd : 2^253+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=253) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h4049 : 4049∈P := seed 4049 prime_4049 (by decide) (by decide) ((by decide +kernel : 4049∣2^253+1).trans hd)
  exact square 5 PrimeCert.prime_5 (by decide) (by decide) 4049 h4049 (by decide +kernel)
theorem excludes_254 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%508≠254 := by
  intro h
  have hd : 2^254+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=254) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h509 : 509∈P := seed 509 PrimeCert.prime_509 (by decide) (by decide) ((by decide +kernel : 509∣2^254+1).trans hd)
  have h5 : 5∈P := seed 5 PrimeCert.prime_5 (by decide) (by decide) ((by decide +kernel : 5∣2^254+1).trans hd)
  exact dis 5 PrimeCert.prime_5 (by decide) (by decide) ((by decide +kernel : 5∣2^254+1).trans hd) 509 h509 (by decide +kernel)
theorem excludes_256 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%512≠256 := by
  intro h
  have hd : 2^256+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=256) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h1238926361552897 : 1238926361552897∈P := seed 1238926361552897 prime_1238926361552897 (by decide) (by decide) ((by decide +kernel : 1238926361552897∣2^256+1).trans hd)
  have h206487726925483 : 206487726925483∈P := step 206487726925483 prime_206487726925483 (by decide) (by decide) 1238926361552897 h1238926361552897 (by decide +kernel)
  have h4442124751 : 4442124751∈P := step 4442124751 prime_4442124751 (by decide) (by decide) 206487726925483 h206487726925483 (by decide +kernel)
  have h11621 : 11621∈P := step 11621 prime_11621 (by decide) (by decide) 206487726925483 h206487726925483 (by decide +kernel)
  have h13 : 13∈P := step 13 PrimeCert.prime_13 (by decide) (by decide) 11621 h11621 (by decide +kernel)
  exact (by decide : 4442124751≠11621) (unique 13 PrimeCert.prime_13 (by decide) (by decide) 4442124751 h4442124751 11621 h11621 (by decide +kernel) (by decide +kernel))
theorem excludes_257 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%514≠257 := by
  intro h
  have hd : 2^257+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=257) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h518144156602508243009 : 518144156602508243009∈P := seed 518144156602508243009 prime_518144156602508243009 (by decide) (by decide) ((by decide +kernel : 518144156602508243009∣2^257+1).trans hd)
  exact square 7 PrimeCert.prime_7 (by decide) (by decide) 518144156602508243009 h518144156602508243009 (by decide +kernel)
#print axioms excludes_257
end Batch12
end Erdos1052.BinarySieve
