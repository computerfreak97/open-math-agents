import Temp1052BinarySmallPrimes
import OMAReductions.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1
/-! Exact binary congruence exclusions, with cube-root Pocklington certificates. -/
open OMA.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1
namespace Erdos1052.BinarySieve
set_option maxRecDepth 16000
set_option maxHeartbeats 4000000
set_option exponentiation.threshold 5000
namespace Batch25
theorem prime_2424833 : Nat.Prime 2424833 := prime_cert%
  [small {37},
   pock3 (2424833, 3, 1, 0, 2 ^ 16 * 37)]

theorem prime_28564009 : Nat.Prime 28564009 := prime_cert%
  [small {3; 11; 257},
   pock3 (28564009, 7, 1, 0, 2 ^ 3 * 3 * 11 * 257)]

theorem prime_57762875981 : Nat.Prime 57762875981 := prime_cert%
  [small {3; 5; 31; 251},
   pock3 (57762875981, 3, 1, 3, 2 ^ 2 * 5 * 31 * 251)]

theorem prime_1972386557777 : Nat.Prime 1972386557777 := prime_cert%
  [small {5; 43; 251},
   pock3 (1972386557777, 3, 1, 5, 2 ^ 4 * 43 * 251)]

theorem prime_357319966758824298104849 : Nat.Prime 357319966758824298104849 := prime_cert%
  [small {3; 7; 23; 127},
   pock3 (61687, 6, 1, 0, 2 * 3 ^ 2 * 23),
   pock3 (357319966758824298104849, 3, 1, 3, 2 ^ 4 * 7 * 127 * 61687)]

theorem prime_1171175995519938934637486085538049 : Nat.Prime 1171175995519938934637486085538049 := prime_cert%
  [small {3; 5; 7; 13; 41; 79; 281; 509; 1471},
   pock3 (5875142473519530662461, 2, 1, 7, 2 ^ 2 * 3 * 5 * 41 * 79 * 281),
   pock3 (58751424735195306624611, 2, 1, 0, 2 * 5 * 5875142473519530662461),
   pock3 (691386766283778368358422249, 3, 1, 0, 2 ^ 3 * 1471 * 58751424735195306624611),
   pock3 (1171175995519938934637486085538049, 3, 1, 0, 2 ^ 8 * 13 * 509 * 691386766283778368358422249)]

theorem prime_4258599338755882853705022267394772292118428065125200532700547515369564538820068351214617555345713 : Nat.Prime 4258599338755882853705022267394772292118428065125200532700547515369564538820068351214617555345713 := prime_cert%
  [small {3; 11; 13; 17; 23; 163; 199; 379; 389; 503; 733},
   pock3 (107964468959, 7, 1, 11, 2 * 23 * 389),
   pock3 (39989, 2, 1, 3, 2 ^ 2 * 13),
   pock3 (79979, 2, 1, 0, 2 * 39989),
   pock3 (1537090178605187, 2, 1, 0, 2 * 733 * 79979),
   pock3 (1835285673254593279, 6, 1, 0, 2 * 3 * 199 * 1537090178605187),
   pock3 (4258599338755882853705022267394772292118428065125200532700547515369564538820068351214617555345713, 3, 1, 11, 2 ^ 4 * 17 * 163 * 379 * 503 * 107964468959 * 1835285673254593279)]

theorem prime_741640062627530801524787141901937474059940781097519023905821316144415759504705008092818711693940737 : Nat.Prime 741640062627530801524787141901937474059940781097519023905821316144415759504705008092818711693940737 := prime_cert%
  [small {3; 5; 11; 13; 19; 37; 71; 1117; 1129; 1217; 1531},
   pock3 (6703, 5, 1, 0, 2 * 3 * 1117),
   pock3 (26813, 2, 1, 0, 2 ^ 2 * 6703),
   pock3 (40644377, 3, 1, 3, 2 ^ 3 * 71),
   pock3 (17338437577121, 3, 1, 3, 2 ^ 5 * 5 * 11 * 1217),
   pock3 (21737, 5, 1, 3, 2 ^ 3 * 11),
   pock3 (173897, 3, 1, 0, 2 ^ 3 * 21737),
   pock3 (1746751, 3, 1, 3, 2 * 3 * 5 ^ 3),
   pock3 (12088361983, 6, 1, 5, 2 * 3 * 19 * 37),
   pock3 (16975143302271505426897585653131126520182328037821729720833840187223, 3, 1, 3, 2 * 3 ^ 3 * 13 * 1531 * 173897 * 1746751 * 12088361983),
   pock3 (741640062627530801524787141901937474059940781097519023905821316144415759504705008092818711693940737, 3, 1, 0, 2 ^ 11 * 1129 * 26813 * 40644377 * 17338437577121 * 16975143302271505426897585653131126520182328037821729720833840187223)]

theorem excludes_502 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%1004≠502 := by
  intro h
  have hd : 2^502+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=502) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h1972386557777 : 1972386557777∈P := seed 1972386557777 prime_1972386557777 (by decide) (by decide) ((by decide +kernel : 1972386557777∣2^502+1).trans hd)
  have h57762875981 : 57762875981∈P := seed 57762875981 prime_57762875981 (by decide) (by decide) ((by decide +kernel : 57762875981∣2^502+1).trans hd)
  have h7 : 7∈P := step 7 PrimeCert.prime_7 (by decide) (by decide) 57762875981 h57762875981 (by decide +kernel)
  exact (by decide : 1972386557777≠57762875981) (unique 7 PrimeCert.prime_7 (by decide) (by decide) 1972386557777 h1972386557777 57762875981 h57762875981 (by decide +kernel) (by decide +kernel))
theorem excludes_503 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%1006≠503 := by
  intro h
  have hd : 2^503+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=503) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h4258599338755882853705022267394772292118428065125200532700547515369564538820068351214617555345713 : 4258599338755882853705022267394772292118428065125200532700547515369564538820068351214617555345713∈P := seed 4258599338755882853705022267394772292118428065125200532700547515369564538820068351214617555345713 prime_4258599338755882853705022267394772292118428065125200532700547515369564538820068351214617555345713 (by decide) (by decide) ((by decide +kernel : 4258599338755882853705022267394772292118428065125200532700547515369564538820068351214617555345713∣2^503+1).trans hd)
  exact square 23 PrimeCert.prime_23 (by decide) (by decide) 4258599338755882853705022267394772292118428065125200532700547515369564538820068351214617555345713 h4258599338755882853705022267394772292118428065125200532700547515369564538820068351214617555345713 (by decide +kernel)
theorem excludes_508 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%1016≠508 := by
  intro h
  have hd : 2^508+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=508) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h357319966758824298104849 : 357319966758824298104849∈P := seed 357319966758824298104849 prime_357319966758824298104849 (by decide) (by decide) ((by decide +kernel : 357319966758824298104849∣2^508+1).trans hd)
  exact square 5 PrimeCert.prime_5 (by decide) (by decide) 357319966758824298104849 h357319966758824298104849 (by decide +kernel)
theorem excludes_509 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%1018≠509 := by
  intro h
  have hd : 2^509+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=509) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h1171175995519938934637486085538049 : 1171175995519938934637486085538049∈P := seed 1171175995519938934637486085538049 prime_1171175995519938934637486085538049 (by decide) (by decide) ((by decide +kernel : 1171175995519938934637486085538049∣2^509+1).trans hd)
  exact square 5 PrimeCert.prime_5 (by decide) (by decide) 1171175995519938934637486085538049 h1171175995519938934637486085538049 (by decide +kernel)
theorem excludes_512 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%1024≠512 := by
  intro h
  have hd : 2^512+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=512) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h741640062627530801524787141901937474059940781097519023905821316144415759504705008092818711693940737 : 741640062627530801524787141901937474059940781097519023905821316144415759504705008092818711693940737∈P := seed 741640062627530801524787141901937474059940781097519023905821316144415759504705008092818711693940737 prime_741640062627530801524787141901937474059940781097519023905821316144415759504705008092818711693940737 (by decide) (by decide) ((by decide +kernel : 741640062627530801524787141901937474059940781097519023905821316144415759504705008092818711693940737∣2^512+1).trans hd)
  have h2424833 : 2424833∈P := seed 2424833 prime_2424833 (by decide) (by decide) ((by decide +kernel : 2424833∣2^512+1).trans hd)
  have h1259 : 1259∈P := step 1259 PrimeCert.prime_1259 (by decide) (by decide) 2424833 h2424833 (by decide +kernel)
  have h83 : 83∈P := step 83 PrimeCert.prime_83 (by decide) (by decide) 741640062627530801524787141901937474059940781097519023905821316144415759504705008092818711693940737 h741640062627530801524787141901937474059940781097519023905821316144415759504705008092818711693940737 (by decide +kernel)
  have h7 : 7∈P := step 7 PrimeCert.prime_7 (by decide) (by decide) 1259 h1259 (by decide +kernel)
  exact (by decide : 83≠1259) (unique 7 PrimeCert.prime_7 (by decide) (by decide) 83 h83 1259 h1259 (by decide +kernel) (by decide +kernel))
theorem excludes_514 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%1028≠514 := by
  intro h
  have hd : 2^514+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=514) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h28564009 : 28564009∈P := seed 28564009 prime_28564009 (by decide) (by decide) ((by decide +kernel : 28564009∣2^514+1).trans hd)
  have h5 : 5∈P := seed 5 PrimeCert.prime_5 (by decide) (by decide) ((by decide +kernel : 5∣2^514+1).trans hd)
  exact dis 5 PrimeCert.prime_5 (by decide) (by decide) ((by decide +kernel : 5∣2^514+1).trans hd) 28564009 h28564009 (by decide +kernel)
#print axioms excludes_514
end Batch25
end Erdos1052.BinarySieve
