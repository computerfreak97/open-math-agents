import Temp1052SmallAWeights
import OMAReductions.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1
/-! Exact weighted abundance checks for the remaining small values of the exponent of 2. -/
namespace Erdos1052.SmallABudget
open OMA.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1
set_option maxRecDepth 12000
set_option maxHeartbeats 2000000
theorem low_a_1 {e : ℕ} {P : Finset ℕ} (hp : ∀ p ∈ P, p.Prime ∧ p ≠ 2) (h3 : 3 ∉ P) (he : 4 ≤ e)
    (E : (2^1+1)*(1+3^e)*∏p∈P,(p+1) = 2^(1+1)*3^e*∏p∈P,p) : False := by
  obtain ⟨st,se,same,_,_,_,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  let F : Finset ℕ := ∅
  have hF : F ⊆ P := by
    simp [F]
  apply small_a_kill (K:=5) (ban:=∅) (by decide) hF hp h3 he E
  · simp
  · decide +kernel

theorem low_a_2 {e : ℕ} {P : Finset ℕ} (hp : ∀ p ∈ P, p.Prime ∧ p ≠ 2) (h3 : 3 ∉ P) (he : 4 ≤ e)
    (E : (2^2+1)*(1+3^e)*∏p∈P,(p+1) = 2^(2+1)*3^e*∏p∈P,p) : False := by
  obtain ⟨st,se,same,_,_,_,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h5 : 5 ∈ P := se 5 (by norm_num) (by decide) (by decide) (by decide +kernel)
  let F : Finset ℕ := {5}
  have hF : F ⊆ P := by
    intro q hq
    simp only [F,Finset.mem_insert,Finset.mem_singleton] at hq
    rcases hq with rfl <;> assumption
  apply small_a_kill (K:=41) (ban:=∅) (by decide) hF hp h3 he E
  · simp
  · decide +kernel

theorem low_a_3 {e : ℕ} {P : Finset ℕ} (hp : ∀ p ∈ P, p.Prime ∧ p ≠ 2) (h3 : 3 ∉ P) (he : 4 ≤ e)
    (E : (2^3+1)*(1+3^e)*∏p∈P,(p+1) = 2^(3+1)*3^e*∏p∈P,p) : False := by
  obtain ⟨st,se,same,_,_,_,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  let F : Finset ℕ := ∅
  have hF : F ⊆ P := by
    simp [F]
  apply small_a_kill (K:=41) (ban:=∅) (by decide) hF hp h3 he E
  · simp
  · decide +kernel

theorem low_a_4 {e : ℕ} {P : Finset ℕ} (hp : ∀ p ∈ P, p.Prime ∧ p ≠ 2) (h3 : 3 ∉ P) (he : 4 ≤ e)
    (E : (2^4+1)*(1+3^e)*∏p∈P,(p+1) = 2^(4+1)*3^e*∏p∈P,p) : False := by
  obtain ⟨st,se,same,_,_,_,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h17 : 17 ∈ P := se 17 (by norm_num) (by decide) (by decide) (by decide +kernel)
  let F : Finset ℕ := {17}
  have hF : F ⊆ P := by
    intro q hq
    simp only [F,Finset.mem_insert,Finset.mem_singleton] at hq
    rcases hq with rfl <;> assumption
  apply small_a_kill (K:=41) (ban:=∅) (by decide) hF hp h3 he E
  · simp
  · decide +kernel

theorem low_a_5 {e : ℕ} {P : Finset ℕ} (hp : ∀ p ∈ P, p.Prime ∧ p ≠ 2) (h3 : 3 ∉ P) (he : 4 ≤ e)
    (E : (2^5+1)*(1+3^e)*∏p∈P,(p+1) = 2^(5+1)*3^e*∏p∈P,p) : False := by
  obtain ⟨st,se,same,_,_,_,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h11 : 11 ∈ P := se 11 (by norm_num) (by decide) (by decide) (by decide +kernel)
  let F : Finset ℕ := {11}
  have hF : F ⊆ P := by
    intro q hq
    simp only [F,Finset.mem_insert,Finset.mem_singleton] at hq
    rcases hq with rfl <;> assumption
  apply small_a_kill (K:=41) (ban:=∅) (by decide) hF hp h3 he E
  · simp
  · decide +kernel

theorem low_a_6 {e : ℕ} {P : Finset ℕ} (hp : ∀ p ∈ P, p.Prime ∧ p ≠ 2) (h3 : 3 ∉ P) (he : 4 ≤ e)
    (E : (2^6+1)*(1+3^e)*∏p∈P,(p+1) = 2^(6+1)*3^e*∏p∈P,p) : False := by
  obtain ⟨st,se,same,_,_,_,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h5 : 5 ∈ P := se 5 (by norm_num) (by decide) (by decide) (by decide +kernel)
  have h13 : 13 ∈ P := se 13 (by norm_num) (by decide) (by decide) (by decide +kernel)
  have h7 : 7 ∈ P := st 7 (by norm_num) (by decide) (by decide) 13 h13 (by decide +kernel)
  let F : Finset ℕ := {5,7,13}
  have hF : F ⊆ P := by
    intro q hq
    simp only [F,Finset.mem_insert,Finset.mem_singleton] at hq
    rcases hq with rfl | rfl | rfl <;> assumption
  apply small_a_kill (K:=41) (ban:=∅) (by decide) hF hp h3 he E
  · simp
  · decide +kernel

theorem low_a_7 {e : ℕ} {P : Finset ℕ} (hp : ∀ p ∈ P, p.Prime ∧ p ≠ 2) (h3 : 3 ∉ P) (he : 4 ≤ e)
    (E : (2^7+1)*(1+3^e)*∏p∈P,(p+1) = 2^(7+1)*3^e*∏p∈P,p) : False := by
  obtain ⟨st,se,same,_,_,_,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h43 : 43 ∈ P := se 43 (by norm_num) (by decide) (by decide) (by decide +kernel)
  have h11 : 11 ∈ P := st 11 (by norm_num) (by decide) (by decide) 43 h43 (by decide +kernel)
  let F : Finset ℕ := {11,43}
  have hF : F ⊆ P := by
    intro q hq
    simp only [F,Finset.mem_insert,Finset.mem_singleton] at hq
    rcases hq with rfl | rfl <;> assumption
  apply small_a_kill (K:=41) (ban:=∅) (by decide) hF hp h3 he E
  · simp
  · decide +kernel

theorem low_a_8 {e : ℕ} {P : Finset ℕ} (hp : ∀ p ∈ P, p.Prime ∧ p ≠ 2) (h3 : 3 ∉ P) (he : 4 ≤ e)
    (E : (2^8+1)*(1+3^e)*∏p∈P,(p+1) = 2^(8+1)*3^e*∏p∈P,p) : False := by
  obtain ⟨st,se,same,_,_,_,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h257 : 257 ∈ P := se 257 (by norm_num) (by decide) (by decide) (by decide +kernel)
  have h43 : 43 ∈ P := st 43 (by norm_num) (by decide) (by decide) 257 h257 (by decide +kernel)
  have h11 : 11 ∈ P := st 11 (by norm_num) (by decide) (by decide) 43 h43 (by decide +kernel)
  let F : Finset ℕ := {11,43,257}
  have hF : F ⊆ P := by
    intro q hq
    simp only [F,Finset.mem_insert,Finset.mem_singleton] at hq
    rcases hq with rfl | rfl | rfl <;> assumption
  apply small_a_kill (K:=41) (ban:=∅) (by decide) hF hp h3 he E
  · simp
  · decide +kernel

theorem low_a_9 {e : ℕ} {P : Finset ℕ} (hp : ∀ p ∈ P, p.Prime ∧ p ≠ 2) (h3 : 3 ∉ P) (he : 4 ≤ e)
    (E : (2^9+1)*(1+3^e)*∏p∈P,(p+1) = 2^(9+1)*3^e*∏p∈P,p) : False := by
  obtain ⟨st,se,same,_,_,_,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h19 : 19 ∈ P := se 19 (by norm_num) (by decide) (by decide) (by decide +kernel)
  have h5 : 5 ∈ P := st 5 (by norm_num) (by decide) (by decide) 19 h19 (by decide +kernel)
  let F : Finset ℕ := {5,19}
  have hF : F ⊆ P := by
    intro q hq
    simp only [F,Finset.mem_insert,Finset.mem_singleton] at hq
    rcases hq with rfl | rfl <;> assumption
  apply small_a_kill (K:=41) (ban:=∅) (by decide) hF hp h3 he E
  · simp
  · decide +kernel

theorem low_a_11 {e : ℕ} {P : Finset ℕ} (hp : ∀ p ∈ P, p.Prime ∧ p ≠ 2) (h3 : 3 ∉ P) (he : 4 ≤ e)
    (E : (2^11+1)*(1+3^e)*∏p∈P,(p+1) = 2^(11+1)*3^e*∏p∈P,p) : False := by
  obtain ⟨st,se,same,_,_,_,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h683 : 683 ∈ P := se 683 (by norm_num) (by decide) (by decide) (by decide +kernel)
  have h19 : 19 ∈ P := st 19 (by norm_num) (by decide) (by decide) 683 h683 (by decide +kernel)
  have h5 : 5 ∈ P := st 5 (by norm_num) (by decide) (by decide) 19 h19 (by decide +kernel)
  let F : Finset ℕ := {5,19,683}
  have hF : F ⊆ P := by
    intro q hq
    simp only [F,Finset.mem_insert,Finset.mem_singleton] at hq
    rcases hq with rfl | rfl | rfl <;> assumption
  apply small_a_kill (K:=41) (ban:=∅) (by decide) hF hp h3 he E
  · simp
  · decide +kernel

theorem low_a_13 {e : ℕ} {P : Finset ℕ} (hp : ∀ p ∈ P, p.Prime ∧ p ≠ 2) (h3 : 3 ∉ P) (he : 4 ≤ e)
    (E : (2^13+1)*(1+3^e)*∏p∈P,(p+1) = 2^(13+1)*3^e*∏p∈P,p) : False := by
  obtain ⟨st,se,same,_,_,_,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h2731 : 2731 ∈ P := se 2731 (by norm_num) (by decide) (by decide) (by decide +kernel)
  have h683 : 683 ∈ P := st 683 (by norm_num) (by decide) (by decide) 2731 h2731 (by decide +kernel)
  have h19 : 19 ∈ P := st 19 (by norm_num) (by decide) (by decide) 683 h683 (by decide +kernel)
  have h5 : 5 ∈ P := st 5 (by norm_num) (by decide) (by decide) 19 h19 (by decide +kernel)
  let F : Finset ℕ := {5,19,683,2731}
  have hF : F ⊆ P := by
    intro q hq
    simp only [F,Finset.mem_insert,Finset.mem_singleton] at hq
    rcases hq with rfl | rfl | rfl | rfl <;> assumption
  apply small_a_kill (K:=41) (ban:=∅) (by decide) hF hp h3 he E
  · simp
  · decide +kernel

theorem low_a_15 {e : ℕ} {P : Finset ℕ} (hp : ∀ p ∈ P, p.Prime ∧ p ≠ 2) (h3 : 3 ∉ P) (he : 4 ≤ e)
    (E : (2^15+1)*(1+3^e)*∏p∈P,(p+1) = 2^(15+1)*3^e*∏p∈P,p) : False := by
  obtain ⟨st,se,same,_,_,_,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h11 : 11 ∈ P := se 11 (by norm_num) (by decide) (by decide) (by decide +kernel)
  have h331 : 331 ∈ P := se 331 (by norm_num) (by decide) (by decide) (by decide +kernel)
  have h83 : 83 ∈ P := st 83 (by norm_num) (by decide) (by decide) 331 h331 (by decide +kernel)
  have h7 : 7 ∈ P := st 7 (by norm_num) (by decide) (by decide) 83 h83 (by decide +kernel)
  let F : Finset ℕ := {7,11,83,331}
  have hF : F ⊆ P := by
    intro q hq
    simp only [F,Finset.mem_insert,Finset.mem_singleton] at hq
    rcases hq with rfl | rfl | rfl | rfl <;> assumption
  apply small_a_kill (K:=41) (ban:=∅) (by decide) hF hp h3 he E
  · simp
  · decide +kernel

theorem low_a_16 {e : ℕ} {P : Finset ℕ} (hp : ∀ p ∈ P, p.Prime ∧ p ≠ 2) (h3 : 3 ∉ P) (he : 4 ≤ e)
    (E : (2^16+1)*(1+3^e)*∏p∈P,(p+1) = 2^(16+1)*3^e*∏p∈P,p) : False := by
  obtain ⟨st,se,same,_,_,_,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h65537 : 65537 ∈ P := se 65537 (by norm_num) (by decide) (by decide) (by decide +kernel)
  have h11 : 11 ∈ P := st 11 (by norm_num) (by decide) (by decide) 65537 h65537 (by decide +kernel)
  have h331 : 331 ∈ P := st 331 (by norm_num) (by decide) (by decide) 65537 h65537 (by decide +kernel)
  have h83 : 83 ∈ P := st 83 (by norm_num) (by decide) (by decide) 331 h331 (by decide +kernel)
  have h7 : 7 ∈ P := st 7 (by norm_num) (by decide) (by decide) 83 h83 (by decide +kernel)
  let F : Finset ℕ := {7,11,83,331,65537}
  have hF : F ⊆ P := by
    intro q hq
    simp only [F,Finset.mem_insert,Finset.mem_singleton] at hq
    rcases hq with rfl | rfl | rfl | rfl | rfl <;> assumption
  apply small_a_kill (K:=41) (ban:=∅) (by decide) hF hp h3 he E
  · simp
  · decide +kernel

theorem low_a_17 {e : ℕ} {P : Finset ℕ} (hp : ∀ p ∈ P, p.Prime ∧ p ≠ 2) (h3 : 3 ∉ P) (he : 4 ≤ e)
    (E : (2^17+1)*(1+3^e)*∏p∈P,(p+1) = 2^(17+1)*3^e*∏p∈P,p) : False := by
  obtain ⟨st,se,same,_,_,_,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h43691 : 43691 ∈ P := se 43691 (by norm_num) (by decide) (by decide) (by decide +kernel)
  have h11 : 11 ∈ P := st 11 (by norm_num) (by decide) (by decide) 43691 h43691 (by decide +kernel)
  have h331 : 331 ∈ P := st 331 (by norm_num) (by decide) (by decide) 43691 h43691 (by decide +kernel)
  have h83 : 83 ∈ P := st 83 (by norm_num) (by decide) (by decide) 331 h331 (by decide +kernel)
  have h7 : 7 ∈ P := st 7 (by norm_num) (by decide) (by decide) 83 h83 (by decide +kernel)
  let F : Finset ℕ := {7,11,83,331,43691}
  have hF : F ⊆ P := by
    intro q hq
    simp only [F,Finset.mem_insert,Finset.mem_singleton] at hq
    rcases hq with rfl | rfl | rfl | rfl | rfl <;> assumption
  apply small_a_kill (K:=41) (ban:=∅) (by decide) hF hp h3 he E
  · simp
  · decide +kernel

theorem low_a_19 {e : ℕ} {P : Finset ℕ} (hp : ∀ p ∈ P, p.Prime ∧ p ≠ 2) (h3 : 3 ∉ P) (he : 4 ≤ e)
    (E : (2^19+1)*(1+3^e)*∏p∈P,(p+1) = 2^(19+1)*3^e*∏p∈P,p) : False := by
  obtain ⟨st,se,same,_,_,_,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h174763 : 174763 ∈ P := se 174763 (by norm_num) (by decide) (by decide) (by decide +kernel)
  have h43691 : 43691 ∈ P := st 43691 (by norm_num) (by decide) (by decide) 174763 h174763 (by decide +kernel)
  have h11 : 11 ∈ P := st 11 (by norm_num) (by decide) (by decide) 43691 h43691 (by decide +kernel)
  have h331 : 331 ∈ P := st 331 (by norm_num) (by decide) (by decide) 43691 h43691 (by decide +kernel)
  have h83 : 83 ∈ P := st 83 (by norm_num) (by decide) (by decide) 331 h331 (by decide +kernel)
  have h7 : 7 ∈ P := st 7 (by norm_num) (by decide) (by decide) 83 h83 (by decide +kernel)
  let F : Finset ℕ := {7,11,83,331,43691,174763}
  have hF : F ⊆ P := by
    intro q hq
    simp only [F,Finset.mem_insert,Finset.mem_singleton] at hq
    rcases hq with rfl | rfl | rfl | rfl | rfl | rfl <;> assumption
  apply small_a_kill (K:=41) (ban:=∅) (by decide) hF hp h3 he E
  · simp
  · decide +kernel

theorem low_a_21 {e : ℕ} {P : Finset ℕ} (hp : ∀ p ∈ P, p.Prime ∧ p ≠ 2) (h3 : 3 ∉ P) (he : 4 ≤ e)
    (E : (2^21+1)*(1+3^e)*∏p∈P,(p+1) = 2^(21+1)*3^e*∏p∈P,p) : False := by
  obtain ⟨st,se,same,_,_,_,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h43 : 43 ∈ P := se 43 (by norm_num) (by decide) (by decide) (by decide +kernel)
  have h5419 : 5419 ∈ P := se 5419 (by norm_num) (by decide) (by decide) (by decide +kernel)
  have h11 : 11 ∈ P := st 11 (by norm_num) (by decide) (by decide) 43 h43 (by decide +kernel)
  have h5 : 5 ∈ P := st 5 (by norm_num) (by decide) (by decide) 5419 h5419 (by decide +kernel)
  have h271 : 271 ∈ P := st 271 (by norm_num) (by decide) (by decide) 5419 h5419 (by decide +kernel)
  have h17 : 17 ∈ P := st 17 (by norm_num) (by decide) (by decide) 271 h271 (by decide +kernel)
  let F : Finset ℕ := {5,11,17,43,271,5419}
  have hF : F ⊆ P := by
    intro q hq
    simp only [F,Finset.mem_insert,Finset.mem_singleton] at hq
    rcases hq with rfl | rfl | rfl | rfl | rfl | rfl <;> assumption
  apply small_a_kill (K:=70) (ban:={5}) (by decide) hF hp h3 he E
  · intro p hq r hr hdiv
    obtain ⟨hP,hout⟩ := Finset.mem_sdiff.mp hq
    simp only [Finset.mem_singleton] at hr
    subst r
    have eq := same 5 (by decide) (by decide) (by decide) p hP 5419 h5419 hdiv (by decide)
    apply hout
    rw [eq]
    decide +kernel
  · decide +kernel

theorem low_a_23 {e : ℕ} {P : Finset ℕ} (hp : ∀ p ∈ P, p.Prime ∧ p ≠ 2) (h3 : 3 ∉ P) (he : 4 ≤ e)
    (E : (2^23+1)*(1+3^e)*∏p∈P,(p+1) = 2^(23+1)*3^e*∏p∈P,p) : False := by
  obtain ⟨st,se,same,_,_,_,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h2796203 : 2796203 ∈ P := se 2796203 (by norm_num) (by decide) (by decide) (by decide +kernel)
  have h43 : 43 ∈ P := st 43 (by norm_num) (by decide) (by decide) 2796203 h2796203 (by decide +kernel)
  have h5419 : 5419 ∈ P := st 5419 (by norm_num) (by decide) (by decide) 2796203 h2796203 (by decide +kernel)
  have h11 : 11 ∈ P := st 11 (by norm_num) (by decide) (by decide) 43 h43 (by decide +kernel)
  have h5 : 5 ∈ P := st 5 (by norm_num) (by decide) (by decide) 5419 h5419 (by decide +kernel)
  have h271 : 271 ∈ P := st 271 (by norm_num) (by decide) (by decide) 5419 h5419 (by decide +kernel)
  have h17 : 17 ∈ P := st 17 (by norm_num) (by decide) (by decide) 271 h271 (by decide +kernel)
  let F : Finset ℕ := {5,11,17,43,271,5419,2796203}
  have hF : F ⊆ P := by
    intro q hq
    simp only [F,Finset.mem_insert,Finset.mem_singleton] at hq
    rcases hq with rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> assumption
  apply small_a_kill (K:=70) (ban:={5}) (by decide) hF hp h3 he E
  · intro p hq r hr hdiv
    obtain ⟨hP,hout⟩ := Finset.mem_sdiff.mp hq
    simp only [Finset.mem_singleton] at hr
    subst r
    have eq := same 5 (by decide) (by decide) (by decide) p hP 5419 h5419 hdiv (by decide)
    apply hout
    rw [eq]
    decide +kernel
  · decide +kernel

#print axioms low_a_23
end Erdos1052.SmallABudget
