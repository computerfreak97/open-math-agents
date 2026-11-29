import Temp1052PowerCaps
/-! All fourteen explicit caps for a prime base when an odd ternary exponent
has at least fourteen prime factors. -/
namespace Erdos1052.ConcreteForest.TernaryBlocks
set_option maxHeartbeats 3000000
set_option exponentiation.threshold 5000

def row_binary (j:Fin 14):ℕ:=([1259,1259,1259,1268,1268,1268,1412,1412,1412,1412,1433,1433,1433,1433]:List ℕ)[j.val]?.getD 0

theorem four_power_caps {nodes:ℕ→Forest} (hn:Expansion nodes) {n:ℕ} (hp:IsUnitaryPerfect n)
    (only:∀q:ℕ,q.Prime ∧ q≠2 ∧ q^2∣n ↔ q=3) (oe:Odd (n.factorization 3))
    (j:Fin 14) (binary:n.factorization 2=row_binary j) (mult:(n.factorization 3).primeFactorsList.length=(capRow j).mult):
    ∃p:ℕ,p.Prime ∧ 877≤p ∧ p<(capRow j).floor ∧ p^(capRow j).mult=n.factorization 3 := by
  let a:=n.factorization 2
  let s:=physical nodes 3 (2^a+1)
  have table:∀j:Fin 14,14≤(capRow j).mult ∧
      ((row_binary j=1259 ∧ (capRow j).top=1249) ∨ (row_binary j=1268 ∧ (capRow j).top=1230) ∨
       (row_binary j=1412 ∧ (capRow j).top=1402) ∨ (row_binary j=1433 ∧ (capRow j).top=1424)):=by decide +kernel
  obtain ⟨low,examples⟩:=table j
  have four:n.factorization 2=1259 ∨ n.factorization 2=1268 ∨ n.factorization 2=1412 ∨ n.factorization 2=1433:=by
    rw [binary];tauto
  obtain ⟨p,pp,big,eq⟩:=four_prime_powers hn hp only oe four (mult ▸ low)
  rw [mult] at eq
  have cap (u v:ℕ) (sc:s≤u) (ar:(3^u).size≤v):(3^s).size≤v:=(Nat.size_le_size (Nat.pow_le_pow_right (by decide) sc)).trans ar
  have top:(3^s).size≤(capRow j).top:=by
    rcases examples with b|b|b|b
    · have a0:a=1259:=binary.trans b.1
      rw [b.2]
      apply cap 788 _ _ (by decide +kernel)
      dsimp only [s];rw [a0];exact UnrestrictedRoot.upper1259Supply hn hp only a0
    · have a0:a=1268:=binary.trans b.1
      rw [b.2]
      apply cap 776 _ _ (by decide +kernel)
      dsimp only [s];rw [a0];exact Reverse.supply_1268_le_776 hn hp only a0
    · have a0:a=1412:=binary.trans b.1
      rw [b.2]
      apply cap 884 _ _ (by decide +kernel)
      dsimp only [s];rw [a0];exact UnrestrictedRoot.upper1412Supply hn hp only a0
    · have a0:a=1433:=binary.trans b.1
      rw [b.2]
      apply cap 898 _ _ (by decide +kernel)
      dsimp only [s];rw [a0];exact UnrestrictedRoot.upper1433Supply hn hp only a0
  exact ⟨p,pp,big,row_cap hn hp only oe pp j eq top,eq⟩

#print axioms four_power_caps
end Erdos1052.ConcreteForest.TernaryBlocks
