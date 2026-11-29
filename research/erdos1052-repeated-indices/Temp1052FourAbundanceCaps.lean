import Temp1052ExcessBudget
import Temp1052GeneralThirteen
import Temp1052CheckedUpper774
/-! Losses in ordinary abundance bound the number of prime factors of the
odd ternary exponent for arbitrary binary exponents and the four survivors. -/
namespace Erdos1052.RepeatedRoots
open ConcreteForest ConcreteForest.TernaryBlocks
set_option maxHeartbeats 4000000
set_option maxRecDepth 20000
set_option exponentiation.threshold 5000

theorem abundance_counts {nodes:ℕ→Forest} (hn:Expansion nodes) {n:ℕ} (hp:IsUnitaryPerfect n)
    (only:∀q:ℕ,q.Prime ∧ q≠2 ∧ q^2∣n ↔ q=3) (oe:Odd (n.factorization 3)):
    let t:=(3^physical nodes 3 (2^(n.factorization 2)+1)).size
    let r:=(n.factorization 3).primeFactorsList.length
    (t≤1274 → r≤14) ∧ (t≤1424 → r≤15) :=by
  let t:=(3^physical nodes 3 (2^(n.factorization 2)+1)).size
  let r:=(n.factorization 3).primeFactorsList.length
  change (t≤1274 → r≤14) ∧ (t≤1424 → r≤15)
  have pure (tc:t≤1424) (rr:13≤r):∃p:ℕ,p.Prime ∧ 2229≤p ∧ p^r=n.factorization 3:=
    generic_thirteen hn hp only oe tc rr
  constructor
  · intro tc
    by_contra! bad
    obtain ⟨p,pr,_,eq⟩:=pure (by omega) (by omega)
    have d:p^15∣n.factorization 3:=eq ▸ pow_dvd_pow p bad
    have lower:1275≤t:=(supply_from_high_power hn hp only oe pr).1 d
    omega
  · intro tc
    by_contra! bad
    obtain ⟨p,pr,_,eq⟩:=pure tc (by omega)
    have d:p^16∣n.factorization 3:=eq ▸ pow_dvd_pow p bad
    have lower:1452≤t:=(supply_from_high_power hn hp only oe pr).2 d
    omega

theorem four_abundance_caps {n:ℕ} (hp:IsUnitaryPerfect n)
    (only:∀q:ℕ,q.Prime ∧ q≠2 ∧ q^2∣n ↔ q=3) (oe:Odd (n.factorization 3)):
    let r:=(n.factorization 3).primeFactorsList.length
    (n.factorization 2=1259 → r≤14) ∧ (n.factorization 2=1268 → r≤14) ∧
    (n.factorization 2=1412 → r≤15) ∧ (n.factorization 2=1433 → r≤15) :=by
  obtain ⟨nodes,hn⟩:=expansion_exists
  let a:=n.factorization 2
  let s:=physical nodes 3 (2^a+1)
  let t:=(3^s).size
  let r:=(n.factorization 3).primeFactorsList.length
  have caps:(t≤1274 → r≤14) ∧ (t≤1424 → r≤15):=abundance_counts hn hp only oe
  have top {u v:ℕ} (sc:s≤u) (num:(3^u).size≤v):t≤v:=(Nat.size_le_size (Nat.pow_le_pow_right (by decide) sc)).trans num
  refine ⟨?_,?_,?_,?_⟩
  · intro row
    apply caps.1
    apply top (u:=788) _ (by decide +kernel)
    dsimp only [s,a];rw [row];exact UnrestrictedRoot.upper1259Supply hn hp only row
  · intro row
    apply caps.1
    apply top (u:=774) _ (by decide +kernel)
    dsimp only [s,a];rw [row];exact Reverse.supply_1268_le_774 hn hp only row
  · intro row
    apply caps.2
    apply top (u:=884) _ (by decide +kernel)
    dsimp only [s,a];rw [row];exact UnrestrictedRoot.upper1412Supply hn hp only row
  · intro row
    apply caps.2
    apply top (u:=898) _ (by decide +kernel)
    dsimp only [s,a];rw [row];exact UnrestrictedRoot.upper1433Supply hn hp only row

#print axioms abundance_counts
#print axioms four_abundance_caps
end Erdos1052.RepeatedRoots
