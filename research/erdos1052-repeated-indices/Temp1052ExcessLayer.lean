import Temp1052ComponentExcess
import Temp1052PowerCaps
/-! A lower bound on the sum of the terminal two-cost and 26 times the
ordinary abundance excess at each high prime-power layer. -/
namespace Erdos1052.ConcreteForest.TernaryBlocks
open Finset
set_option maxRecDepth 30000
set_option maxHeartbeats 14000000
set_option exponentiation.threshold 8000
def oldLayer (i:ℕ):ℕ:=([0, 0, 18, 21, 33, 44, 56, 67, 79, 91, 103, 114, 126, 138, 150, 162, 173]:List ℕ)[i]?.getD 0
def excessLayer (i:ℕ):ℕ:=([0, 0, 28, 28, 37, 46, 65, 74, 84, 93, 111, 121, 130, 140, 158, 168, 177]:List ℕ)[i]?.getD 0

theorem base_3881_cost {nodes:ℕ→Forest} (hn:Expansion nodes) {n p i:ℕ} (h:IsUnitaryPerfect n)
    (only:∀q:ℕ,q.Prime ∧ q≠2 ∧ q^2∣n ↔ q=3) (oe:Odd (n.factorization 3)) (pp:p.Prime)
    (big:3881 ≤ p) (low:2 ≤ i) (high:i ≤ 16) (dv:p^i∣n.factorization 3):oldLayer i ≤ physical nodes 2 (block (p^i)):=by
  have op:=oe.of_dvd_nat ((dvd_pow_self p (by omega : i≠0)).trans dv)
  have tab:∀I:Fin 17,2 ≤ I.val →
      let i:=I.val
      let u:=oldLayer i-1
      let b:=Nat.clog 3 (2*2^u)
      let c:=Nat.clog 3 (5*u+1)
      oldLayer i ≤ 18 ∨ (2*2^u ≤ 3^b ∧ 5*u+1 ≤ 3^c ∧ (b+c)*2^(u-1)<3881^(i-1)-7+c):=by decide +kernel
  let u0:=oldLayer i-1
  let b:=Nat.clog 3 (2*2^u0)
  let c:=Nat.clog 3 (5*u0+1)
  have shape:=tab ⟨i,by omega⟩ low
  change oldLayer i ≤ 18 ∨ (2*2^u0 ≤ 3^b ∧ 5*u0+1 ≤ 3^c ∧ (b+c)*2^(u0-1)<3881^(i-1)-7+c) at shape
  rcases shape with weak|⟨bu,cu,gap⟩
  · exact weak.trans (proper_power_cost hn h only oe pp (i-2) (by rw [show i-2+2=i by omega]) dv)
  · have floor1:877 ≤ 3881^(i-1):=(by decide : 877 ≤ 3881).trans (by simpa using Nat.pow_le_pow_right (by decide : 0<3881) (show 1 ≤ i-1 by omega))
    have power:p^(i-1+1)∣p^i:=by rw [show i-1+1=i by omega]
    have rank:=repeated_rank hn (op.pow (n:=i)) pp power floor1 (Nat.pow_le_pow_left big _) b c
    by_contra! bad
    let u:=physical nodes 2 (block (p^i))
    have u0cap:u ≤ u0:=by change physical nodes 2 (block (p^i)) ≤ oldLayer i-1;omega
    have pc:=Nat.pow_le_pow_right (by decide : 0<2) u0cap
    have reach:=rank ((Nat.mul_le_mul_left 2 pc).trans bu) (by change 5*u+1 ≤ _;omega)
    change 3881^(i-1)-7+c ≤ (b+c)*2^(u-1) at reach
    have bound:=Nat.mul_le_mul_left (b+c) (Nat.pow_le_pow_right (by decide : 0<2) (show u-1 ≤ u0-1 by omega))
    omega

theorem layer_excess_cost {nodes:ℕ→Forest} (hn:Expansion nodes) {n p i:ℕ} (h:IsUnitaryPerfect n)
    (only:∀q:ℕ,q.Prime ∧ q≠2 ∧ q^2∣n ↔ q=3) (oe:Odd (n.factorization 3)) (pp:p.Prime)
    (big:3881 ≤ p) (low:2 ≤ i) (high:i ≤ 16) (dv:p^i∣n.factorization 3):
    (excessLayer i:ℚ) ≤ physical nodes 2 (block (p^i))+26*(abundance (nodes (block (p^i)))-1):=by
  let u:=physical nodes 2 (block (p^i))
  let A:=abundance (nodes (block (p^i)))
  have op:=oe.of_dvd_nat ((dvd_pow_self p (by omega : i≠0)).trans dv)
  have po:=block_pos (op.pow (n:=i)) dvd_rfl
  have ga:1 ≤ A:=abundance_ge_one (fun q qm=>(node_range hn _ po.ne' q qm).1.pos)
  have old:=base_3881_cost hn h only oe pp big low high dv
  change oldLayer i ≤ u at old
  change (excessLayer i:ℚ) ≤ u+26*(A-1)
  by_cases bigU:excessLayer i ≤ u
  · have uq:(excessLayer i:ℚ) ≤ u:=by exact_mod_cast bigU
    linarith
  have cap:∀I:Fin 17,excessLayer I.val ≤ 177:=by decide +kernel
  have bound:=cap ⟨i,by omega⟩
  change excessLayer i ≤ 177 at bound
  have pmin:3881 ≤ p^(i-1):=big.trans (by simpa using Nat.pow_le_pow_right pp.pos (show 1 ≤ i-1 by omega))
  have proper:p^(i-1)<p^i:=pow_lt_pow_right₀ pp.one_lt (by omega)
  have fac:=power_step pp op (i-1)
  rw [show i-1+1=i by omega] at fac
  obtain ⟨Eub,left,right⟩:=PerturbedCharge.companion_virtual_ratio hn (pow_pos pp.pos _) proper fac
     (by change u+2 ≤ p^(i-1);omega)
  let E:=p^i-p^(i-1)-physical nodes 3 (block (p^i))
  change 3^E<2^u at left
  change (2:ℚ)^u/3^E ≤ A at right
  let L:=Nat.log 3 (2^u)
  have le:E ≤ L:=Nat.le_log_of_pow_le (by decide) left.le
  have lr:(2:ℚ)^u/3^L ≤ A:=(div_le_div_of_nonneg_left (by positivity) (by positivity)
    (pow_le_pow_right₀ (by norm_num : (1:ℚ) ≤ 3) le)).trans right
  have tab:∀I:Fin 17,∀U:Fin 178,2 ≤ I.val → oldLayer I.val ≤ U.val → U.val<excessLayer I.val →
    let Q:=3^Nat.log 3 (2^U.val)
    (excessLayer I.val+26)*Q ≤ U.val*Q+26*2^U.val:=by decide +kernel
  have num:=tab ⟨i,by omega⟩ ⟨u,by omega⟩ low old (by exact Nat.lt_of_not_ge bigU)
  change (excessLayer i+26)*3^L ≤ u*3^L+26*2^u at num
  have nq:((excessLayer i:ℚ)+26)*3^L ≤ u*3^L+26*(2:ℚ)^u:=by exact_mod_cast num
  have de:0<(3:ℚ)^L:=by positivity
  have ar:(excessLayer i:ℚ)+26 ≤ u+26*((2:ℚ)^u/3^L):=by
    apply (mul_le_mul_iff_of_pos_right de).mp
    calc ((excessLayer i:ℚ)+26)*3^L ≤ u*3^L+26*(2:ℚ)^u := nq
         _ = (u+26*((2:ℚ)^u/3^L))*3^L := by field_simp <;> ring
  linarith

#print axioms base_3881_cost
#print axioms layer_excess_cost
end Erdos1052.ConcreteForest.TernaryBlocks
