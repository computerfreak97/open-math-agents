import Temp1052MaxMultiplicityShape
/-! At each of the four remaining exact binary exponents through 1500,
fourteen or more prime factors of odd e must all be equal. -/
namespace Erdos1052.ConcreteForest.TernaryBlocks
open Finset
set_option maxHeartbeats 6000000
set_option exponentiation.threshold 5000

theorem four_prime_powers {nodes:ℕ→Forest} (hn:Expansion nodes) {n:ℕ} (hp:IsUnitaryPerfect n)
    (only:∀q:ℕ,q.Prime ∧ q≠2 ∧ q^2∣n ↔ q=3) (oe:Odd (n.factorization 3))
    (four:n.factorization 2=1259 ∨ n.factorization 2=1268 ∨ n.factorization 2=1412 ∨ n.factorization 2=1433)
    (many:14≤(n.factorization 3).primeFactorsList.length) :
    ∃p:ℕ,p.Prime ∧ 877≤p ∧ p^(n.factorization 3).primeFactorsList.length=n.factorization 3 := by
  let e:=n.factorization 3
  let a:=n.factorization 2
  let r:=e.primeFactorsList.length
  let w:=e.primeFactors.card
  let s:=physical nodes 3 (2^a+1)
  have wcap:w≤7:=seven_distinct hn hp only oe four
  have limits:=PerturbedCharge.StrongIndices.four_binary_counts hn hp only oe
  change (a=1259 → r≤16) ∧ (a=1268 → r≤16) ∧ (a=1412 → r≤17) ∧ (a=1433 → r≤17) at limits
  change 14≤r at many
  have rc:r≤17:=by rcases four with e|e|e|e <;> first | exact (limits.1 e).trans (by decide) | exact (limits.2.1 e).trans (by decide) | exact limits.2.2.1 e | exact limits.2.2.2 e
  have sc:s≤898:=by
    rcases four with eq|eq|eq|eq
    · change a=1259 at eq;dsimp only [s];rw [eq];exact (UnrestrictedRoot.upper1259Supply hn hp only eq).trans (by decide)
    · change a=1268 at eq;dsimp only [s];rw [eq];exact (Reverse.supply_1268_le_776 hn hp only eq).trans (by decide)
    · change a=1412 at eq;dsimp only [s];rw [eq];exact (UnrestrictedRoot.upper1412Supply hn hp only eq).trans (by decide)
    · change a=1433 at eq;dsimp only [s];rw [eq];exact UnrestrictedRoot.upper1433Supply hn hp only eq
  have tc:(3^s).size≤1424:=(Nat.size_le_size (Nat.pow_le_pow_right (by decide) sc)).trans (by decide +kernel)
  have tab : ∀R:Fin 18,∀W:Fin 8,∀H:Fin 18, 14≤R.val → 2≤W.val → 2≤H.val →
      H.val+W.val-1≤R.val → R.val≤W.val*H.val →
      2*(1424+9)<((R.val-H.val-(W.val-1)+2)*2^(W.val-1))*
        (∑i∈Finset.range (H.val+1),layer_cost i) := by decide +kernel
  have pow:IsPrimePow e:=by
    apply isPrimePow_iff_card_primeFactors_eq_one.mpr
    have ep:1<e:=ArithmeticFunction.cardFactors_pos_iff_one_lt.mp (by change 0<r;omega)
    have positive:0<w:=Finset.card_pos.mpr (Nat.nonempty_primeFactors.mpr ep)
    by_contra! bad
    have wp:2≤w:=by omega
    obtain ⟨h,hp,hr,pigeon,charge⟩:=maximal_multiplicity hn hp only oe wp (by change w<r;omega) rc
    change h+w-1≤r at hr
    change ((r-h-(w-1)+2)*2^(w-1))*(∑i∈Finset.range (h+1),layer_cost i)≤2*((3^s).size+9) at charge
    have strict:=tab ⟨r,by omega⟩ ⟨w,by omega⟩ ⟨h,by omega⟩ many wp hp hr pigeon
    change 2*(1424+9)<((r-h-(w-1)+2)*2^(w-1))*(∑i∈Finset.range (h+1),layer_cost i) at strict
    omega
  obtain ⟨p,k,pr,kp,eq⟩:=(isPrimePow_nat_iff e).mp pow
  have rk:r=k:=by
    change ArithmeticFunction.cardFactors e=k
    rw [←eq,ArithmeticFunction.cardFactors_apply_prime_pow pr]
  have pd:p∣e:=eq ▸ dvd_pow_self p kp.ne'
  have big:877≤p:=by
    by_contra! lo
    have sm:=(BinaryRoot.global_prime_floor hp only oe pr pd).resolve_right (by omega)
    apply BinaryRoot.no_small_pair hp only oe sm sm
    change p*p∣e
    rw [←eq,←pow_two]
    exact pow_dvd_pow p (by omega)
  refine ⟨p,pr,big,?_⟩
  change p^r=e
  rw [rk];exact eq

#print axioms four_prime_powers
end Erdos1052.ConcreteForest.TernaryBlocks
