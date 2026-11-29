import Temp1052PrimePowerBlocks
import Temp1052ResidueEightCost
/-! At every positive height the ternary prime-power block is odd. Its
residue modulo eight is 1 exactly when the base prime is 1 modulo eight. -/
namespace Erdos1052.ConcreteForest.TernaryBlocks
set_option maxHeartbeats 2000000
private theorem pow_period (a:ℕ):3^a ≡ 3^(a%8) [MOD 32]:=by
  calc (3:ℕ)^a = 3^(a%8)*(3^8)^(a/8):=by rw [←pow_mul,←pow_add,Nat.mod_add_div]
       _ ≡ 3^(a%8)*1^(a/8) [MOD 32]:=(Nat.ModEq.refl _).mul ((show 3^8 ≡ 1 [MOD 32] by decide).pow _)
       _ = _ :=by simp

theorem block_power_residue {p:ℕ} (pp:p.Prime) (op:Odd p) (k:ℕ) :
    Odd (block (p^(k+1))) ∧ (block (p^(k+1))%8=1 ↔ p%8=1) :=by
  let a:=p^k
  let C:=block (p^(k+1))
  have term:=power_step pp op k
  conv_lhs at term => rw [pow_succ p k]
  change 3^(a*p)+1=(3^a+1)*C at term
  have aodd:=op.pow (n:=k)
  have am:a%2=1:=Nat.odd_iff.mp aodd
  have pb:p%2=1:=Nat.odd_iff.mp op
  have z:(3^(a*p)+1)%32=((3^a+1)*C)%32:=congrArg (·%32) term
  have left:3^(a*p)+1 ≡ 3^((a%8*(p%8))%8)+1 [MOD 32]:=by
    simpa only [←Nat.mul_mod] using (pow_period (a*p)).add_right 1
  have right:(3^a+1)*C ≡ (3^(a%8)+1)*(C%32) [MOD 32]:=((pow_period a).add_right 1).mul (Nat.mod_modEq ..).symm
  have cong:(3^((a%8*(p%8))%8)+1)%32=((3^(a%8)+1)*(C%32))%32:=left.symm.trans (z.trans right)
  have table:∀A P:Fin 8,∀V:Fin 32,A.val%2=1 → P.val%2=1 →
      (3^((A.val*P.val)%8)+1)%32=((3^A.val+1)*V.val)%32 →
      V.val%2=1 ∧ (V.val%8=1 ↔ P.val=1):=by decide +kernel
  have result:=table ⟨a%8,Nat.mod_lt _ (by decide)⟩ ⟨p%8,Nat.mod_lt _ (by decide)⟩
    ⟨C%32,Nat.mod_lt _ (by decide)⟩ (by change (a%8)%2=1;omega) (by change (p%8)%2=1;omega) cong
  change (C%32)%2=1 ∧ ((C%32)%8=1 ↔ p%8=1) at result
  change Odd C ∧ (C%8=1 ↔ p%8=1)
  rw [Nat.odd_iff]
  omega

theorem power_block_extra_two {nodes:ℕ→Forest} (hn:Expansion nodes) {p:ℕ} (pp:p.Prime)
    (op:Odd p) (off:p%8≠1) (k:ℕ):
    (nodes (block (p^(k+1)))).card+1≤physical nodes 2 (block (p^(k+1))) :=by
  have rr:=block_power_residue pp op k
  have dv:block (p^(k+1))∣3^(p^(k+1))+1:=by
    rw [power_step pp op k]
    exact dvd_mul_left _ _
  exact residue_eight_cost hn (op.pow (n:=k+1)) rr.1 dv (fun eq=>off (rr.2.mp eq))

#print axioms block_power_residue
#print axioms power_block_extra_two
end Erdos1052.ConcreteForest.TernaryBlocks
