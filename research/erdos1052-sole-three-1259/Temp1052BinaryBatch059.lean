import Temp1052BinarySmallPrimes
import OMAReductions.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1
/-! Exact binary congruence exclusions, with cube-root Pocklington certificates. -/
open OMA.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1
namespace Erdos1052.BinarySieve
set_option maxRecDepth 16000
set_option maxHeartbeats 4000000
set_option exponentiation.threshold 5000
namespace Batch59
theorem prime_4793 : Nat.Prime 4793 := prime_cert%
  [small {599},
   pock3 (4793, 3, 1, 0, 2 ^ 3 * 599)]

theorem prime_86257 : Nat.Prime 86257 := prime_cert%
  [small {3; 5},
   pock3 (86257, 5, 1, 5, 2 ^ 4 * 3 ^ 2)]

theorem prime_6132176836553 : Nat.Prime 6132176836553 := prime_cert%
  [small {13; 37; 659},
   pock3 (6132176836553, 3, 1, 0, 2 ^ 3 * 13 * 37 * 659)]

theorem prime_423360166786537921 : Nat.Prime 423360166786537921 := prime_cert%
  [small {3; 5; 59; 1847},
   pock3 (11083, 2, 1, 0, 2 * 3 * 1847),
   pock3 (441000173735977, 5, 1, 0, 2 ^ 3 * 3 * 59 * 11083),
   pock3 (423360166786537921, 7, 1, 0, 2 ^ 6 * 3 * 5 * 441000173735977)]

theorem prime_4911038083507045127173 : Nat.Prime 4911038083507045127173 := prime_cert%
  [small {3; 5; 7; 13; 37},
   pock3 (5261, 2, 1, 7, 2 ^ 2 * 5),
   pock3 (42089, 3, 1, 0, 2 ^ 3 * 5261),
   pock3 (11060896584475326863, 5, 1, 3, 2 * 7 * 13 * 42089),
   pock3 (4911038083507045127173, 2, 1, 0, 2 ^ 2 * 3 * 37 * 11060896584475326863)]

theorem prime_127686990171183173306497 : Nat.Prime 127686990171183173306497 := prime_cert%
  [small {3; 5; 73; 149; 193},
   pock3 (127686990171183173306497, 5, 1, 5, 2 ^ 7 * 3 ^ 3 * 73 * 149 * 193)]

theorem prime_255373980342366346612993 : Nat.Prime 255373980342366346612993 := prime_cert%
  [small {3; 73; 149},
   pock3 (255373980342366346612993, 5, 1, 3, 2 ^ 8 * 3 ^ 3 * 73 * 149)]

theorem prime_626523937064728884681163 : Nat.Prime 626523937064728884681163 := prime_cert%
  [small {3; 11; 13; 443; 619; 1187},
   pock3 (13619, 2, 1, 0, 2 * 11 * 619),
   pock3 (626523937064728884681163, 3, 1, 3, 2 * 3 * 13 * 443 * 1187 * 13619)]

theorem prime_88767273475365809494287801750133 : Nat.Prime 88767273475365809494287801750133 := prime_cert%
  [small {3; 7; 11; 31; 269; 593; 2003},
   pock3 (3767, 5, 1, 0, 2 * 7 * 269),
   pock3 (33474137, 3, 1, 0, 2 ^ 3 * 2003),
   pock3 (88767273475365809494287801750133, 6, 1, 0, 2 ^ 2 * 3 * 11 * 31 * 593 * 3767 * 33474137)]

theorem prime_9186599509882727262279760862379532536049 : Nat.Prime 9186599509882727262279760862379532536049 := prime_cert%
  [small {3; 31; 59; 127; 1181; 2647},
   pock3 (10589, 2, 1, 0, 2 ^ 2 * 2647),
   pock3 (656519, 13, 1, 0, 2 * 31 * 10589),
   pock3 (2892299, 2, 1, 0, 2 * 59 * 127),
   pock3 (9186599509882727262279760862379532536049, 37, 1, 3, 2 ^ 4 * 3 ^ 2 * 1181 * 656519 * 2892299)]

theorem prime_3830133035529809005604118596180719845719114907654979 : Nat.Prime 3830133035529809005604118596180719845719114907654979 := prime_cert%
  [small {3; 5; 7; 43; 509; 863; 1193},
   pock3 (10181, 2, 1, 0, 2 ^ 2 * 5 * 509),
   pock3 (122173, 2, 1, 0, 2 ^ 2 * 3 * 10181),
   pock3 (12745028521, 43, 1, 3, 2 ^ 3 * 3 ^ 2 * 5 * 7),
   pock3 (14419258033680910484824493705974253723034599, 7, 1, 5, 2 * 122173 * 12745028521),
   pock3 (3830133035529809005604118596180719845719114907654979, 3, 1, 0, 2 * 3 * 43 * 863 * 1193 * 14419258033680910484824493705974253723034599)]

theorem excludes_1181 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%2362≠1181 := by
  intro h
  have hd : 2^1181+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=1181) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h9186599509882727262279760862379532536049 : 9186599509882727262279760862379532536049∈P := seed 9186599509882727262279760862379532536049 prime_9186599509882727262279760862379532536049 (by decide) (by decide) ((by decide +kernel : 9186599509882727262279760862379532536049∣2^1181+1).trans hd)
  exact square 5 PrimeCert.prime_5 (by decide) (by decide) 9186599509882727262279760862379532536049 h9186599509882727262279760862379532536049 (by decide +kernel)
theorem excludes_1186 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%2372≠1186 := by
  intro h
  have hd : 2^1186+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=1186) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h88767273475365809494287801750133 : 88767273475365809494287801750133∈P := seed 88767273475365809494287801750133 prime_88767273475365809494287801750133 (by decide) (by decide) ((by decide +kernel : 88767273475365809494287801750133∣2^1186+1).trans hd)
  have h29 : 29∈P := step 29 PrimeCert.prime_29 (by decide) (by decide) 88767273475365809494287801750133 h88767273475365809494287801750133 (by decide +kernel)
  have h5 : 5∈P := seed 5 PrimeCert.prime_5 (by decide) (by decide) ((by decide +kernel : 5∣2^1186+1).trans hd)
  exact dis 5 PrimeCert.prime_5 (by decide) (by decide) ((by decide +kernel : 5∣2^1186+1).trans hd) 29 h29 (by decide +kernel)
theorem excludes_1187 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%2374≠1187 := by
  intro h
  have hd : 2^1187+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=1187) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h626523937064728884681163 : 626523937064728884681163∈P := seed 626523937064728884681163 prime_626523937064728884681163 (by decide) (by decide) ((by decide +kernel : 626523937064728884681163∣2^1187+1).trans hd)
  have h423360166786537921 : 423360166786537921∈P := step 423360166786537921 prime_423360166786537921 (by decide) (by decide) 626523937064728884681163 h626523937064728884681163 (by decide +kernel)
  have h67 : 67∈P := step 67 PrimeCert.prime_67 (by decide) (by decide) 423360166786537921 h423360166786537921 (by decide +kernel)
  have h17 : 17∈P := step 17 PrimeCert.prime_17 (by decide) (by decide) 626523937064728884681163 h626523937064728884681163 (by decide +kernel)
  exact (by decide : 67≠626523937064728884681163) (unique 17 PrimeCert.prime_17 (by decide) (by decide) 67 h67 626523937064728884681163 h626523937064728884681163 (by decide +kernel) (by decide +kernel))
theorem excludes_1192 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%2384≠1192 := by
  intro h
  have hd : 2^1192+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=1192) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h255373980342366346612993 : 255373980342366346612993∈P := seed 255373980342366346612993 prime_255373980342366346612993 (by decide) (by decide) ((by decide +kernel : 255373980342366346612993∣2^1192+1).trans hd)
  have h127686990171183173306497 : 127686990171183173306497∈P := step 127686990171183173306497 prime_127686990171183173306497 (by decide) (by decide) 255373980342366346612993 h255373980342366346612993 (by decide +kernel)
  have h4911038083507045127173 : 4911038083507045127173∈P := step 4911038083507045127173 prime_4911038083507045127173 (by decide) (by decide) 127686990171183173306497 h127686990171183173306497 (by decide +kernel)
  exact square 29 PrimeCert.prime_29 (by decide) (by decide) 4911038083507045127173 h4911038083507045127173 (by decide +kernel)
theorem excludes_1193 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%2386≠1193 := by
  intro h
  have hd : 2^1193+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=1193) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h3830133035529809005604118596180719845719114907654979 : 3830133035529809005604118596180719845719114907654979∈P := seed 3830133035529809005604118596180719845719114907654979 prime_3830133035529809005604118596180719845719114907654979 (by decide) (by decide) ((by decide +kernel : 3830133035529809005604118596180719845719114907654979∣2^1193+1).trans hd)
  have h6132176836553 : 6132176836553∈P := seed 6132176836553 prime_6132176836553 (by decide) (by decide) ((by decide +kernel : 6132176836553∣2^1193+1).trans hd)
  have h1319 : 1319∈P := step 1319 PrimeCert.prime_1319 (by decide) (by decide) 6132176836553 h6132176836553 (by decide +kernel)
  have h5 : 5∈P := step 5 PrimeCert.prime_5 (by decide) (by decide) 3830133035529809005604118596180719845719114907654979 h3830133035529809005604118596180719845719114907654979 (by decide +kernel)
  exact (by decide : 1319≠3830133035529809005604118596180719845719114907654979) (unique 5 PrimeCert.prime_5 (by decide) (by decide) 1319 h1319 3830133035529809005604118596180719845719114907654979 h3830133035529809005604118596180719845719114907654979 (by decide +kernel) (by decide +kernel))
theorem excludes_1198 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%2396≠1198 := by
  intro h
  have hd : 2^1198+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=1198) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h86257 : 86257∈P := seed 86257 prime_86257 (by decide) (by decide) ((by decide +kernel : 86257∣2^1198+1).trans hd)
  have h4793 : 4793∈P := seed 4793 prime_4793 (by decide) (by decide) ((by decide +kernel : 4793∣2^1198+1).trans hd)
  have h17 : 17∈P := step 17 PrimeCert.prime_17 (by decide) (by decide) 4793 h4793 (by decide +kernel)
  exact (by decide : 86257≠4793) (unique 17 PrimeCert.prime_17 (by decide) (by decide) 86257 h86257 4793 h4793 (by decide +kernel) (by decide +kernel))
#print axioms excludes_1198
end Batch59
end Erdos1052.BinarySieve
