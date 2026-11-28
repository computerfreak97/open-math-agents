import Temp1052BinarySmallPrimes
import OMAReductions.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1
/-! Exact binary congruence exclusions, with cube-root Pocklington certificates. -/
open OMA.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1
namespace Erdos1052.BinarySieve
set_option maxRecDepth 16000
set_option maxHeartbeats 4000000
set_option exponentiation.threshold 5000
namespace Batch64
theorem prime_6977 : Nat.Prime 6977 := prime_cert%
  [small {109},
   pock3 (6977, 3, 1, 0, 2 ^ 6 * 109)]

theorem prime_7699 : Nat.Prime 7699 := prime_cert%
  [small {3; 1283},
   pock3 (7699, 3, 1, 0, 2 * 3 * 1283)]

theorem prime_30937 : Nat.Prime 30937 := prime_cert%
  [small {3; 1289},
   pock3 (30937, 15, 1, 0, 2 ^ 3 * 3 * 1289)]

theorem prime_82231 : Nat.Prime 82231 := prime_cert%
  [small {3; 5; 2741},
   pock3 (82231, 7, 1, 0, 2 * 3 * 5 * 2741)]

theorem prime_179243 : Nat.Prime 179243 := prime_cert%
  [small {5; 7},
   pock3 (179243, 2, 1, 5, 2 * 7 ^ 2)]

theorem prime_3947087 : Nat.Prime 3947087 := prime_cert%
  [small {5; 11; 13},
   pock3 (3947087, 5, 1, 5, 2 * 11 * 13)]

theorem prime_9679121 : Nat.Prime 9679121 := prime_cert%
  [small {5; 11},
   pock3 (9679121, 3, 1, 5, 2 ^ 4 * 5 * 11)]

theorem prime_62248793 : Nat.Prime 62248793 := prime_cert%
  [small {3; 61},
   pock3 (62248793, 3, 1, 3, 2 ^ 3 * 61)]

theorem prime_144563093 : Nat.Prime 144563093 := prime_cert%
  [small {83; 647},
   pock3 (144563093, 3, 1, 0, 2 ^ 2 * 83 * 647)]

theorem prime_155752053019 : Nat.Prime 155752053019 := prime_cert%
  [small {3; 577; 1297},
   pock3 (155752053019, 3, 1, 0, 2 * 3 * 577 * 1297)]

theorem prime_16981242584548819 : Nat.Prime 16981242584548819 := prime_cert%
  [small {3; 379; 1291},
   pock3 (16981242584548819, 3, 1, 3, 2 * 3 * 379 * 1291)]

theorem prime_40397701481598169 : Nat.Prime 40397701481598169 := prime_cert%
  [small {3; 7; 19; 31; 41; 1291},
   pock3 (2859264479, 7, 1, 3, 2 * 7 * 31 * 41),
   pock3 (434608200809, 3, 1, 0, 2 ^ 3 * 19 * 2859264479),
   pock3 (40397701481598169, 13, 1, 0, 2 ^ 3 * 3 ^ 2 * 1291 * 434608200809)]

theorem prime_5926025872693688636842717229 : Nat.Prime 5926025872693688636842717229 := prime_cert%
  [small {3; 43; 113; 643; 1487},
   pock3 (8923, 2, 1, 0, 2 * 3 * 1487),
   pock3 (5926025872693688636842717229, 3, 1, 3, 2 ^ 2 * 43 * 113 * 643 * 8923)]

theorem prime_21897398672203334389113642866350814506105455358655550314191801140307 : Nat.Prime 21897398672203334389113642866350814506105455358655550314191801140307 := prime_cert%
  [small {3; 5; 7; 11; 13; 19; 23; 83; 109; 1039; 1297; 1811},
   pock3 (8697313013, 2, 1, 0, 2 ^ 2 * 23 * 1811),
   pock3 (41541299, 2, 1, 3, 2 * 1039),
   pock3 (19597, 2, 1, 0, 2 ^ 2 * 3 * 23),
   pock3 (16921, 17, 1, 3, 2 ^ 3 * 3 ^ 2),
   pock3 (101527, 5, 1, 0, 2 * 3 * 16921),
   pock3 (14967941255900049406094198030516767, 3, 1, 5, 2 * 3 * 11 * 19 * 19597 * 101527),
   pock3 (58734201488151793869513633071747793709, 2, 1, 0, 2 ^ 2 * 3 ^ 2 * 109 * 14967941255900049406094198030516767),
   pock3 (107736004747989686712609737823727119360423790130597, 2, 1, 0, 2 ^ 2 * 7 * 19 * 83 * 41541299 * 58734201488151793869513633071747793709),
   pock3 (21897398672203334389113642866350814506105455358655550314191801140307, 7, 1, 0, 2 * 3 ^ 2 * 7 * 11 * 13 * 1297 * 8697313013 * 107736004747989686712609737823727119360423790130597)]

theorem excludes_1282 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%2564≠1282 := by
  intro h
  have hd : 2^1282+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=1282) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h62248793 : 62248793∈P := seed 62248793 prime_62248793 (by decide) (by decide) ((by decide +kernel : 62248793∣2^1282+1).trans hd)
  have h6977 : 6977∈P := step 6977 prime_6977 (by decide) (by decide) 62248793 h62248793 (by decide +kernel)
  have h1163 : 1163∈P := step 1163 PrimeCert.prime_1163 (by decide) (by decide) 6977 h6977 (by decide +kernel)
  have h97 : 97∈P := step 97 PrimeCert.prime_97 (by decide) (by decide) 1163 h1163 (by decide +kernel)
  exact square 7 PrimeCert.prime_7 (by decide) (by decide) 97 h97 (by decide +kernel)
theorem excludes_1283 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%2566≠1283 := by
  intro h
  have hd : 2^1283+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=1283) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h7699 : 7699∈P := seed 7699 prime_7699 (by decide) (by decide) ((by decide +kernel : 7699∣2^1283+1).trans hd)
  exact square 5 PrimeCert.prime_5 (by decide) (by decide) 7699 h7699 (by decide +kernel)
theorem excludes_1286 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%2572≠1286 := by
  intro h
  have hd : 2^1286+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=1286) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h5926025872693688636842717229 : 5926025872693688636842717229∈P := seed 5926025872693688636842717229 prime_5926025872693688636842717229 (by decide) (by decide) ((by decide +kernel : 5926025872693688636842717229∣2^1286+1).trans hd)
  have h5 : 5∈P := seed 5 PrimeCert.prime_5 (by decide) (by decide) ((by decide +kernel : 5∣2^1286+1).trans hd)
  exact dis 5 PrimeCert.prime_5 (by decide) (by decide) ((by decide +kernel : 5∣2^1286+1).trans hd) 5926025872693688636842717229 h5926025872693688636842717229 (by decide +kernel)
theorem excludes_1289 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%2578≠1289 := by
  intro h
  have hd : 2^1289+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=1289) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h30937 : 30937∈P := seed 30937 prime_30937 (by decide) (by decide) ((by decide +kernel : 30937∣2^1289+1).trans hd)
  have h499 : 499∈P := step 499 PrimeCert.prime_499 (by decide) (by decide) 30937 h30937 (by decide +kernel)
  exact square 5 PrimeCert.prime_5 (by decide) (by decide) 499 h499 (by decide +kernel)
theorem excludes_1291 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%2582≠1291 := by
  intro h
  have hd : 2^1291+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=1291) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h40397701481598169 : 40397701481598169∈P := seed 40397701481598169 prime_40397701481598169 (by decide) (by decide) ((by decide +kernel : 40397701481598169∣2^1291+1).trans hd)
  have h16981242584548819 : 16981242584548819∈P := seed 16981242584548819 prime_16981242584548819 (by decide) (by decide) ((by decide +kernel : 16981242584548819∣2^1291+1).trans hd)
  have h5 : 5∈P := step 5 PrimeCert.prime_5 (by decide) (by decide) 16981242584548819 h16981242584548819 (by decide +kernel)
  exact (by decide : 40397701481598169≠16981242584548819) (unique 5 PrimeCert.prime_5 (by decide) (by decide) 40397701481598169 h40397701481598169 16981242584548819 h16981242584548819 (by decide +kernel) (by decide +kernel))
theorem excludes_1294 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%2588≠1294 := by
  intro h
  have hd : 2^1294+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=1294) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h144563093 : 144563093∈P := seed 144563093 prime_144563093 (by decide) (by decide) ((by decide +kernel : 144563093∣2^1294+1).trans hd)
  have h9679121 : 9679121∈P := seed 9679121 prime_9679121 (by decide) (by decide) ((by decide +kernel : 9679121∣2^1294+1).trans hd)
  have h179243 : 179243∈P := step 179243 prime_179243 (by decide) (by decide) 9679121 h9679121 (by decide +kernel)
  have h13 : 13∈P := step 13 PrimeCert.prime_13 (by decide) (by decide) 144563093 h144563093 (by decide +kernel)
  exact (by decide : 179243≠144563093) (unique 13 PrimeCert.prime_13 (by decide) (by decide) 179243 h179243 144563093 h144563093 (by decide +kernel) (by decide +kernel))
theorem excludes_1297 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%2594≠1297 := by
  intro h
  have hd : 2^1297+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=1297) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h21897398672203334389113642866350814506105455358655550314191801140307 : 21897398672203334389113642866350814506105455358655550314191801140307∈P := seed 21897398672203334389113642866350814506105455358655550314191801140307 prime_21897398672203334389113642866350814506105455358655550314191801140307 (by decide) (by decide) ((by decide +kernel : 21897398672203334389113642866350814506105455358655550314191801140307∣2^1297+1).trans hd)
  have h155752053019 : 155752053019∈P := seed 155752053019 prime_155752053019 (by decide) (by decide) ((by decide +kernel : 155752053019∣2^1297+1).trans hd)
  have h3947087 : 3947087∈P := step 3947087 prime_3947087 (by decide) (by decide) 155752053019 h155752053019 (by decide +kernel)
  have h82231 : 82231∈P := step 82231 prime_82231 (by decide) (by decide) 3947087 h3947087 (by decide +kernel)
  have h73 : 73∈P := step 73 PrimeCert.prime_73 (by decide) (by decide) 21897398672203334389113642866350814506105455358655550314191801140307 h21897398672203334389113642866350814506105455358655550314191801140307 (by decide +kernel)
  have h37 : 37∈P := step 37 PrimeCert.prime_37 (by decide) (by decide) 73 h73 (by decide +kernel)
  have h19 : 19∈P := step 19 PrimeCert.prime_19 (by decide) (by decide) 82231 h82231 (by decide +kernel)
  exact (by decide : 37≠82231) (unique 19 PrimeCert.prime_19 (by decide) (by decide) 37 h37 82231 h82231 (by decide +kernel) (by decide +kernel))
#print axioms excludes_1297
end Batch64
end Erdos1052.BinarySieve
