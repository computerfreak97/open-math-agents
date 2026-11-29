import Temp1052EntireRepeatedBudget
/-! An unrestricted linear terminal cost for every repeated occurrence in a
divisor of an odd ternary exponent. -/
namespace Erdos1052.ConcreteForest.TernaryBlocks
open Finset
set_option maxHeartbeats 5000000

theorem repeat_round (h:ℕ):45*h+1≤3^(2*h+2):=by
  induction h with
  | zero => decide
  | succ h ih =>
    by_cases z:h=0
    · subst h;decide
    rw [show 2*(h+1)+2=(2*h+2)+2 by omega,pow_add]
    norm_num
    omega

theorem repeat_growth (h:ℕ) (pos:0 < h): (8*h+2)*512^h+56 < 8*877^h := by
  induction h with
  | zero => omega
  | succ h ih =>
    by_cases lowCase:h≤1
    · interval_cases h <;> decide
    have lo:=ih (by omega)
    have cmp:(8*(h+1)+2)*512≤(8*h+2)*877:=by omega
    have mul:=Nat.mul_le_mul_right (512^h) cmp
    rw [pow_succ,pow_succ]
    nlinarith only [lo,mul]

theorem repeat_linear {nodes:ℕ→Forest} (hn:Expansion nodes) {n d:ℕ} (h:IsUnitaryPerfect n)
    (only:∀q:ℕ,q.Prime ∧ q≠2 ∧ q^2∣n ↔ q=3) (oe:Odd (n.factorization 3))
    (dv:d∣n.factorization 3):
    9*repeatCount d≤physical nodes 2 (block d)+1 := by
  let m:=repeatCount d
  let u:=physical nodes 2 (block d)
  change 9*m≤u+1
  by_cases zero:m=0
  · omega
  have mp:0 < m:=by omega
  have big:1 < d:=by
    have pos:=Nat.pos_of_dvd_of_pos dv oe.pos
    by_contra! lowCase
    have one:d=1:=by omega
    simp [m,one,repeatCount] at zero
  have kh:877≤(877:ℕ)^m:=by simpa using Nat.pow_le_pow_right (by decide : 0 < 877) (show 1≤ m by omega)
  have rank:=entire_rank hn (oe.of_dvd_nat dv) big kh (repeat_power_floor h only oe dv) (6*m) (2*m+2)
  by_contra! bad
  have b1:2*2^u≤3^(6*m):=by
    rw [←pow_succ',pow_mul]
    calc
      2^(u+1)≤2^(9*m):=Nat.pow_le_pow_right (by decide) (by omega)
      _=(2^9)^m:=pow_mul 2 9 m
      _≤(3^6)^m:=Nat.pow_le_pow_left (by decide) m
  have c1:5*u+1≤3^(2*m+2):=(show 5*u+1≤45*m+1 by omega).trans (repeat_round m)
  have reached:=rank b1 c1
  change 877^m-7+(2*m+2)≤(6*m+(2*m+2))*2^(u-1) at reached
  have ex:u-1+3≤9*m:=by omega
  have mult:8*2^(u-1)≤512^m:=by
    have rel:8*2^(u-1)=2^(u-1+3):=by rw [pow_add];omega
    rw [rel,show (512:ℕ)^m=2^(9*m) by rw [pow_mul];norm_num]
    exact Nat.pow_le_pow_right (by decide) ex
  have cmp:=Nat.mul_le_mul_left (8*m+2) mult
  have hv:=repeat_growth m mp
  have cut:877^m≤877^m-7+7:=by omega
  nlinarith only [reached,cmp,hv,cut]

theorem repeat_sum {nodes:ℕ→Forest} (hn:Expansion nodes) {n:ℕ} (h:IsUnitaryPerfect n)
    (only:∀q:ℕ,q.Prime ∧ q≠2 ∧ q^2∣n ↔ q=3) (oe:Odd (n.factorization 3)):
    let e:=n.factorization 3
    let s:=physical nodes 3 (2^(n.factorization 2)+1)
    9*(∑d∈e.divisors,repeatCount d)≤(3^s).size+e.divisors.card := by
  let e:=n.factorization 3
  have agg:=Finset.sum_le_sum (s:=e.divisors) (fun d dm=>repeat_linear hn h only oe (Nat.dvd_of_mem_divisors dm))
  rw [←Finset.mul_sum,Finset.sum_add_distrib] at agg
  have ex:=physical_blocks hn oe
  change (∑d∈e.divisors,physical nodes 2 (block d))=physical nodes 2 (3^e+1) at ex
  rw [ex,(physical_supply hn h only).2] at agg
  simpa only [Finset.sum_const,smul_eq_mul,mul_one] using agg

#print axioms repeat_linear
#print axioms repeat_sum
end Erdos1052.ConcreteForest.TernaryBlocks
