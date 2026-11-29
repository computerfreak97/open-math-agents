import Mathlib.Data.Nat.Choose.Factorization
import Mathlib.Data.Nat.Choose.Central
import Mathlib.Data.Nat.ModEq
import Mathlib.Tactic

/-! Full prime-power payment on the third cyclotomic factor of a twelfth power.
Three negative polynomial prefixes give disjoint intervals of Kummer carries. -/
namespace OMA.Erdos396.CyclotomicCarries

private lemma half_negative {n Q w : ℕ} (hw : 0<w) (hbig : 2*w≤Q) (hm : Q∣n+w) :
    Q≤2*(n%Q) := by
  have h0 : n+w ≡ 0 [MOD Q] := Nat.modEq_zero_iff_dvd.mpr hm
  have hQ : Q-w+w ≡ 0 [MOD Q] := by rw [show Q-w+w=Q by omega]; exact Nat.modEq_zero_iff_dvd.mpr dvd_rfl
  have he := Nat.ModEq.add_right_cancel' w (h0.trans hQ.symm)
  change n%Q=(Q-w)%Q at he
  rw [Nat.mod_eq_of_lt (by omega : Q-w<Q)] at he
  omega

theorem covered_levels {n p b : ℕ} (hp : p.Prime) (L : Finset ℕ)
    (cert : ∀ j ∈ L, 0 < j ∧ j ≤ b ∧ ∃ w, 0 < w ∧ 2*w ≤ p^j ∧ p^j ∣ n+w) :
    L.card ≤ n.centralBinom.factorization p := by
  let bound := b+Nat.log p (n+n)+1
  rw [Nat.centralBinom_eq_two_mul_choose, two_mul,
    Nat.factorization_choose' (n:=n) (k:=n) hp (show Nat.log p (n+n)<bound by dsimp [bound]; omega)]
  apply Finset.card_le_card
  intro j hj
  obtain ⟨hj0,hjb,w,hw,hh,hd⟩ := cert j hj
  exact Finset.mem_filter.mpr ⟨Finset.mem_Ico.mpr ⟨hj0,by dsimp [bound];omega⟩,
    by have h := half_negative hw hh hd; omega⟩

theorem three_prefixes {p n e w₂ w₄ w₅ : ℕ} (hp : p.Prime)
    (h₂ : 0<w₂ ∧ p^(3*e)∣n+w₂) (h₄ : 0<w₄ ∧ p^(5*e)∣n+w₄)
    (h₅ : 0<w₅ ∧ p^(6*e)∣n+w₅)
    (s₂ : ∀ j, 65*e < 25*j → 2*w₂≤p^j)
    (s₄ : ∀ j, 117*e < 25*j → 2*w₄≤p^j)
    (s₅ : ∀ j, 143*e < 25*j → 2*w₅≤p^j) :
    e ≤ n.centralBinom.factorization p := by
  let A := Finset.Ico (65*e/25+1) (3*e+1)
  let B := Finset.Ico (117*e/25+1) (5*e+1)
  let C := Finset.Ico (143*e/25+1) (6*e+1)
  have sepAB : Disjoint A B := by
    apply Finset.disjoint_left.mpr
    intro j ha hb
    obtain ⟨_,ha'⟩ := Finset.mem_Ico.mp ha
    obtain ⟨hb',_⟩ := Finset.mem_Ico.mp hb
    omega
  have sepC : Disjoint (A∪B) C := by
    apply Finset.disjoint_left.mpr
    intro j hab hc
    obtain ⟨hc',_⟩ := Finset.mem_Ico.mp hc
    rcases Finset.mem_union.mp hab with ha|hb
    · obtain ⟨_,ha'⟩ := Finset.mem_Ico.mp ha; omega
    · obtain ⟨_,hb'⟩ := Finset.mem_Ico.mp hb; omega
  have count : e ≤ (A∪B∪C).card := by
    rw [Finset.card_union_of_disjoint sepC,Finset.card_union_of_disjoint sepAB]
    simp only [A,B,C,Nat.card_Ico]
    omega
  apply count.trans (covered_levels (b:=6*e) hp (A∪B∪C) ?_)
  intro j hj
  rcases Finset.mem_union.mp hj with hab|hc
  · rcases Finset.mem_union.mp hab with ha|hb
    · obtain ⟨hlo,hhi⟩ := Finset.mem_Ico.mp ha
      exact ⟨by omega,by omega,w₂,h₂.1,s₂ j (by omega),(pow_dvd_pow p (by omega : j≤3*e)).trans h₂.2⟩
    · obtain ⟨hlo,hhi⟩ := Finset.mem_Ico.mp hb
      exact ⟨by omega,by omega,w₄,h₄.1,s₄ j (by omega),(pow_dvd_pow p (by omega : j≤5*e)).trans h₄.2⟩
  · obtain ⟨hlo,hhi⟩ := Finset.mem_Ico.mp hc
    exact ⟨by omega,by omega,w₅,h₅.1,s₅ j (by omega),(pow_dvd_pow p (by omega : j≤6*e)).trans h₅.2⟩

def G (x : ℕ) := x^2+x+1

def B2 (x : ℕ) : ℕ := 18*x^5 + 36*x^4 + 50*x^3 + 36*x^2 + 18*x + 3
def Q2 (x : ℤ) : ℤ := x^6 - 3*x^5 + 3*x^4 + 2*x^3 - 9*x^2 + 9*x + 3

private theorem multiple2 {p e c x n : ℕ} (base : p^e∣G x) (hn : n+1=c*x^12) :
    p^(3*e)∣n+(c*B2 x+1) := by
  apply Int.natCast_dvd_natCast.mp
  push_cast
  have b : (p:ℤ)^e ∣ (G x:ℤ) := by exact_mod_cast base
  rw [Nat.mul_comm 3 e,pow_mul]
  apply (pow_dvd_pow_of_dvd b 3).trans
  refine ⟨(c:ℤ)*Q2 x,?_⟩
  have hn₂ : (n:ℤ)+1=(c:ℤ)*(x:ℤ)^12 := by exact_mod_cast hn
  simp only [B2, Q2, G, Nat.cast_add, Nat.cast_mul, Nat.cast_pow, Nat.cast_ofNat]
  linear_combination hn₂

private theorem size2 {x c : ℕ} (hx : 0<x) (hc : 0<c) :
    2*(c*B2 x+1)≤(4096*c*x)^5 := by
  have pol : B2 x+1≤2048*x^5 := by
    dsimp [B2]
    have h0 := Nat.pow_le_pow_right hx (by decide : 0≤5)
    have h1 := Nat.pow_le_pow_right hx (by decide : 1≤5)
    have h2 := Nat.pow_le_pow_right hx (by decide : 2≤5)
    have h3 := Nat.pow_le_pow_right hx (by decide : 3≤5)
    have h4 := Nat.pow_le_pow_right hx (by decide : 4≤5)
    simp only [pow_zero,pow_one] at *
    omega
  calc 2*(c*B2 x+1) ≤ 2*c*(B2 x+1) := by nlinarith
       _ ≤ 2*c*(2048*x^5) := Nat.mul_le_mul_left _ pol
       _ = (4096*c)*x^5 := by ring
       _ ≤ (4096*c)^5*x^5 := Nat.mul_le_mul_right _ (Nat.le_self_pow (by decide : 5≠0) _)
       _ = (4096*c*x)^5 := by ring

def B4 (x : ℕ) : ℕ := 5*x^9 + 45*x^8 + 126*x^7 + 240*x^6 + 315*x^5 + 315*x^4 + 230*x^3 + 126*x^2 + 45*x + 10
def Q4 (x : ℤ) : ℤ := x^2 - 5*x + 10

private theorem multiple4 {p e c x n : ℕ} (base : p^e∣G x) (hn : n+1=c*x^12) :
    p^(5*e)∣n+(c*B4 x+1) := by
  apply Int.natCast_dvd_natCast.mp
  push_cast
  have b : (p:ℤ)^e ∣ (G x:ℤ) := by exact_mod_cast base
  rw [Nat.mul_comm 5 e,pow_mul]
  apply (pow_dvd_pow_of_dvd b 5).trans
  refine ⟨(c:ℤ)*Q4 x,?_⟩
  have hn₂ : (n:ℤ)+1=(c:ℤ)*(x:ℤ)^12 := by exact_mod_cast hn
  simp only [B4, Q4, G, Nat.cast_add, Nat.cast_mul, Nat.cast_pow, Nat.cast_ofNat]
  linear_combination hn₂

private theorem size4 {x c : ℕ} (hx : 0<x) (hc : 0<c) :
    2*(c*B4 x+1)≤(4096*c*x)^9 := by
  have pol : B4 x+1≤2048*x^9 := by
    dsimp [B4]
    have h0 := Nat.pow_le_pow_right hx (by decide : 0≤9)
    have h1 := Nat.pow_le_pow_right hx (by decide : 1≤9)
    have h2 := Nat.pow_le_pow_right hx (by decide : 2≤9)
    have h3 := Nat.pow_le_pow_right hx (by decide : 3≤9)
    have h4 := Nat.pow_le_pow_right hx (by decide : 4≤9)
    have h5 := Nat.pow_le_pow_right hx (by decide : 5≤9)
    have h6 := Nat.pow_le_pow_right hx (by decide : 6≤9)
    have h7 := Nat.pow_le_pow_right hx (by decide : 7≤9)
    have h8 := Nat.pow_le_pow_right hx (by decide : 8≤9)
    simp only [pow_zero,pow_one] at *
    omega
  calc 2*(c*B4 x+1) ≤ 2*c*(B4 x+1) := by nlinarith
       _ ≤ 2*c*(2048*x^9) := Nat.mul_le_mul_left _ pol
       _ = (4096*c)*x^9 := by ring
       _ ≤ (4096*c)^9*x^9 := Nat.mul_le_mul_right _ (Nat.le_self_pow (by decide : 9≠0) _)
       _ = (4096*c*x)^9 := by ring

def B5 (x : ℕ) : ℕ := 6*x^11 + 21*x^10 + 50*x^9 + 90*x^8 + 126*x^7 + 141*x^6 + 126*x^5 + 90*x^4 + 50*x^3 + 21*x^2 + 6*x + 1
def Q5 (_ : ℤ) : ℤ := 1

private theorem multiple5 {p e c x n : ℕ} (base : p^e∣G x) (hn : n+1=c*x^12) :
    p^(6*e)∣n+(c*B5 x+1) := by
  apply Int.natCast_dvd_natCast.mp
  push_cast
  have b : (p:ℤ)^e ∣ (G x:ℤ) := by exact_mod_cast base
  rw [Nat.mul_comm 6 e,pow_mul]
  apply (pow_dvd_pow_of_dvd b 6).trans
  refine ⟨(c:ℤ)*Q5 x,?_⟩
  have hn₂ : (n:ℤ)+1=(c:ℤ)*(x:ℤ)^12 := by exact_mod_cast hn
  simp only [B5, Q5, G, Nat.cast_add, Nat.cast_mul, Nat.cast_pow, Nat.cast_ofNat]
  linear_combination hn₂

private theorem size5 {x c : ℕ} (hx : 0<x) (hc : 0<c) :
    2*(c*B5 x+1)≤(4096*c*x)^11 := by
  have pol : B5 x+1≤2048*x^11 := by
    dsimp [B5]
    have h0 := Nat.pow_le_pow_right hx (by decide : 0≤11)
    have h1 := Nat.pow_le_pow_right hx (by decide : 1≤11)
    have h2 := Nat.pow_le_pow_right hx (by decide : 2≤11)
    have h3 := Nat.pow_le_pow_right hx (by decide : 3≤11)
    have h4 := Nat.pow_le_pow_right hx (by decide : 4≤11)
    have h5 := Nat.pow_le_pow_right hx (by decide : 5≤11)
    have h6 := Nat.pow_le_pow_right hx (by decide : 6≤11)
    have h7 := Nat.pow_le_pow_right hx (by decide : 7≤11)
    have h8 := Nat.pow_le_pow_right hx (by decide : 8≤11)
    have h9 := Nat.pow_le_pow_right hx (by decide : 9≤11)
    have h10 := Nat.pow_le_pow_right hx (by decide : 10≤11)
    simp only [pow_zero,pow_one] at *
    omega
  calc 2*(c*B5 x+1) ≤ 2*c*(B5 x+1) := by nlinarith
       _ ≤ 2*c*(2048*x^11) := Nat.mul_le_mul_left _ pol
       _ = (4096*c)*x^11 := by ring
       _ ≤ (4096*c)^11*x^11 := Nat.mul_le_mul_right _ (Nat.le_self_pow (by decide : 11≠0) _)
       _ = (4096*c*x)^11 := by ring

private lemma power_cut {p B e j d W : ℕ} (hp : 0<p) (s : B^25≤(p^e)^13)
    (hw : 2*W≤B^d) (h : 13*d*e<25*j) : 2*W≤p^j := by
  apply hw.trans ((Nat.pow_le_pow_iff_left (n:=25) (by decide)).mp ?_)
  calc (B^d)^25 = (B^25)^d := by rw [←pow_mul,←pow_mul,Nat.mul_comm d 25]
       _ ≤ ((p^e)^13)^d := Nat.pow_le_pow_left s _
       _ = p^(13*d*e) := by rw [←pow_mul,←pow_mul];congr 1;ring
       _ ≤ p^(25*j) := Nat.pow_le_pow_right hp h.le
       _ = (p^j)^25 := by rw [←pow_mul,Nat.mul_comm j 25]

theorem prime_power_paid {p e c x n : ℕ} (hp : p.Prime) (hc : 0<c) (hx : 0<x)
    (endpoint : n+1=c*x^12) (base : p^e∣G x) (scale : (4096*c*x)^25≤(p^e)^13) :
    e≤n.centralBinom.factorization p := by
  apply three_prefixes hp ⟨by positivity,multiple2 base endpoint⟩
    ⟨by positivity,multiple4 base endpoint⟩ ⟨by positivity,multiple5 base endpoint⟩
  · intro j hj; exact power_cut hp.pos scale (size2 hx hc) (by omega)
  · intro j hj; exact power_cut hp.pos scale (size4 hx hc) (by omega)
  · intro j hj; exact power_cut hp.pos scale (size5 hx hc) (by omega)

/-- Distinct phase positions j for a prime power give distinct Kummer cuts j*v. -/
theorem multiple_grid_cuts {n p v b : ℕ} (hp : p.Prime) (hv : 0 < v) (J : Finset ℕ)
    (hs : b*v ≤ J.card)
    (hc : ∀ j ∈ J, 0 < j ∧ p^(j*v) ≤ 2*(n % p^(j*v))) :
    b*v ≤ n.centralBinom.factorization p := by
  let F : ℕ → ℕ := fun i => i*v
  have hf : Function.Injective F := by
    intro a b hab
    dsimp [F] at hab
    exact Nat.eq_of_mul_eq_mul_right hv hab
  let bound := J.sup id*v+Nat.log p (n+n)+1
  rw [Nat.centralBinom_eq_two_mul_choose, two_mul, Nat.factorization_choose' (n:=n) (k:=n)
    hp (show Nat.log p (n+n)<bound by dsimp[bound];omega)]
  apply hs.trans
  rw [←Finset.card_image_of_injective J hf]
  apply Finset.card_le_card
  intro j hj
  obtain ⟨r,hr,rfl⟩ := Finset.mem_image.mp hj
  obtain ⟨hr0,hhalf⟩ := hc r hr
  have hupper : r*v ≤ J.sup id*v := Nat.mul_le_mul_right v (Finset.le_sup (f:=id) hr)
  have hlow := Nat.mul_pos hr0 hv
  exact Finset.mem_filter.mpr ⟨Finset.mem_Ico.mpr ⟨hlow,by dsimp[F,bound];omega⟩,
    by dsimp[F];omega⟩

/-- A single prime dividing the order-three factor is paid already at the third cut. -/
theorem first_prefix_prime {n c x p : ℕ} (hp : p.Prime) (hc : 0 < c) (hx : 0 < x)
    (hn : n+1=c*x^12) (hdiv : p∣G x) (hscale : (4096*c*x)^5≤p^3) :
    1 ≤ n.centralBinom.factorization p := by
  have hd : p^3 ∣ n+(c*B2 x+1) := by
    simpa using multiple2 (e:=1) (p:=p) (by simpa using hdiv) hn
  have card := covered_levels (n:=n) (b:=3) hp {3} (by
    intro j hj
    have hj' : j=3 := by simpa using hj
    subst j
    exact ⟨by decide,le_rfl,c*B2 x+1,by positivity,(size2 hx hc).trans hscale,hd⟩)
  simpa using card

/-- The final `b*v` cuts of a reflected block, applied to an earlier row at offset `i`. -/
theorem reflected_window_block {n prior i p b v j : ℕ} (hp : p.Prime)
    (hprior : 2 * i < prior) (hb : b ≤ j)
    (hmod : p ^ (j * v) ∣ n + (prior - 2 * i))
    (hsize : 2 * (prior - 2 * i) ≤ p ^ ((j - b) * v)) :
    b * v ≤ n.centralBinom.factorization p := by
  let start := (j - b) * v
  have hsplit : start + b * v = j * v := by
    dsimp [start]
    rw [← Nat.add_mul, Nat.sub_add_cancel hb]
  let levels := Finset.Ico (start + 1) (j * v + 1)
  have hcount : levels.card = b * v := by
    simp only [levels, Nat.card_Ico]
    omega
  rw [← hcount]
  apply covered_levels (b := j * v) hp levels
  intro k hk
  obtain ⟨hlo, hhi⟩ := Finset.mem_Ico.mp hk
  refine ⟨by omega, by omega, prior - 2 * i, by omega, ?_, ?_⟩
  · exact hsize.trans (Nat.pow_le_pow_right hp.pos (by change start ≤ k; omega))
  · exact (pow_dvd_pow p (by omega : k ≤ j * v)).trans hmod

#print axioms reflected_window_block
#print axioms multiple_grid_cuts
#print axioms first_prefix_prime
#print axioms prime_power_paid
end OMA.Erdos396.CyclotomicCarries
