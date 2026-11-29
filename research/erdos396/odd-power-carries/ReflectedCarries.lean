import Mathlib.Data.Nat.Choose.Factorization
import Mathlib.Data.Nat.Choose.Central
import Mathlib.Data.Nat.ModEq
import Mathlib.Tactic

/-! Complementary pairs of digit positions in the even-indexed blocks of a signed expansion. -/
namespace OMA.Erdos396.ReflectedCarries

private def Cut (n p j : ℕ) : Prop := p^j ≤ 2*(n%(p^j))

private lemma negative_cut {n p j w : ℕ} (hw : 0 < w) (hbig : 2*w≤p^j)
    (hm : p^j∣n+w) : Cut n p j := by
  have h0 : n+w ≡ 0 [MOD p^j] := Nat.modEq_zero_iff_dvd.mpr hm
  have hQ : p^j-w+w ≡ 0 [MOD p^j] := by
    rw [show p^j-w+w=p^j by omega]
    exact Nat.modEq_zero_iff_dvd.mpr dvd_rfl
  have he := Nat.ModEq.add_right_cancel' w (h0.trans hQ.symm)
  change n%(p^j)=(p^j-w)%(p^j) at he
  rw [Nat.mod_eq_of_lt (by omega : p^j-w < p^j)] at he
  unfold Cut
  omega

private lemma count_cuts {n p : ℕ} (hp : p.Prime) (L : Finset ℕ)
    (h : ∀ j ∈ L, 0 < j ∧ Cut n p j) : L.card ≤ n.centralBinom.factorization p := by
  let B := L.sup id + Nat.log p (n+n)+1
  rw [Nat.centralBinom_eq_two_mul_choose, two_mul, Nat.factorization_choose' (n:=n) (k:=n)
    hp (show Nat.log p (n+n) < B by dsimp[B]; omega)]
  apply Finset.card_le_card
  intro j hj
  have hh : j≤L.sup id := Finset.le_sup (f:=id) hj
  obtain ⟨hj0,hcut⟩ := h j hj
  exact Finset.mem_filter.mpr ⟨Finset.mem_Ico.mpr ⟨hj0,by dsimp[B];omega⟩,
    by unfold Cut at hcut; omega⟩

private def encode (e : ℕ) (v : ℕ × ℕ) : ℕ := e*(2*v.1)+v.2+1

private lemma decode {e : ℕ} {v w : ℕ × ℕ} (hv : v.2 < e) (hw : w.2 < e)
    (h : encode e v = encode e w) : v=w := by
  have h' : e*(2*v.1)+v.2=e*(2*w.1)+w.2 := by simpa [encode] using h
  have hq := congrArg (fun z => z/e) h'
  have hr := congrArg (fun z => z%e) h'
  simp only [Nat.mul_add_div (by omega : 0 < e), Nat.div_eq_of_lt hv, Nat.div_eq_of_lt hw,
    Nat.add_zero] at hq
  simp only [Nat.mul_add_mod, Nat.mod_eq_of_lt hv, Nat.mod_eq_of_lt hw] at hr
  exact Prod.ext (by omega) hr

private def cell (b e n p : ℕ) (z : Fin b × Fin e) : ℕ × ℕ :=
  if p^(encode e (z.1.val+1,z.2.val)) ≤ 2*(n%p^(encode e (z.1.val+1,z.2.val)))
  then (z.1.val+1,z.2.val)
  else (2*b-z.1.val,e-1-z.2.val)

private lemma cell_col {b e n p : ℕ} (z : Fin b × Fin e) : (cell b e n p z).2 < e := by
  have := z.2.isLt
  unfold cell
  split <;> simp only <;> omega

private lemma cell_injective (b e n p : ℕ) : Function.Injective (cell b e n p) := by
  rintro ⟨⟨i,hi⟩,⟨j,hj⟩⟩ ⟨⟨u,hu⟩,⟨v,hv⟩⟩ h
  unfold cell at h
  split at h <;> split at h <;> simp only [Prod.mk.injEq] at h <;>
    apply Prod.ext <;> apply Fin.ext <;> dsimp at * <;> omega

private theorem reflected_count {b e n p : ℕ} (hp : p.Prime)
    (h : ∀ z : Fin b × Fin e, Cut n p (encode e (z.1.val+1,z.2.val)) ∨
      Cut n p (encode e (2*b-z.1.val,e-1-z.2.val))) :
    b*e ≤ n.centralBinom.factorization p := by
  let f : Fin b × Fin e → ℕ := fun z => encode e (cell b e n p z)
  have hf : Function.Injective f := by
    intro v w hvw
    exact cell_injective b e n p (decode (cell_col v) (cell_col w) hvw)
  have c := count_cuts hp (Finset.univ.image f) (by
    intro j hj
    obtain ⟨z,_,rfl⟩ := Finset.mem_image.mp hj
    constructor
    · dsimp [f,encode]; omega
    · have hz := h z
      dsimp [f,cell]
      split
      · assumption
      · exact hz.resolve_left (by assumption))
  simpa [Finset.card_image_of_injective _ hf] using c

theorem reflected_blocks {b e n p : ℕ} (hp : p.Prime) (w : ℕ → ℕ)
    (hd : ∀ i : ℕ, 0 < i → i ≤ 2 * b → 0 < w i ∧ p ^ ((2 * i + 1) * e) ∣ n + w i)
    (hs : ∀ i h : ℕ, 0 < i → i ≤ 2 * b → h ≤ e → i * e < (2 * b + 1) * h →
      2*w i≤p^(2*i*e+h)) : b*e ≤ n.centralBinom.factorization p := by
  apply reflected_count hp
  intro z
  let i:=z.1.val+1
  let h:=z.2.val+1
  have hi : 0 < i ∧ i≤b := by have := z.1.isLt; dsimp[i];omega
  have hh : 0 < h ∧ h≤e := by have := z.2.isLt; dsimp[h];omega
  have pay (a c : ℕ) (ha : 0 < a ∧ a≤2*b) (hc : 0 < c ∧ c≤e)
      (ht : a*e < (2*b+1)*c) : Cut n p (2*a*e+c) := by
    obtain ⟨hpos,hw⟩ := hd a ha.1 ha.2
    apply negative_cut hpos (hs a c ha.1 ha.2 hc.2 ht)
    apply dvd_trans (Nat.pow_dvd_pow p ?_) hw
    nlinarith [hc.2]
  by_cases ht : i*e < (2*b+1)*h
  · left
    convert pay i h ⟨hi.1,by omega⟩ hh ht using 1; dsimp[i,h,encode]; ring
  · right
    let a:=2*b-z.1.val
    let c:=e-z.2.val
    have haf : a+z.1.val=2*b := by have := z.1.isLt; dsimp[a]; omega
    have hcf : c+z.2.val=e := by have := z.2.isLt; dsimp[c]; omega
    have ha : 0 < a ∧ a≤2*b := by have := z.1.isLt; omega
    have hc : 0 < c ∧ c≤e := by have := z.2.isLt; omega
    have qt : a*e < (2*b+1)*c := by
      dsimp [i,h] at ht
      nlinarith [show (a+z.1.val)*e=(2*b)*e by rw [haf],
        show (2*b+1)*(c+z.2.val)=(2*b+1)*e by rw [hcf]]
    have final := pay a c ha hc qt
    have dz : e-1-z.2.val+1=c := by have := z.2.isLt; omega
    simpa [encode,Nat.mul_comm e (2*a),Nat.add_assoc,dz,a] using final

private def Q₂ (y : ℕ) := 10*y^2+15*y+6
private def Q₄ (y : ℕ) := 5*y^4+10*y^3+10*y^2+5*y+1

/-- At n=c y⁵+18, the factor y+1 pays every prime power in the explicit upper range. -/
theorem fifth_power {n y c p e : ℕ} (hp : p.Prime) (hc : 0<c) (hy : 2≤y)
    (hn : n=c*y^5+18) (hdiv : p^e∣y+1) (hscale : (64*c*y)^6≤(p^e)^7) :
    e ≤ n.centralBinom.factorization p := by
  let w := fun i => if i=1 then c*Q₂ y-18 else c*Q₄ y-18
  have h₂ : 18<c*Q₂ y := by dsimp[Q₂]; nlinarith
  have h₄ : 18<c*Q₄ y := by
    have hh : 18<Q₄ y := by dsimp[Q₄];nlinarith [Nat.pow_le_pow_left hy 2]
    have ht := Nat.mul_le_mul_right (Q₄ y) (show 1≤c by omega)
    exact hh.trans_le (by simpa using ht)
  have eq₂ : w 1+18=c*Q₂ y := by dsimp[w]; omega
  have eq₄ : w 2+18=c*Q₄ y := by dsimp[w]; omega
  have dw₂ : (p^e)^3 ∣ n+w 1 := by
    obtain ⟨x,hx⟩ := Nat.exists_eq_add_of_le hy
    have pol : n+w 1=c*(y+1)^3*(x^2+x+4) := by
      have hring : y^5+Q₂ y=(y+1)^3*(x^2+x+4) := by rw[hx];dsimp[Q₂];ring
      calc n+w 1 = c*(y^5+Q₂ y) := by rw[hn];nlinarith [eq₂]
           _ = c*(y+1)^3*(x^2+x+4) := by rw[hring];ring
    rw[pol]
    exact dvd_mul_of_dvd_left (dvd_mul_of_dvd_right (pow_dvd_pow_of_dvd hdiv 3) c) _
  have dw₄ : (p^e)^5 ∣ n+w 2 := by
    have pol : n+w 2=c*(y+1)^5 := by rw[hn];dsimp[Q₄] at eq₄;nlinarith [eq₄]
    rw[pol];exact dvd_mul_of_dvd_right (pow_dvd_pow_of_dvd hdiv 5) c
  let B:=64*c*y
  have v₁ := Nat.pow_le_pow_right (by omega : 0<y) (by decide : 1≤2)
  have v₀ := Nat.pow_le_pow_right (by omega : 0<y) (by decide : 0≤2)
  have u₁ := Nat.pow_le_pow_right (by omega : 0<y) (by decide : 1≤4)
  have u₂ := Nat.pow_le_pow_right (by omega : 0<y) (by decide : 2≤4)
  have u₃ := Nat.pow_le_pow_right (by omega : 0<y) (by decide : 3≤4)
  have u₀ := Nat.pow_le_pow_right (by omega : 0<y) (by decide : 0≤4)
  have small (i : ℕ) (hi : 0 < i ∧ i≤2) : 2*w i≤B^(2*i) := by
    have hx : 2*c*Q₂ y≤64*c*y^2 := by
      have : 2*Q₂ y≤64*y^2 := by dsimp[Q₂]; nlinarith [v₁,v₀]
      nlinarith [Nat.mul_le_mul_left c this]
    have hu : 2*c*Q₄ y≤64*c*y^4 := by
      have : 2*Q₄ y≤64*y^4 := by dsimp[Q₄]; nlinarith [u₁,u₂,u₃,u₀]
      nlinarith [Nat.mul_le_mul_left c this]
    have s₂ : 64*c≤(64*c)^2 := by nlinarith
    have s₄ : 64*c≤(64*c)^4 := by
      simpa using Nat.pow_le_pow_right (by positivity : 0<64*c) (by decide : 1≤4)
    rcases (by omega : i=1 ∨ i=2) with rfl|rfl
    · dsimp[B];rw[mul_pow];nlinarith [Nat.mul_le_mul_right (y^2) s₂]
    · dsimp[B];rw[mul_pow];nlinarith [Nat.mul_le_mul_right (y^4) s₄]
  have result := reflected_blocks (b:=1) (e:=e) (n:=n) hp w (by
    intro i hi ha
    rcases (by omega : i=1 ∨ i=2) with rfl|rfl
    · exact ⟨by omega,by simpa [←pow_mul,Nat.mul_comm] using dw₂⟩
    · exact ⟨by omega,by simpa [←pow_mul,Nat.mul_comm] using dw₄⟩) (by
    intro i h hi ha _ ht
    apply (small i ⟨hi,by omega⟩).trans
    apply (Nat.pow_le_pow_iff_left (n:=6) (by decide)).mp
    calc (B^(2*i))^6 = (B^6)^(2*i) := by rw[←pow_mul,←pow_mul];congr 1;ring
         _ ≤ ((p^e)^7)^(2*i) := Nat.pow_le_pow_left hscale _
         _ = p^(14*i*e) := by rw[←pow_mul,←pow_mul];congr 1;ring
         _ ≤ p^(6*(2*i*e+h)) := Nat.pow_le_pow_right hp.pos (by nlinarith)
         _ = (p^(2*i*e+h))^6 := by rw[←pow_mul];congr 1;ring)
  simpa using result

#print axioms reflected_blocks
#print axioms fifth_power
end OMA.Erdos396.ReflectedCarries
