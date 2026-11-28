import Temp1052BinarySmallPrimes
import OMAReductions.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1
/-! Exact binary congruence exclusions, with cube-root Pocklington certificates. -/
open OMA.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1
namespace Erdos1052.BinarySieve
set_option maxRecDepth 16000
set_option maxHeartbeats 4000000
set_option exponentiation.threshold 5000
namespace Batch51
theorem prime_18379 : Nat.Prime 18379 := prime_cert%
  [small {3; 1021},
   pock3 (18379, 3, 1, 0, 2 * 3 ^ 2 * 1021)]

theorem prime_36709 : Nat.Prime 36709 := prime_cert%
  [small {3; 7; 11},
   pock3 (36709, 2, 1, 11, 2 ^ 2 * 3 * 7)]

theorem prime_45592577 : Nat.Prime 45592577 := prime_cert%
  [small {3; 5},
   pock3 (11131, 2, 1, 5, 2 * 3 * 5),
   pock3 (45592577, 3, 1, 0, 2 ^ 12 * 11131)]

theorem prime_6487031809 : Nat.Prime 6487031809 := prime_cert%
  [small {3},
   pock3 (6487031809, 7, 1, 0, 2 ^ 14 * 3 ^ 2)]

theorem prime_43685830999 : Nat.Prime 43685830999 := prime_cert%
  [small {3; 11; 17},
   pock3 (17579, 2, 1, 0, 2 * 11 * 17),
   pock3 (35159, 11, 1, 0, 2 * 17579),
   pock3 (43685830999, 6, 1, 0, 2 * 3 ^ 2 * 35159)]

theorem prime_4718069747891 : Nat.Prime 4718069747891 := prime_cert%
  [small {3; 5; 71; 83},
   pock3 (4718069747891, 2, 1, 3, 2 * 5 * 71 * 83)]

theorem prime_762642847088874611 : Nat.Prime 762642847088874611 := prime_cert%
  [small {3; 5; 1039; 1657},
   pock3 (762642847088874611, 6, 1, 3, 2 * 5 * 1039 * 1657)]

theorem prime_2685107860437307121 : Nat.Prime 2685107860437307121 := prime_cert%
  [small {3; 5; 257; 733},
   pock3 (2685107860437307121, 7, 1, 3, 2 ^ 4 * 5 * 257 * 733)]

theorem prime_266473139971248960398417 : Nat.Prime 266473139971248960398417 := prime_cert%
  [small {5; 127; 257; 677},
   pock3 (266473139971248960398417, 3, 1, 5, 2 ^ 4 * 127 * 257 * 677)]

theorem prime_15029302019723991462779685090903481 : Nat.Prime 15029302019723991462779685090903481 := prime_cert%
  [small {3; 5; 13; 109; 1039},
   pock3 (6977, 3, 1, 0, 2 ^ 6 * 109),
   pock3 (55817, 3, 1, 0, 2 ^ 3 * 6977),
   pock3 (15029302019723991462779685090903481, 17, 1, 5, 2 ^ 3 * 3 * 5 * 13 * 109 * 1039 * 55817)]

theorem prime_79445908023117847711350146066567930257 : Nat.Prime 79445908023117847711350146066567930257 := prime_cert%
  [small {3; 11; 19; 1031},
   pock3 (72277, 5, 1, 0, 2 ^ 2 * 3 * 19),
   pock3 (433663, 5, 1, 0, 2 * 3 * 72277),
   pock3 (92467, 2, 1, 3, 2 * 3 ^ 2 * 11),
   pock3 (554803, 2, 1, 0, 2 * 3 * 92467),
   pock3 (79445908023117847711350146066567930257, 5, 1, 3, 2 ^ 4 * 3 ^ 2 * 1031 * 433663 * 554803)]

theorem prime_42261171273403460239279998738254492399463294380348700232080268251998273121642784329665661235147146551835948411716337614972797973470153662968453227722418793 : Nat.Prime 42261171273403460239279998738254492399463294380348700232080268251998273121642784329665661235147146551835948411716337614972797973470153662968453227722418793 := prime_cert%
  [small {3; 5; 13; 17; 29; 37; 97; 359; 661; 1033},
   pock3 (7057, 5, 1, 0, 2 ^ 4 * 3 ^ 2),
   pock3 (28229, 2, 1, 0, 2 ^ 2 * 7057),
   pock3 (15881, 3, 1, 3, 2 ^ 3 * 5),
   pock3 (1238719, 15, 1, 0, 2 * 3 * 13 * 15881),
   pock3 (152947, 2, 1, 0, 2 * 3 ^ 2 * 29),
   pock3 (4588411, 3, 1, 0, 2 * 3 * 5 * 152947),
   pock3 (11489, 3, 1, 0, 2 ^ 5 * 359),
   pock3 (41253730862039, 11, 1, 0, 2 * 37 * 97 * 11489),
   pock3 (3967, 6, 1, 0, 2 * 3 * 661),
   pock3 (11161, 7, 1, 3, 2 ^ 3 * 3 ^ 2),
   pock3 (687365185207946387, 2, 1, 3, 2 * 3967 * 11161),
   pock3 (42261171273403460239279998738254492399463294380348700232080268251998273121642784329665661235147146551835948411716337614972797973470153662968453227722418793, 3, 1, 3, 2 ^ 3 * 17 * 29 * 1033 * 28229 * 1238719 * 4588411 * 41253730862039 * 687365185207946387)]

theorem excludes_1021 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%2042≠1021 := by
  intro h
  have hd : 2^1021+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=1021) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h18379 : 18379∈P := seed 18379 prime_18379 (by decide) (by decide) ((by decide +kernel : 18379∣2^1021+1).trans hd)
  have h919 : 919∈P := step 919 PrimeCert.prime_919 (by decide) (by decide) 18379 h18379 (by decide +kernel)
  have h5 : 5∈P := step 5 PrimeCert.prime_5 (by decide) (by decide) 18379 h18379 (by decide +kernel)
  exact (by decide : 919≠18379) (unique 5 PrimeCert.prime_5 (by decide) (by decide) 919 h919 18379 h18379 (by decide +kernel) (by decide +kernel))
theorem excludes_1024 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%2048≠1024 := by
  intro h
  have hd : 2^1024+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=1024) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h6487031809 : 6487031809∈P := seed 6487031809 prime_6487031809 (by decide) (by decide) ((by decide +kernel : 6487031809∣2^1024+1).trans hd)
  have h45592577 : 45592577∈P := seed 45592577 prime_45592577 (by decide) (by decide) ((by decide +kernel : 45592577∣2^1024+1).trans hd)
  have h36709 : 36709∈P := step 36709 prime_36709 (by decide) (by decide) 45592577 h45592577 (by decide +kernel)
  have h5 : 5∈P := step 5 PrimeCert.prime_5 (by decide) (by decide) 6487031809 h6487031809 (by decide +kernel)
  exact (by decide : 36709≠6487031809) (unique 5 PrimeCert.prime_5 (by decide) (by decide) 36709 h36709 6487031809 h6487031809 (by decide +kernel) (by decide +kernel))
theorem excludes_1028 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%2056≠1028 := by
  intro h
  have hd : 2^1028+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=1028) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h266473139971248960398417 : 266473139971248960398417∈P := seed 266473139971248960398417 prime_266473139971248960398417 (by decide) (by decide) ((by decide +kernel : 266473139971248960398417∣2^1028+1).trans hd)
  have h2685107860437307121 : 2685107860437307121∈P := seed 2685107860437307121 prime_2685107860437307121 (by decide) (by decide) ((by decide +kernel : 2685107860437307121∣2^1028+1).trans hd)
  have h139 : 139∈P := step 139 PrimeCert.prime_139 (by decide) (by decide) 266473139971248960398417 h266473139971248960398417 (by decide +kernel)
  have h19 : 19∈P := step 19 PrimeCert.prime_19 (by decide) (by decide) 2685107860437307121 h2685107860437307121 (by decide +kernel)
  have h5 : 5∈P := step 5 PrimeCert.prime_5 (by decide) (by decide) 19 h19 (by decide +kernel)
  exact (by decide : 139≠19) (unique 5 PrimeCert.prime_5 (by decide) (by decide) 139 h139 19 h19 (by decide +kernel) (by decide +kernel))
theorem excludes_1031 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%2062≠1031 := by
  intro h
  have hd : 2^1031+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=1031) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h79445908023117847711350146066567930257 : 79445908023117847711350146066567930257∈P := seed 79445908023117847711350146066567930257 prime_79445908023117847711350146066567930257 (by decide) (by decide) ((by decide +kernel : 79445908023117847711350146066567930257∣2^1031+1).trans hd)
  have h4718069747891 : 4718069747891∈P := step 4718069747891 prime_4718069747891 (by decide) (by decide) 79445908023117847711350146066567930257 h79445908023117847711350146066567930257 (by decide +kernel)
  have h43685830999 : 43685830999∈P := step 43685830999 prime_43685830999 (by decide) (by decide) 4718069747891 h4718069747891 (by decide +kernel)
  exact square 5 PrimeCert.prime_5 (by decide) (by decide) 43685830999 h43685830999 (by decide +kernel)
theorem excludes_1033 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%2066≠1033 := by
  intro h
  have hd : 2^1033+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=1033) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h42261171273403460239279998738254492399463294380348700232080268251998273121642784329665661235147146551835948411716337614972797973470153662968453227722418793 : 42261171273403460239279998738254492399463294380348700232080268251998273121642784329665661235147146551835948411716337614972797973470153662968453227722418793∈P := seed 42261171273403460239279998738254492399463294380348700232080268251998273121642784329665661235147146551835948411716337614972797973470153662968453227722418793 prime_42261171273403460239279998738254492399463294380348700232080268251998273121642784329665661235147146551835948411716337614972797973470153662968453227722418793 (by decide) (by decide) ((by decide +kernel : 42261171273403460239279998738254492399463294380348700232080268251998273121642784329665661235147146551835948411716337614972797973470153662968453227722418793∣2^1033+1).trans hd)
  exact square 11 PrimeCert.prime_11 (by decide) (by decide) 42261171273403460239279998738254492399463294380348700232080268251998273121642784329665661235147146551835948411716337614972797973470153662968453227722418793 h42261171273403460239279998738254492399463294380348700232080268251998273121642784329665661235147146551835948411716337614972797973470153662968453227722418793 (by decide +kernel)
theorem excludes_1039 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%2078≠1039 := by
  intro h
  have hd : 2^1039+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=1039) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h15029302019723991462779685090903481 : 15029302019723991462779685090903481∈P := seed 15029302019723991462779685090903481 prime_15029302019723991462779685090903481 (by decide) (by decide) ((by decide +kernel : 15029302019723991462779685090903481∣2^1039+1).trans hd)
  have h762642847088874611 : 762642847088874611∈P := seed 762642847088874611 prime_762642847088874611 (by decide) (by decide) ((by decide +kernel : 762642847088874611∣2^1039+1).trans hd)
  have h7 : 7∈P := step 7 PrimeCert.prime_7 (by decide) (by decide) 762642847088874611 h762642847088874611 (by decide +kernel)
  exact (by decide : 15029302019723991462779685090903481≠762642847088874611) (unique 7 PrimeCert.prime_7 (by decide) (by decide) 15029302019723991462779685090903481 h15029302019723991462779685090903481 762642847088874611 h762642847088874611 (by decide +kernel) (by decide +kernel))
#print axioms excludes_1039
end Batch51
end Erdos1052.BinarySieve
