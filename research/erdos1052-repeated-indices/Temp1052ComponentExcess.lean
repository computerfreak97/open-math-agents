import Temp1052PrefixRankInitial
import Temp1052ForestSubtree
/-! Every sufficiently accurate proper ternary companion has a normalized
binary ratio strictly above one and at most its ordinary abundance. -/
namespace Erdos1052.ConcreteForest.PerturbedCharge
set_option maxRecDepth 16000
set_option maxHeartbeats 2600000

theorem companion_virtual_ratio {nodes:ℕ→Forest} (hn:Expansion nodes) {d e C:ℕ}
    (dp:0<d) (proper:d<e) (fac:3^e+1=(3^d+1)*C)
    (short:physical nodes 2 C+2≤d):
    let u:=physical nodes 2 C
    let E:=e-d-physical nodes 3 C
    E≤u+1 ∧ 3^E<2^u ∧ (2:ℚ)^u/3^E ≤ abundance (nodes C) :=by
  let u:=physical nodes 2 C
  let v:=physical nodes 3 C
  let D:=e-d
  let E:=D-v
  obtain ⟨big,below,eq,close,n3⟩:=companion_identity dp proper fac
  change C<3^D at below
  change 3^d*(3^D-C)=C-1 at eq
  have nz:C≠0:=by omega
  have ⟨_,lo,hi⟩:=component_sandwich hn nz
  change C≤2^u*3^v at lo
  change 3^v≤C at hi
  have vlt:v<D:=(pow_lt_pow_iff_right₀ (by decide : 1<(3:ℕ))).mp (hi.trans_lt below)
  have ed:E+v=D:=Nat.sub_add_cancel vlt.le
  have gap:3^D≤2*C:=by
    have one:1≤3^d:=Nat.pow_pos (by decide)
    have diff:=Nat.sub_add_cancel below.le
    have mult:=Nat.mul_le_mul_right (3^D-C) one
    omega
  have pw:3^E≤2^(u+1):=by
    apply Nat.le_of_mul_le_mul_right (c:=3^v) _ (by positivity)
    rw [←pow_add,ed,pow_succ]
    exact gap.trans ((Nat.mul_le_mul_left 2 lo).trans_eq (by ring))
  have ec:E≤u+1:=(pow_le_pow_iff_right₀ (by decide : 1<(3:ℕ))).mp (pw.trans (Nat.pow_le_pow_left (by decide) _))
  have live:E≤d-1:=by change u+2≤d at short;omega
  have ap:=virtual_prefix hn nz below.le vlt close (p:=0) (by simpa [E,D,v,shifts] using live)
  have ab:1<abundance (nodes C)*((C:ℚ)/3^D):=by simpa [D] using ap
  have id:=physical_product hn C nz
  change (C:ℚ)*abundance (nodes C)=(2:ℚ)^u*3^v at id
  have powers:(3:ℚ)^E*3^v=3^D:=by rw [←pow_add,ed]
  have matchRatio:abundance (nodes C)*((C:ℚ)/3^D)=(2:ℚ)^u/3^E:=by
    apply (eq_div_iff (by positivity : (3:ℚ)^E≠0)).mpr
    field_simp
    linear_combination (3:ℚ)^E*id + (2:ℚ)^u*powers
  rw [matchRatio] at ab
  have left:(3:ℚ)^E<(2:ℚ)^u:=by simpa using (lt_div_iff₀ (by positivity : 0<(3:ℚ)^E)).mp ab
  refine ⟨ec,by exact_mod_cast left,?_⟩
  rw [←matchRatio]
  apply mul_le_of_le_one_right (zero_le_one.trans (abundance_ge_one (fun q qm=>(node_range hn C nz q qm).1.pos)))
  apply (div_le_one (by positivity : 0<(3:ℚ)^D)).mpr
  exact_mod_cast below.le

#print axioms companion_virtual_ratio
end Erdos1052.ConcreteForest.PerturbedCharge
