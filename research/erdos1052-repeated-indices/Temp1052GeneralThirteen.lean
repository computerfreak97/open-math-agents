import Temp1052ThirteenPure
import Temp1052ArithmeticRepeated
/-! A physical supply cap suffices to force a single repeated prime in the
ternary exponent, with arbitrary binary exponent. -/
namespace Erdos1052.RepeatedRoots
open ConcreteForest ConcreteForest.TernaryBlocks Finset
set_option maxRecDepth 16000
set_option maxHeartbeats 6000000
set_option exponentiation.threshold 6500

theorem generic_thirteen {nodes:ℕ→Forest} (hn:Expansion nodes) {n:ℕ} (hp:IsUnitaryPerfect n)
    (only:∀q:ℕ,q.Prime ∧ q≠2 ∧ q^2∣n ↔ q=3) (oe:Odd (n.factorization 3))
    (tc:(3^physical nodes 3 (2^(n.factorization 2)+1)).size≤1424)
    (many:13≤(n.factorization 3).primeFactorsList.length):
    ∃p:ℕ,p.Prime ∧ 2229≤p ∧ p^(n.factorization 3).primeFactorsList.length=n.factorization 3 :=by
  let e:=n.factorization 3
  let a:=n.factorization 2
  let s:=physical nodes 3 (2^a+1)
  let t:=(3^s).size
  let r:=e.primeFactorsList.length
  let w:=e.primeFactors.card
  let tau:=e.divisors.card
  change t≤1424 at tc
  change 13≤r at many
  have rc:r≤17:=by
    by_contra! bad
    have v:=PerturbedCharge.StrongIndices.global_supply_by_factors hn hp only oe (18:Fin 19) (by exact bad)
    change 903 ≤ s at v
    have b:(3^903).size≤t:=Nat.size_le_size (Nat.pow_le_pow_right (by decide) v)
    have num:1424<(3^903).size:=by decide +kernel
    omega
  have wr:w≤r:=by simpa only [w,r,Nat.toFinset_factors] using e.primeFactorsList.toFinset_card_le
  have shape:=universal_divisor_shape hn hp only oe
  change 15*((r-w+2)*2^w)+28*(w-1)+40*(r-w)≤4*(t+10) at shape
  have wcap:w≤7:=by
    by_contra! bad
    have pw:256≤2^w:=by exact Nat.pow_le_pow_right (by decide : 0<2) (show 8≤w by omega)
    have extra:=Nat.mul_le_mul_right (2^w) (show 2≤r-w+2 by omega)
    nlinarith only [pw,extra,shape,tc,Nat.zero_le (28*(w-1)),Nat.zero_le (40*(r-w))]
  have ep:1<e:=ArithmeticFunction.cardFactors_pos_iff_one_lt.mp (by change 0<r;omega)
  have pos:0<w:=Finset.card_pos.mpr (Nat.nonempty_primeFactors.mpr ep)
  have pure:IsPrimePow e:=by
    by_contra impure
    have wp:2≤w:=by
      have bad:w≠1:=fun x=>impure (isPrimePow_iff_card_primeFactors_eq_one.mpr x)
      omega
    obtain ⟨p,pm,h,he,hl,hr,pig,card,cost⟩:=maximal_prime_data hn hp only oe wp (by change w<r;omega) rc
    change h+w-1≤r at hr
    change r≤w*h at pig
    change ((r-h-(w-1)+2)*2^(w-1))*(h+1)≤2*tau at card
    change ((r-h-(w-1)+2)*2^(w-1))*(∑i∈Finset.range (h+1),active_layer h i)≤2*(t+9) at cost
    have tab:∀R:Fin 18,∀W:Fin 8,∀H:Fin 18,13≤R.val → 2≤W.val → 2≤H.val →
        H.val+W.val-1≤R.val → R.val≤W.val*H.val →
        ((R.val-H.val-(W.val-1)+2)*2^(W.val-1))*(∑i∈Finset.range (H.val+1),active_layer H.val i)≤2*(1424+9) →
        R.val=13 ∧ W.val=2 ∧ (H.val=7 ∨ H.val=12):=by decide +kernel
    obtain ⟨rr,ww,hh⟩:=tab ⟨r,by omega⟩ ⟨w,by omega⟩ ⟨h,by omega⟩ many wp hl hr pig (cost.trans (by omega))
    change r=13 at rr
    change w=2 at ww
    change h=7 ∨ h=12 at hh
    have bound:=weighted_shape hn hp only oe
    change 9*r*tau≤2*t+(18*w+2)*tau at bound
    rcases hh with hs|hs
    · rw [rr,ww,hs] at card
      rw [rr,ww] at bound
      norm_num at card bound
      omega
    have pr:=Nat.prime_of_mem_primeFactors pm
    have vp:e.factorization p=12:=he.symm.trans hs
    have dp:p^12∣e:=by rw [←vp];exact Nat.ordProj_dvd e p
    have high:=above_mixed_window hp only oe pr dp
    have budget:=pair_budget hn hp only oe pr true (by exact high) vp
    change (ordCompl[p] e).divisors.card*(∑i∈Finset.range (e.factorization p+1),mixCost true i)+17≤t+9 at budget
    rw [show e.factorization p+1=13 by omega] at budget
    let M:=ordCompl[p] e
    have mn:M≠0:=(Nat.ordCompl_pos p oe.pos.ne').ne'
    have whole:p^12*M=e:=by have eq:=Nat.ordProj_mul_ordCompl_eq_self e p;change p^(e.factorization p)*M=e at eq;rwa [vp] at eq
    have nz:M≠1:=by
      intro one
      have num:=ArithmeticFunction.cardFactors_mul (pow_ne_zero 12 pr.ne_zero) mn
      rw [whole,one,ArithmeticFunction.cardFactors_apply_prime_pow pr,ArithmeticFunction.cardFactors_one,add_zero] at num
      change r=12 at num
      omega
    have den:2≤M.divisors.card:=by
      have incl:({1,M}:Finset ℕ)⊆M.divisors:=by
        intro x xm
        simp only [Finset.mem_insert,Finset.mem_singleton] at xm
        rcases xm with rfl|rfl
        · exact Nat.mem_divisors.mpr ⟨one_dvd _,mn⟩
        · exact Nat.mem_divisors.mpr ⟨dvd_rfl,mn⟩
      simpa [Finset.card_pair nz.symm] using Finset.card_le_card incl
    have comp:=Nat.mul_le_mul_right (∑i∈Finset.range 13,mixCost true i) den
    have num:1424+9<2*(∑i∈Finset.range 13,mixCost true i)+17:=by decide +kernel
    change M.divisors.card*(∑i∈Finset.range 13,mixCost true i)+17≤t+9 at budget
    omega
  obtain ⟨p,k,pr,_,eq⟩:=(isPrimePow_nat_iff e).mp pure
  have rk:r=k:=by change ArithmeticFunction.cardFactors e=k;rw [←eq,ArithmeticFunction.cardFactors_apply_prime_pow pr]
  rw [←rk] at eq
  have dv:p^12∣e:=by rw [←eq];exact pow_dvd_pow p (by omega)
  exact ⟨p,pr,above_mixed_window hp only oe pr dv,eq⟩

#print axioms generic_thirteen
end Erdos1052.RepeatedRoots
