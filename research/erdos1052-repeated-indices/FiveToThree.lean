import Temp1052OddExponentBatch
/-! Two previously checked odd-multiple chains remove 811 and 827 from
the five-way list in epowell40's reduction #147930. -/
namespace Erdos1052.Exponents800to1200
theorem two_remaining_classes_forbidden {n:ℕ}(h:IsUnitaryPerfect n)(three:3∈n.primeFactors)
    (simple:∀p∈n.primeFactors,p≠2→p≠3→n.factorization p=1):
    n.factorization 3%1622≠811 ∧ n.factorization 3%1654≠827:=by
  exact ⟨excluded_unitary h three simple 811 (by decide +kernel),
         excluded_unitary h three simple 827 (by decide +kernel)⟩

theorem five_to_three {n:ℕ}(h:IsUnitaryPerfect n)(three:3∈n.primeFactors)
    (simple:∀p∈n.primeFactors,p≠2→p≠3→n.factorization p=1)
    (five:n.factorization 3∈([811,827,877,953,983]:List ℕ)):
    n.factorization 3∈([877,953,983]:List ℕ):=by
  obtain ⟨x,y⟩:=two_remaining_classes_forbidden h three simple
  simp only [List.mem_cons,List.not_mem_nil,or_false] at five ⊢
  rcases five with a|a|a <;> omega

#print axioms two_remaining_classes_forbidden
#print axioms five_to_three
end Erdos1052.Exponents800to1200
