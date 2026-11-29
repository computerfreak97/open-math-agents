import Temp1052MoebiusBlock
/-! The entire repeated part of an index controls the normalized cyclotomic
error, including indices with several repeated primes. ZenithRains #323681
identified d/rad(d) as the first normalized binary Möbius index and summed
binary charges. Futurum-dev #297204 previously truncated the normalized
binary product. Here the near-power is ternary and the rank counts terminal twos. -/
namespace Erdos1052.ConcreteForest.TernaryBlocks
open Finset ArithmeticFunction
open scoped ArithmeticFunction.Moebius
set_option maxHeartbeats 4000000

def repeatSize (d:ℕ):ℕ:=∏p∈d.primeFactors,p^(d.factorization p-1)

theorem repeat_le_index {d i:ℕ} (dz:d≠0) (dv:i∣d) (sq:Squarefree (d/i)) : repeatSize d ≤ i := by
  have ip:0 < i:=Nat.pos_of_dvd_of_pos dv (Nat.pos_of_ne_zero dz)
  have prod:i*(d/i)=d:=Nat.mul_div_cancel' dv
  have zp:d/i≠0:=by intro z;rw [z,mul_zero] at prod;exact dz prod.symm
  have extend:(∏p∈i.primeFactors,p^(i.factorization p))=(∏p∈d.primeFactors,p^(i.factorization p)):=by
    apply Finset.prod_subset (Nat.primeFactors_mono dv dz)
    intro q qm off
    rw [Nat.factorization_eq_zero_of_not_dvd (fun z=>off (Nat.mem_primeFactors.mpr ⟨Nat.prime_of_mem_primeFactors qm,z,ip.ne'⟩)),pow_zero]
  change (∏p∈d.primeFactors,p^(d.factorization p-1))≤ i
  rw [Nat.prod_primeFactors_pow_factorization ip.ne',extend]
  apply Finset.prod_le_prod' 
  intro p pm
  have val:=congrArg (fun x:ℕ=>x.factorization p) prod
  simp only [Nat.factorization_mul ip.ne' zp,Finsupp.add_apply] at val
  have one:=sq.natFactorization_le_one p
  exact Nat.pow_le_pow_right (Nat.prime_of_mem_primeFactors pm).pos (by omega)

theorem repeat_le_totient {d:ℕ} (dz:d≠0) : repeatSize d≤d.totient := by
  rw [Nat.totient_eq_prod_factorization dz]
  change (∏p∈d.primeFactors,p^(d.factorization p-1))≤∏p∈d.primeFactors,p^(d.factorization p-1)*(p-1)
  apply Finset.prod_le_prod'
  intro p pm
  have v:1≤p-1:=by have := (Nat.prime_of_mem_primeFactors pm).two_le;omega
  simpa using Nat.mul_le_mul_left (p^(d.factorization p-1)) v

theorem entire_approx {d k:ℕ} (od:Odd d) (kp:877≤k) (le:k≤repeatSize d) :
    k-7≤d.totient ∧ 3^d.totient≤2*block d ∧ block d≤2*3^d.totient ∧
      2*3^(k-7)*3^d.totient≤2*3^(k-7)*block d+3^d.totient ∧
      2*3^(k-7)*block d≤2*3^(k-7)*3^d.totient+3^d.totient := by
  classical
  let S:=d.divisors.filter (fun i=>μ (d/i)≠0)
  have low (i:ℕ) (im:i∈S) : k≤ i := by
    obtain ⟨dm,non⟩:=Finset.mem_filter.mp im
    exact le.trans (repeat_le_index od.pos.ne' (Nat.dvd_of_mem_divisors dm) (moebius_ne_zero_iff_squarefree.mp non))
  have form:normalized d=∏i∈S,(pert i)^(μ (d/i)) := by
    rw [normalized_inversion od]
    symm
    apply Finset.prod_subset (Finset.filter_subset ..)
    intro i im off
    have zero:μ (d/i)=0:=by by_contra nz;exact off (Finset.mem_filter.mpr ⟨im,nz⟩)
    simp [zero]
  have tail:=moebius_tail S (fun i=>μ (d/i)) (fun i _=>moebius_eq_or _) k (by omega) low
  change (∏i∈S,(pert i)^(μ (d/i)))≤_ ∧ 1≤(∏i∈S,(pert i)^(μ (d/i)))*_ at tail
  rw [←form,normalized,if_pos od] at tail
  let X:ℚ:=(3:ℚ)^d.totient
  let C:ℚ:=block d
  let E:ℚ:=C/X
  let M:ℚ:=(3:ℚ)^(k-7)
  let t:ℚ:=2/(3:ℚ)^k
  change E≤1+t ∧ 1≤E*(1+t) at tail
  have xp:0 < X:=by dsimp [X];positivity
  have mp:0 < M:=by dsimp [M];positivity
  have tp:0≤t:=by dsimp [t];positivity
  have ex:E*X=C:=div_mul_cancel₀ _ xp.ne'
  have rel:(3:ℚ)^k=M*3^7:=by dsimp [M];rw [←pow_add,show k-7+7=k by omega]
  have sm:2*M*t≤1:=by dsimp only [t];rw [rel];field_simp;linarith
  have smallt:t≤(1:ℚ)/2:=by
    dsimp [t]
    have bound:=pow_le_pow_right₀ (by norm_num : (1:ℚ)≤3) (by omega : 2≤k)
    exact (div_le_div_of_nonneg_left (by norm_num) (by positivity) bound).trans (by norm_num)
  have near:1≤E+t:=by
    by_cases b:E≤1
    · have hb:=mul_le_mul_of_nonneg_right b tp
      nlinarith only [hb,tail.2]
    · linarith
  have half:E≥(1:ℚ)/2:=by
    have t1:1≤E+(1:ℚ)/2:=near.trans (add_le_add le_rfl smallt)
    linarith only [t1]
  have hi:E≤2:=tail.1.trans ((add_le_add (le_refl (1:ℚ)) smallt).trans (by norm_num))
  have a1:=mul_le_mul_of_nonneg_right half xp.le
  have a2:=mul_le_mul_of_nonneg_right hi xp.le
  have out1:X≤2*C:=by linarith only [ex,a1]
  have out2:C≤2*X:=by linarith only [ex,a2]
  have mid1:=mul_le_mul_of_nonneg_right near (mul_nonneg mp.le xp.le)
  have mid2:=mul_le_mul_of_nonneg_right tail.1 (mul_nonneg mp.le xp.le)
  have endp:=mul_le_mul_of_nonneg_right sm xp.le
  have cross:=congrArg (fun z:ℚ=>M*z) ex
  try dsimp only at cross
  have aa:2*M*X≤2*M*C+X:=by nlinarith only [mid1,cross,endp]
  have bb:2*M*C≤2*M*X+X:=by nlinarith only [mid2,cross,endp]
  have phi:=le.trans (repeat_le_totient od.pos.ne')
  dsimp only [X,C,M] at aa bb out1 out2
  exact ⟨by omega,by exact_mod_cast out1,by exact_mod_cast out2,by exact_mod_cast aa,by exact_mod_cast bb⟩

#print axioms repeat_le_index
#print axioms repeat_le_totient
#print axioms entire_approx
end Erdos1052.ConcreteForest.TernaryBlocks
