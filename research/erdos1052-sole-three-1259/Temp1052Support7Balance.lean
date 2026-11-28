import Temp1052Support7Properties
import Temp1052Support35Tail
import Temp1052LowerTwoHundred
/-! Small prime support forced by the 41,7 transition. -/
namespace Erdos1052.Support7
open OMA.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1

theorem support_balance {a e : ℕ} {P : Finset ℕ} (hp : ∀ p ∈ P, p.Prime ∧ p ≠ 2)
    (h3 : 3∉P) (ha : 201≤a) (he : 5≤e)
    (E : (2^a+1)*(1+3^e)*∏p∈P,(p+1) = 2^(a+1)*3^e*∏p∈P,p) : 7∈P := by
  by_contra hbad
  have hgood := eligible hp h3 E hbad
  obtain ⟨hb,ht⟩ := potential_props hp hgood
  obtain ⟨L,hL,hleaf,H⟩ := master_gen hp (@prime_dvd_three_pow e) (by positivity) E β hb
    (fun p hP c hC hd _ hneq => ht p hP c hC hd hneq)
  let S := L.filter (·≤1000)
  have hSL : S⊆L := Finset.filter_subset _ _
  let Q := L\S
  have hqL {q} (hq : q∈Q) : q∈L := (Finset.mem_sdiff.mp hq).1
  have hQlarge (q) (hq : q∈Q) : 1000<q := by
    by_contra! hh; exact (Finset.mem_sdiff.mp hq).2 (Finset.mem_filter.mpr ⟨hqL hq,hh⟩)
  have hcoord (q) (hq : q∈Q) : ∃ x, SupportTail.size x=q+1 := by
    have Hleaf := hleaf q (hqL hq)
    obtain ⟨i,j,hrep⟩ := two_pow_mul_pow_of_odd_primes_eq (M:=q+1) (z:=3) (by omega)
      (fun p hpr h2 hd => Finset.mem_singleton.mp (Hleaf p hpr h2 hd))
    have hqodd := (hp q (hL (hqL hq))).1.odd_of_ne_two (hp q (hL (hqL hq))).2
    have hi : 0 < i := by
      by_contra! hz
      have hi0 : i=0 := by omega
      simp [hi0] at hrep
      have odd3 : Odd (3^j:ℕ) := (show Odd (3:ℕ) by decide).pow
      obtain ⟨t,ht⟩ := odd3
      obtain ⟨u,hu⟩ := hqodd
      omega
    exact ⟨(i-1,j),by simpa [SupportTail.size,show i-1+1=i by omega] using hrep.symm⟩
  have hsmall : S ⊆ roots.toFinset := by
    intro p hS
    obtain ⟨hpL,hle⟩ := Finset.mem_filter.mp hS
    have hpg := hgood p (hL hpL) hle
    have hr := List.all_eq_true.mp terminal_data p hpg
    simp only [Bool.or_eq_true,List.contains_iff_mem,List.any_eq_true,decide_eq_true_eq] at hr
    rcases hr with hroot|⟨c,hcg,hd⟩
    · exact List.mem_toFinset.mpr hroot
    · have hc := good_info hcg
      have impossible := Finset.mem_singleton.mp (hleaf p hpL c hc.1 (by omega) hd)
      omega
  have hsr (p) (h : p∈roots.toFinset) : 1≤β p := of_decide_eq_true (List.all_eq_true.mp root_data p (List.mem_toFinset.mp h))
  have hSprod := Finset.prod_le_prod_of_subset_of_one_le hsmall (f:=β)
    (fun p h => (by norm_num : (0:ℚ)≤1).trans (hsr p (hsmall h))) (fun p h _ => hsr p h)
  have hQprod : ∏q∈Q,β q ≤ 1/(1-(665161/82944000:ℚ)) := by
    have H := Support35Tail.terminal_product Q hQlarge (fun q h => (hp q (hL (hqL h))).1) hcoord
    convert H using 1
    apply Finset.prod_congr rfl; intro q h
    have hnot : q ∉ good := fun hg => by have := (good_info hg).2.2.1; have := hQlarge q h; omega
    simp [β,hnot,B]
  have hprod : ∏q∈L,β q ≤ (∏q∈roots.toFinset,β q)/(1-(665161/82944000:ℚ)) := by
    rw [← Finset.prod_sdiff hSL (f:=β)]
    simpa [Q,mul_comm,div_eq_mul_inv] using mul_le_mul hQprod hSprod
      (Finset.prod_nonneg fun p h => (by norm_num : (0:ℚ)≤1).trans (hsr p (hsmall h))) (by norm_num)
  have ha' : 1+1/(2:ℚ)^a ≤ 1+1/2^201 := by
    exact add_le_add_right (one_div_le_one_div_of_le (by positivity) (pow_le_pow_right₀ (a:=(2:ℚ)) (by norm_num) ha)) 1
  have he' : ((↑(1+3^e:ℕ)):ℚ)/↑(3^e:ℕ) ≤ 244/243 := by
    push_cast
    apply (div_le_iff₀ (by positivity)).2
    have h := pow_le_pow_right₀ (a:=(3:ℚ)) (by norm_num) he
    norm_num at h; linarith
  have hpos : 0 ≤ ∏q∈L,β q := Finset.prod_nonneg fun q h => (by unfold W; positivity : 0≤W q).trans (hb q (hL h)).1
  apply (not_lt_of_ge H)
  apply lt_of_le_of_lt _ total
  exact mul_le_mul (mul_le_mul ha' he' (by positivity) (by positivity)) hprod hpos (by positivity)

#print axioms support_balance
end Erdos1052.Support7
