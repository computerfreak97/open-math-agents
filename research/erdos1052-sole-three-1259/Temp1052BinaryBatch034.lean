import Temp1052BinarySmallPrimes
import OMAReductions.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1
/-! Exact binary congruence exclusions, with cube-root Pocklington certificates. -/
open OMA.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1
namespace Erdos1052.BinarySieve
set_option maxRecDepth 16000
set_option maxHeartbeats 4000000
set_option exponentiation.threshold 5000
namespace Batch34
theorem prime_14449 : Nat.Prime 14449 := prime_cert%
  [small {3; 7},
   pock3 (14449, 11, 1, 7, 2 ^ 4 * 3)]

theorem prime_65537 : Nat.Prime 65537 := prime_cert%
  [small {2},
   small {65537}]

theorem prime_250049 : Nat.Prime 250049 := prime_cert%
  [small {3},
   pock3 (3907, 2, 1, <, 2 * 3 ^ 2),
   pock3 (250049, 3, 1, 0, 2 ^ 6 * 3907)]

theorem prime_1676083 : Nat.Prime 1676083 := prime_cert%
  [small {3; 409},
   pock3 (1676083, 5, 1, 0, 2 * 3 * 409)]

theorem prime_4668478921 : Nat.Prime 4668478921 := prime_cert%
  [small {3; 5; 7},
   pock3 (4668478921, 47, 1, 3, 2 ^ 3 * 3 ^ 2 * 5 * 7 ^ 2)]

theorem prime_27547678215997 : Nat.Prime 27547678215997 := prime_cert%
  [small {3; 349; 599},
   pock3 (4793, 3, 1, 0, 2 ^ 3 * 599),
   pock3 (27547678215997, 14, 1, 0, 2 ^ 2 * 3 * 349 * 4793)]

theorem prime_34195523753509 : Nat.Prime 34195523753509 := prime_cert%
  [small {3; 5; 13; 227},
   pock3 (34195523753509, 7, 1, 5, 2 ^ 2 * 3 * 13 * 227)]

theorem prime_157661163902833 : Nat.Prime 157661163902833 := prime_cert%
  [small {3; 19; 349},
   pock3 (20369, 3, 1, 0, 2 ^ 4 * 19),
   pock3 (40739, 2, 1, 0, 2 * 20369),
   pock3 (157661163902833, 5, 1, 0, 2 ^ 4 * 3 * 349 * 40739)]

theorem prime_77411329907915702977897669886203158137376728020417 : Nat.Prime 77411329907915702977897669886203158137376728020417 := prime_cert%
  [small {3; 5; 11; 13; 17; 23; 43; 53; 79; 331; 1511},
   pock3 (1242191, 13, 1, 13, 2 * 5 * 17),
   pock3 (23957, 2, 1, 0, 2 ^ 2 * 53),
   pock3 (1750803864787, 19, 1, 3, 2 * 3 ^ 2 * 23957),
   pock3 (3042897116999807, 5, 1, 0, 2 * 11 * 79 * 1750803864787),
   pock3 (15092250600042529730111452303174781, 2, 1, 0, 2 ^ 2 * 5 * 23 * 3042897116999807),
   pock3 (77411329907915702977897669886203158137376728020417, 5, 1, 0, 2 ^ 6 * 3 * 43 * 331 * 1511 * 1242191 * 15092250600042529730111452303174781)]

theorem prime_1208670933260196118391771572352970741165059697339883699333244692800719704571939527140088818078489993388553071887908597820087185719251793167079001555756406445302211321490910983040363914955037389078881721446641 : Nat.Prime 1208670933260196118391771572352970741165059697339883699333244692800719704571939527140088818078489993388553071887908597820087185719251793167079001555756406445302211321490910983040363914955037389078881721446641 := prime_cert%
  [small {3; 5; 7; 11; 31; 43; 127; 173; 257; 431},
   pock3 (4129, 13, 1, 0, 2 ^ 5 * 3),
   pock3 (9719, 17, 1, 0, 2 * 43),
   pock3 (101653, 5, 1, 0, 2 ^ 2 * 3 * 43),
   pock3 (500177, 3, 1, 0, 2 ^ 4 * 43),
   pock3 (2099863, 3, 1, 3, 2 * 3 ^ 2 * 43),
   pock3 (3855260977, 5, 1, 5, 2 ^ 4 * 3 * 7 * 43),
   pock3 (1759217765581, 6, 1, 3, 2 ^ 2 * 3 ^ 3 * 5 * 11 * 31),
   pock3 (2932031007403, 3, 1, 0, 2 * 3 * 7 ^ 2 * 43 * 127),
   pock3 (7237, 2, 1, 0, 2 ^ 2 * 3 ^ 3),
   pock3 (130267, 5, 1, 0, 2 * 3 ^ 2 * 7237),
   pock3 (46571330499581, 2, 1, 11, 2 ^ 2 * 5 * 130267),
   pock3 (64082150767423457, 3, 1, 0, 2 ^ 5 * 43 * 46571330499581),
   pock3 (1208670933260196118391771572352970741165059697339883699333244692800719704571939527140088818078489993388553071887908597820087185719251793167079001555756406445302211321490910983040363914955037389078881721446641, 31, 1, 3, 2 ^ 4 * 3 * 5 * 173 * 257 * 431 * 4129 * 9719 * 101653 * 500177 * 2099863 * 3855260977 * 1759217765581 * 2932031007403 * 64082150767423457)]

theorem excludes_683 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%1366≠683 := by
  intro h
  have hd : 2^683+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=683) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h1676083 : 1676083∈P := seed 1676083 prime_1676083 (by decide) (by decide) ((by decide +kernel : 1676083∣2^683+1).trans hd)
  have h14449 : 14449∈P := step 14449 prime_14449 (by decide) (by decide) 1676083 h1676083 (by decide +kernel)
  exact square 5 PrimeCert.prime_5 (by decide) (by decide) 14449 h14449 (by decide +kernel)
theorem excludes_688 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%1376≠688 := by
  intro h
  have hd : 2^688+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=688) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h77411329907915702977897669886203158137376728020417 : 77411329907915702977897669886203158137376728020417∈P := seed 77411329907915702977897669886203158137376728020417 prime_77411329907915702977897669886203158137376728020417 (by decide) (by decide) ((by decide +kernel : 77411329907915702977897669886203158137376728020417∣2^688+1).trans hd)
  have h65537 : 65537∈P := seed 65537 prime_65537 (by decide) (by decide) ((by decide +kernel : 65537∣2^688+1).trans hd)
  have h331 : 331∈P := step 331 PrimeCert.prime_331 (by decide) (by decide) 65537 h65537 (by decide +kernel)
  have h83 : 83∈P := step 83 PrimeCert.prime_83 (by decide) (by decide) 77411329907915702977897669886203158137376728020417 h77411329907915702977897669886203158137376728020417 (by decide +kernel)
  exact (by decide : 331≠77411329907915702977897669886203158137376728020417) (unique 83 PrimeCert.prime_83 (by decide) (by decide) 331 h331 77411329907915702977897669886203158137376728020417 h77411329907915702977897669886203158137376728020417 (by decide +kernel) (by decide +kernel))
theorem excludes_691 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%1382≠691 := by
  intro h
  have hd : 2^691+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=691) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h4668478921 : 4668478921∈P := seed 4668478921 prime_4668478921 (by decide) (by decide) ((by decide +kernel : 4668478921∣2^691+1).trans hd)
  exact square 37 PrimeCert.prime_37 (by decide) (by decide) 4668478921 h4668478921 (by decide +kernel)
theorem excludes_692 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%1384≠692 := by
  intro h
  have hd : 2^692+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=692) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h1208670933260196118391771572352970741165059697339883699333244692800719704571939527140088818078489993388553071887908597820087185719251793167079001555756406445302211321490910983040363914955037389078881721446641 : 1208670933260196118391771572352970741165059697339883699333244692800719704571939527140088818078489993388553071887908597820087185719251793167079001555756406445302211321490910983040363914955037389078881721446641∈P := seed 1208670933260196118391771572352970741165059697339883699333244692800719704571939527140088818078489993388553071887908597820087185719251793167079001555756406445302211321490910983040363914955037389078881721446641 prime_1208670933260196118391771572352970741165059697339883699333244692800719704571939527140088818078489993388553071887908597820087185719251793167079001555756406445302211321490910983040363914955037389078881721446641 (by decide) (by decide) ((by decide +kernel : 1208670933260196118391771572352970741165059697339883699333244692800719704571939527140088818078489993388553071887908597820087185719251793167079001555756406445302211321490910983040363914955037389078881721446641∣2^692+1).trans hd)
  have h250049 : 250049∈P := step 250049 prime_250049 (by decide) (by decide) 1208670933260196118391771572352970741165059697339883699333244692800719704571939527140088818078489993388553071887908597820087185719251793167079001555756406445302211321490910983040363914955037389078881721446641 h1208670933260196118391771572352970741165059697339883699333244692800719704571939527140088818078489993388553071887908597820087185719251793167079001555756406445302211321490910983040363914955037389078881721446641 (by decide +kernel)
  exact square 5 PrimeCert.prime_5 (by decide) (by decide) 250049 h250049 (by decide +kernel)
theorem excludes_694 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%1388≠694 := by
  intro h
  have hd : 2^694+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=694) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h34195523753509 : 34195523753509∈P := seed 34195523753509 prime_34195523753509 (by decide) (by decide) ((by decide +kernel : 34195523753509∣2^694+1).trans hd)
  have h5 : 5∈P := seed 5 PrimeCert.prime_5 (by decide) (by decide) ((by decide +kernel : 5∣2^694+1).trans hd)
  exact dis 5 PrimeCert.prime_5 (by decide) (by decide) ((by decide +kernel : 5∣2^694+1).trans hd) 34195523753509 h34195523753509 (by decide +kernel)
theorem excludes_698 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%1396≠698 := by
  intro h
  have hd : 2^698+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=698) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h157661163902833 : 157661163902833∈P := seed 157661163902833 prime_157661163902833 (by decide) (by decide) ((by decide +kernel : 157661163902833∣2^698+1).trans hd)
  have h27547678215997 : 27547678215997∈P := seed 27547678215997 prime_27547678215997 (by decide) (by decide) ((by decide +kernel : 27547678215997∣2^698+1).trans hd)
  have h19 : 19∈P := step 19 PrimeCert.prime_19 (by decide) (by decide) 27547678215997 h27547678215997 (by decide +kernel)
  exact (by decide : 157661163902833≠27547678215997) (unique 19 PrimeCert.prime_19 (by decide) (by decide) 157661163902833 h157661163902833 27547678215997 h27547678215997 (by decide +kernel) (by decide +kernel))
#print axioms excludes_698
end Batch34
end Erdos1052.BinarySieve
