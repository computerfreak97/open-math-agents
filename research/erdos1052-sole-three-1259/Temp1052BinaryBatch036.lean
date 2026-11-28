import Temp1052BinarySmallPrimes
import OMAReductions.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1
/-! Exact binary congruence exclusions, with cube-root Pocklington certificates. -/
open OMA.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1
namespace Erdos1052.BinarySieve
set_option maxRecDepth 16000
set_option maxHeartbeats 4000000
set_option exponentiation.threshold 5000
namespace Batch36
theorem prime_11633 : Nat.Prime 11633 := prime_cert%
  [small {727},
   pock3 (11633, 3, 1, 0, 2 ^ 4 * 727)]

theorem prime_92525303484856757 : Nat.Prime 92525303484856757 := prime_cert%
  [small {211; 367; 2287},
   pock3 (92525303484856757, 3, 1, 0, 2 ^ 2 * 211 * 367 * 2287)]

theorem prime_2545830238126733253015139 : Nat.Prime 2545830238126733253015139 := prime_cert%
  [small {3; 5; 7; 13},
   pock3 (10396513, 5, 1, 0, 2 ^ 5 * 3 ^ 5),
   pock3 (2545830238126733253015139, 2, 1, 5, 2 * 3 ^ 2 * 7 * 13 * 10396513)]

theorem prime_6032100214690846655623731769 : Nat.Prime 6032100214690846655623731769 := prime_cert%
  [small {3; 7; 13; 17; 67; 173},
   pock3 (6032100214690846655623731769, 29, 1, 13, 2 ^ 3 * 3 * 7 ^ 2 * 17 ^ 2 * 67 * 173)]

theorem prime_59803996769241650545074361210286131 : Nat.Prime 59803996769241650545074361210286131 := prime_cert%
  [small {3; 5; 7; 17; 29; 491; 727; 2017},
   pock3 (59803996769241650545074361210286131, 10, 1, 7, 2 * 3 * 5 * 17 * 29 * 491 * 727 * 2017)]

theorem prime_1670387555589396065115340644130166959 : Nat.Prime 1670387555589396065115340644130166959 := prime_cert%
  [small {3; 5; 7; 13; 23; 2609},
   pock3 (29858141, 2, 1, 0, 2 ^ 2 * 5 * 13 * 23),
   pock3 (1254041923, 2, 1, 0, 2 * 3 * 7 * 29858141),
   pock3 (1670387555589396065115340644130166959, 3, 1, 7, 2 * 3 * 2609 * 1254041923)]

theorem prime_3289754668487801751212109418730038529 : Nat.Prime 3289754668487801751212109418730038529 := prime_cert%
  [small {3; 5; 11; 13; 29; 31; 181; 2579},
   pock3 (583417, 10, 1, 5, 2 ^ 3 * 3 ^ 3),
   pock3 (13331, 2, 1, 0, 2 * 5 * 31),
   pock3 (68443, 2, 1, 3, 2 * 3 * 11),
   pock3 (10430183607659177611, 10, 1, 0, 2 * 3 * 5 * 13331 * 68443),
   pock3 (9361006346405250632451613, 6, 1, 0, 2 ^ 2 * 3 * 29 * 2579 * 10430183607659177611),
   pock3 (3289754668487801751212109418730038529, 3, 1, 0, 2 ^ 8 * 13 * 181 * 583417 * 9361006346405250632451613)]

theorem prime_33407751111787921302306812882603339179 : Nat.Prime 33407751111787921302306812882603339179 := prime_cert%
  [small {3; 5; 17; 89; 739},
   pock3 (33552401, 3, 1, 3, 2 ^ 4 * 5 ^ 2),
   pock3 (7737049283, 5, 1, 3, 2 * 17 * 89),
   pock3 (33407751111787921302306812882603339179, 7, 1, 0, 2 * 3 * 739 * 33552401 * 7737049283)]

theorem excludes_724 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%1448≠724 := by
  intro h
  have hd : 2^724+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=724) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h3289754668487801751212109418730038529 : 3289754668487801751212109418730038529∈P := seed 3289754668487801751212109418730038529 prime_3289754668487801751212109418730038529 (by decide) (by decide) ((by decide +kernel : 3289754668487801751212109418730038529∣2^724+1).trans hd)
  have h2897 : 2897∈P := seed 2897 PrimeCert.prime_2897 (by decide) (by decide) ((by decide +kernel : 2897∣2^724+1).trans hd)
  have h7 : 7∈P := step 7 PrimeCert.prime_7 (by decide) (by decide) 2897 h2897 (by decide +kernel)
  exact (by decide : 3289754668487801751212109418730038529≠2897) (unique 7 PrimeCert.prime_7 (by decide) (by decide) 3289754668487801751212109418730038529 h3289754668487801751212109418730038529 2897 h2897 (by decide +kernel) (by decide +kernel))
theorem excludes_727 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%1454≠727 := by
  intro h
  have hd : 2^727+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=727) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h59803996769241650545074361210286131 : 59803996769241650545074361210286131∈P := seed 59803996769241650545074361210286131 prime_59803996769241650545074361210286131 (by decide) (by decide) ((by decide +kernel : 59803996769241650545074361210286131∣2^727+1).trans hd)
  have h2545830238126733253015139 : 2545830238126733253015139∈P := step 2545830238126733253015139 prime_2545830238126733253015139 (by decide) (by decide) 59803996769241650545074361210286131 h59803996769241650545074361210286131 (by decide +kernel)
  have h11633 : 11633∈P := seed 11633 prime_11633 (by decide) (by decide) ((by decide +kernel : 11633∣2^727+1).trans hd)
  have h277 : 277∈P := step 277 PrimeCert.prime_277 (by decide) (by decide) 11633 h11633 (by decide +kernel)
  have h139 : 139∈P := step 139 PrimeCert.prime_139 (by decide) (by decide) 277 h277 (by decide +kernel)
  have h5 : 5∈P := step 5 PrimeCert.prime_5 (by decide) (by decide) 2545830238126733253015139 h2545830238126733253015139 (by decide +kernel)
  exact (by decide : 139≠2545830238126733253015139) (unique 5 PrimeCert.prime_5 (by decide) (by decide) 139 h139 2545830238126733253015139 h2545830238126733253015139 (by decide +kernel) (by decide +kernel))
theorem excludes_733 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%1466≠733 := by
  intro h
  have hd : 2^733+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=733) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h6032100214690846655623731769 : 6032100214690846655623731769∈P := seed 6032100214690846655623731769 prime_6032100214690846655623731769 (by decide) (by decide) ((by decide +kernel : 6032100214690846655623731769∣2^733+1).trans hd)
  have h59 : 59∈P := step 59 PrimeCert.prime_59 (by decide) (by decide) 6032100214690846655623731769 h6032100214690846655623731769 (by decide +kernel)
  have h5 : 5∈P := step 5 PrimeCert.prime_5 (by decide) (by decide) 6032100214690846655623731769 h6032100214690846655623731769 (by decide +kernel)
  exact (by decide : 59≠6032100214690846655623731769) (unique 5 PrimeCert.prime_5 (by decide) (by decide) 59 h59 6032100214690846655623731769 h6032100214690846655623731769 (by decide +kernel) (by decide +kernel))
theorem excludes_734 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%1468≠734 := by
  intro h
  have hd : 2^734+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=734) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h92525303484856757 : 92525303484856757∈P := seed 92525303484856757 prime_92525303484856757 (by decide) (by decide) ((by decide +kernel : 92525303484856757∣2^734+1).trans hd)
  have h769 : 769∈P := step 769 PrimeCert.prime_769 (by decide) (by decide) 92525303484856757 h92525303484856757 (by decide +kernel)
  have h5 : 5∈P := seed 5 PrimeCert.prime_5 (by decide) (by decide) ((by decide +kernel : 5∣2^734+1).trans hd)
  exact dis 5 PrimeCert.prime_5 (by decide) (by decide) ((by decide +kernel : 5∣2^734+1).trans hd) 769 h769 (by decide +kernel)
theorem excludes_739 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : m%1478≠739 := by
  intro h
  have hd : 2^739+1∣2^m+1 := by
    simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=739) h
  obtain ⟨step,seed,unique,dis,seedSquare,square,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h33407751111787921302306812882603339179 : 33407751111787921302306812882603339179∈P := seed 33407751111787921302306812882603339179 prime_33407751111787921302306812882603339179 (by decide) (by decide) ((by decide +kernel : 33407751111787921302306812882603339179∣2^739+1).trans hd)
  have h1670387555589396065115340644130166959 : 1670387555589396065115340644130166959∈P := step 1670387555589396065115340644130166959 prime_1670387555589396065115340644130166959 (by decide) (by decide) 33407751111787921302306812882603339179 h33407751111787921302306812882603339179 (by decide +kernel)
  have h5 : 5∈P := step 5 PrimeCert.prime_5 (by decide) (by decide) 33407751111787921302306812882603339179 h33407751111787921302306812882603339179 (by decide +kernel)
  exact (by decide : 1670387555589396065115340644130166959≠33407751111787921302306812882603339179) (unique 5 PrimeCert.prime_5 (by decide) (by decide) 1670387555589396065115340644130166959 h1670387555589396065115340644130166959 33407751111787921302306812882603339179 h33407751111787921302306812882603339179 (by decide +kernel) (by decide +kernel))
#print axioms excludes_739
end Batch36
end Erdos1052.BinarySieve
