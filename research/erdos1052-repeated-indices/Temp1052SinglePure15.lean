import Temp1052PureCoverage
import Temp1052PureAlmost00
/-! One prime base below 4818 survives the unconditional fifteenth-power
test for the odd ternary exponent. -/
namespace Erdos1052.RepeatedRoots
theorem single_pure_window {n p:ℕ} (hp:IsUnitaryPerfect n)
    (only:∀q:ℕ,q.Prime ∧ q≠2 ∧ q^2∣n ↔ q=3) (oe:Odd (n.factorization 3))
    (pp:p.Prime) (hd:p^15∣n.factorization 3):p=3881 ∨ 4818≤p:=by
  rcases pure_window_remaining hp only oe pp hd with mem|large
  · simp only [livePure15,List.mem_cons,List.not_mem_nil,or_false] at mem
    rcases mem with eq|rfl|rfl|rfl
    · exact Or.inl eq
    · exact (Temp1052PureAlmost00.exclude_3907_14 hp only oe ((pow_dvd_pow 3907 (by decide : 14≤15)).trans hd)).elim
    · exact (Temp1052PureAlmost00.exclude_4561_6 hp only oe ((pow_dvd_pow 4561 (by decide : 6≤15)).trans hd)).elim
    · exact (Temp1052PureAlmost00.exclude_4591_15 hp only oe hd).elim
  · exact Or.inr large
#print axioms single_pure_window
end Erdos1052.RepeatedRoots
