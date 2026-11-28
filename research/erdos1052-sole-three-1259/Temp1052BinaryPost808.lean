import Temp1052Binary808Impossible

namespace Erdos1052.Binary808Proof

/-- The four possible binary exponents through 1500 after the 808 progression is eliminated. -/
theorem four_values {n : ℕ} (h : Erdos1052.IsUnitaryPerfect n)
    (hn : ∀p,p.Prime ∧ p≠2 ∧ p^2∣n ↔ p=3) :
    n=90 ∨ (35∣n ∧ (1500 < n.factorization 2 ∨
      n.factorization 2∈([1259,1268,1412,1433] : List ℕ))) := by
  rcases Erdos1052.BinarySieve.finite_binary_classification h hn with h90|⟨h35,hi⟩
  · exact Or.inl h90
  right
  refine ⟨h35,?_⟩
  rcases hi with hhigh|hlist
  · exact Or.inl hhigh
  right
  obtain ⟨P,hp,E⟩ := Erdos1052.BinarySieve.only_three_balance h hn
  have h808 := excludes hp E
  change n.factorization 2 ∈ 808::[1259,1268,1412,1433] at hlist
  rcases List.mem_cons.mp hlist with h8|ok
  · rw [h8] at h808
    exact (h808 (by decide)).elim
  · exact ok

#print axioms four_values
end Erdos1052.Binary808Proof
