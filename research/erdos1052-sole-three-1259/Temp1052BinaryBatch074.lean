import Temp1052BinarySmallPrimes
import OMAReductions.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1
/-! Exact binary congruence exclusions, with cube-root Pocklington certificates. -/
open OMA.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1
namespace Erdos1052.BinarySieve
set_option maxRecDepth 16000
set_option maxHeartbeats 4000000
set_option exponentiation.threshold 5000
namespace Batch74
theorem prime_3581 : Nat.Prime 3581 := prime_cert%
  [small {3; 5},
   pock3 (3581, 2, 1, 3, 2 ^ 2 * 5)]

theorem prime_35809 : Nat.Prime 35809 := prime_cert%
  [small {3},
   pock3 (35809, 13, 1, 3, 2 ^ 5 * 3)]

theorem prime_145139 : Nat.Prime 145139 := prime_cert%
  [small {3; 7},
   pock3 (145139, 6, 1, 3, 2 * 7 ^ 2)]

theorem prime_296243 : Nat.Prime 296243 := prime_cert%
  [small {3; 17},
   pock3 (8713, 5, 1, 0, 2 ^ 3 * 3 ^ 2),
   pock3 (296243, 2, 1, 0, 2 * 17 * 8713)]

theorem prime_321193 : Nat.Prime 321193 := prime_cert%
  [small {3; 5},
   pock3 (321193, 5, 1, 5, 2 ^ 3 * 3 ^ 3)]

theorem prime_391249 : Nat.Prime 391249 := prime_cert%
  [small {3; 5},
   pock3 (391249, 7, 1, 5, 2 ^ 4 * 3 ^ 2)]

theorem prime_14084963 : Nat.Prime 14084963 := prime_cert%
  [small {53; 89},
   pock3 (14084963, 5, 1, 0, 2 * 53 * 89)]

theorem prime_31994243 : Nat.Prime 31994243 := prime_cert%
  [small {3; 7; 23},
   pock3 (31994243, 5, 1, 3, 2 * 7 * 23)]

theorem prime_79853479 : Nat.Prime 79853479 := prime_cert%
  [small {3; 2657},
   pock3 (79853479, 6, 1, 0, 2 * 3 * 2657)]

theorem prime_260683037 : Nat.Prime 260683037 := prime_cert%
  [small {3; 239},
   pock3 (260683037, 3, 1, 3, 2 ^ 2 * 239)]

theorem prime_958241747 : Nat.Prime 958241747 := prime_cert%
  [small {3; 7; 11},
   pock3 (958241747, 5, 1, 3, 2 * 7 ^ 2 * 11)]

theorem prime_12344417513 : Nat.Prime 12344417513 := prime_cert%
  [small {7; 1489},
   pock3 (12344417513, 5, 1, 0, 2 ^ 3 * 7 ^ 2 * 1489)]

theorem prime_353669333641009 : Nat.Prime 353669333641009 := prime_cert%
  [small {3; 7; 11; 31},
   pock3 (353669333641009, 41, 1, 7, 2 ^ 4 * 3 * 7 * 11 * 31)]

theorem prime_8830204633638259 : Nat.Prime 8830204633638259 := prime_cert%
  [small {3; 7; 13; 173; 193},
   pock3 (8830204633638259, 10, 1, 7, 2 * 3 * 13 * 173 * 193)]

theorem prime_98860422229961209 : Nat.Prime 98860422229961209 := prime_cert%
  [small {3; 5; 23; 1489; 2971},
   pock3 (2766409845253, 5, 1, 5, 2 ^ 2 * 3 * 23 * 2971),
   pock3 (98860422229961209, 19, 1, 0, 2 ^ 3 * 3 * 1489 * 2766409845253)]

theorem prime_1621459614616558933 : Nat.Prime 1621459614616558933 := prime_cert%
  [small {3; 379; 421},
   pock3 (6823, 3, 1, 0, 2 * 3 ^ 2 * 379),
   pock3 (1621459614616558933, 5, 1, 3, 2 ^ 2 * 3 * 421 * 6823)]

theorem prime_1111108114646495282502321422339 : Nat.Prime 1111108114646495282502321422339 := prime_cert%
  [small {3; 5; 7; 13; 691; 1483},
   pock3 (6911, 7, 1, 0, 2 * 5 * 691),
   pock3 (41467, 14, 1, 0, 2 * 3 * 6911),
   pock3 (700883, 5, 1, 3, 2 * 7 * 13),
   pock3 (1111108114646495282502321422339, 6, 1, 0, 2 * 13 * 1483 * 41467 * 700883)]

theorem prime_63692221826794255917133955030902395336411146374867 : Nat.Prime 63692221826794255917133955030902395336411146374867 := prime_cert%
  [small {3; 5; 7; 71; 89},
   pock3 (17375471, 7, 1, 0, 2 * 5 * 7 * 89),
   pock3 (22402631, 11, 1, 3, 2 * 5 * 71),
   pock3 (63692221826794255917133955030902395336411146374867, 2, 1, 3, 2 * 3 ^ 7 * 17375471 * 22402631)]

theorem prime_764306661921531071005607460370828744036933756498403 : Nat.Prime 764306661921531071005607460370828744036933756498403 := prime_cert%
  [small {3; 5; 7; 139; 751; 1487},
   pock3 (51421, 2, 1, 3, 2 ^ 2 * 3 * 5),
   pock3 (53515817728591, 3, 1, 3, 2 * 3 * 5 * 7 * 751),
   pock3 (764306661921531071005607460370828744036933756498403, 5, 1, 7, 2 * 7 * 139 * 1487 * 51421 * 53515817728591)]

theorem excludes_1481 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%2962≠1481 := by
  intro h
  have hd : 2^1481+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=1481) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h8830204633638259 : 8830204633638259∈P := seed 8830204633638259 prime_8830204633638259 (by decide) (by decide) ((by decide +kernel : 8830204633638259∣2^1481+1).trans hd)
  have h145139 : 145139∈P := seed 145139 prime_145139 (by decide) (by decide) ((by decide +kernel : 145139∣2^1481+1).trans hd)
  have h5 : 5∈P := step 5 PrimeCert.prime_5 (by decide) (by decide) 145139 h145139 (by decide +kernel)
  exact (by decide : 8830204633638259≠145139) (unique 5 PrimeCert.prime_5 (by decide) (by decide) 8830204633638259 h8830204633638259 145139 h145139 (by decide +kernel) (by decide +kernel))
theorem excludes_1483 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%2966≠1483 := by
  intro h
  have hd : 2^1483+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=1483) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h1111108114646495282502321422339 : 1111108114646495282502321422339∈P := seed 1111108114646495282502321422339 prime_1111108114646495282502321422339 (by decide) (by decide) ((by decide +kernel : 1111108114646495282502321422339∣2^1483+1).trans hd)
  have h1621459614616558933 : 1621459614616558933∈P := step 1621459614616558933 prime_1621459614616558933 (by decide) (by decide) 1111108114646495282502321422339 h1111108114646495282502321422339 (by decide +kernel)
  have h31994243 : 31994243∈P := seed 31994243 prime_31994243 (by decide) (by decide) ((by decide +kernel : 31994243∣2^1483+1).trans hd)
  have h296243 : 296243∈P := step 296243 prime_296243 (by decide) (by decide) 31994243 h31994243 (by decide +kernel)
  have h13 : 13∈P := step 13 PrimeCert.prime_13 (by decide) (by decide) 296243 h296243 (by decide +kernel)
  have h7 : 7∈P := step 7 PrimeCert.prime_7 (by decide) (by decide) 1621459614616558933 h1621459614616558933 (by decide +kernel)
  exact (by decide : 13≠1621459614616558933) (unique 7 PrimeCert.prime_7 (by decide) (by decide) 13 h13 1621459614616558933 h1621459614616558933 (by decide +kernel) (by decide +kernel))
theorem excludes_1486 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%2972≠1486 := by
  intro h
  have hd : 2^1486+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=1486) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h260683037 : 260683037∈P := seed 260683037 prime_260683037 (by decide) (by decide) ((by decide +kernel : 260683037∣2^1486+1).trans hd)
  exact square 7 PrimeCert.prime_7 (by decide) (by decide) 260683037 h260683037 (by decide +kernel)
theorem excludes_1487 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%2974≠1487 := by
  intro h
  have hd : 2^1487+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=1487) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h764306661921531071005607460370828744036933756498403 : 764306661921531071005607460370828744036933756498403∈P := seed 764306661921531071005607460370828744036933756498403 prime_764306661921531071005607460370828744036933756498403 (by decide) (by decide) ((by decide +kernel : 764306661921531071005607460370828744036933756498403∣2^1487+1).trans hd)
  have h63692221826794255917133955030902395336411146374867 : 63692221826794255917133955030902395336411146374867∈P := step 63692221826794255917133955030902395336411146374867 prime_63692221826794255917133955030902395336411146374867 (by decide) (by decide) 764306661921531071005607460370828744036933756498403 h764306661921531071005607460370828744036933756498403 (by decide +kernel)
  have h321193 : 321193∈P := seed 321193 prime_321193 (by decide) (by decide) ((by decide +kernel : 321193∣2^1487+1).trans hd)
  have h41 : 41∈P := step 41 PrimeCert.prime_41 (by decide) (by decide) 321193 h321193 (by decide +kernel)
  have h7 : 7∈P := step 7 PrimeCert.prime_7 (by decide) (by decide) 41 h41 (by decide +kernel)
  exact (by decide : 63692221826794255917133955030902395336411146374867≠41) (unique 7 PrimeCert.prime_7 (by decide) (by decide) 63692221826794255917133955030902395336411146374867 h63692221826794255917133955030902395336411146374867 41 h41 (by decide +kernel) (by decide +kernel))
theorem excludes_1489 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%2978≠1489 := by
  intro h
  have hd : 2^1489+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=1489) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h98860422229961209 : 98860422229961209∈P := seed 98860422229961209 prime_98860422229961209 (by decide) (by decide) ((by decide +kernel : 98860422229961209∣2^1489+1).trans hd)
  have h12344417513 : 12344417513∈P := seed 12344417513 prime_12344417513 (by decide) (by decide) ((by decide +kernel : 12344417513∣2^1489+1).trans hd)
  have h13 : 13∈P := step 13 PrimeCert.prime_13 (by decide) (by decide) 12344417513 h12344417513 (by decide +kernel)
  exact (by decide : 98860422229961209≠12344417513) (unique 13 PrimeCert.prime_13 (by decide) (by decide) 98860422229961209 h98860422229961209 12344417513 h12344417513 (by decide +kernel) (by decide +kernel))
theorem excludes_1492 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%2984≠1492 := by
  intro h
  have hd : 2^1492+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=1492) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h35809 : 35809∈P := seed 35809 prime_35809 (by decide) (by decide) ((by decide +kernel : 35809∣2^1492+1).trans hd)
  have h3581 : 3581∈P := step 3581 prime_3581 (by decide) (by decide) 35809 h35809 (by decide +kernel)
  have h199 : 199∈P := step 199 PrimeCert.prime_199 (by decide) (by decide) 3581 h3581 (by decide +kernel)
  exact square 5 PrimeCert.prime_5 (by decide) (by decide) 199 h199 (by decide +kernel)
theorem excludes_1493 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%2986≠1493 := by
  intro h
  have hd : 2^1493+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=1493) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h14084963 : 14084963∈P := seed 14084963 prime_14084963 (by decide) (by decide) ((by decide +kernel : 14084963∣2^1493+1).trans hd)
  have h391249 : 391249∈P := step 391249 prime_391249 (by decide) (by decide) 14084963 h14084963 (by decide +kernel)
  exact square 5 PrimeCert.prime_5 (by decide) (by decide) 391249 h391249 (by decide +kernel)
theorem excludes_1499 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%2998≠1499 := by
  intro h
  have hd : 2^1499+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=1499) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h353669333641009 : 353669333641009∈P := seed 353669333641009 prime_353669333641009 (by decide) (by decide) ((by decide +kernel : 353669333641009∣2^1499+1).trans hd)
  have h958241747 : 958241747∈P := seed 958241747 prime_958241747 (by decide) (by decide) ((by decide +kernel : 958241747∣2^1499+1).trans hd)
  have h79853479 : 79853479∈P := step 79853479 prime_79853479 (by decide) (by decide) 958241747 h958241747 (by decide +kernel)
  have h5 : 5∈P := step 5 PrimeCert.prime_5 (by decide) (by decide) 353669333641009 h353669333641009 (by decide +kernel)
  exact (by decide : 79853479≠353669333641009) (unique 5 PrimeCert.prime_5 (by decide) (by decide) 79853479 h79853479 353669333641009 h353669333641009 (by decide +kernel) (by decide +kernel))
#print axioms excludes_1499
end Batch74
end Erdos1052.BinarySieve
