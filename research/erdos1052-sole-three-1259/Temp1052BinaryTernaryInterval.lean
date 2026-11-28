import Temp1052BinaryInterval1500
import Temp1052BinaryMixed

/-! The 41-to-7 edge removes two of the five remaining binary values for e equal to 4 modulo 8. -/
namespace Erdos1052.BinarySieve

theorem interval_four_mod_eight {n : ℕ} (h : Erdos1052.IsUnitaryPerfect n)
    (hiff : ∀p,p.Prime ∧ p≠2 ∧ p^2∣n ↔ p=3)
    (he : n.factorization 3 % 8=4) :
    35∣n ∧ (1500 < n.factorization 2 ∨ n.factorization 2∈([1259,1412,1433] : List ℕ)) := by
  obtain h90|⟨h35,hcase⟩ := finite_binary_classification h hiff
  · subst n
    have hx : Nat.factorization 90 3=2 := by decide +kernel
    omega
  refine ⟨h35,?_⟩
  rcases hcase with high|hresidual
  · exact Or.inl high
  right
  obtain ⟨P,hp,E⟩ := only_three_balance h hiff
  have h808 := Erdos1052.BinaryMixed.excludes_808 hp E he
  have h1268 := Erdos1052.BinaryMixed.excludes_1268 hp E he
  simp only [survivingBinary,List.mem_cons,List.not_mem_nil,or_false] at hresidual
  simp only [List.mem_cons,List.not_mem_nil,or_false]
  rcases hresidual with h8|h1|h6|h2|h3
  · rw [h8] at h808; exact False.elim (h808 (by decide))
  · exact Or.inl h1
  · rw [h6] at h1268; exact False.elim (h1268 (by decide))
  · exact Or.inr (Or.inl h2)
  · exact Or.inr (Or.inr h3)

#print axioms interval_four_mod_eight
end Erdos1052.BinarySieve
