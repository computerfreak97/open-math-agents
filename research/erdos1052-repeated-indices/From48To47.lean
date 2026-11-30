import Temp1052FiveToThree
/-! Intersection with epowell40’s 48-element list at fork commit 170cc887b182be9b2ac09d78b74eb86873a58009. -/
namespace Erdos1052.Exponents800to1200
def earlierFortyEight:List ℕ:=[11, 13, 19, 764, 877, 914, 953, 983, 1009, 1063, 1094, 1097, 1132, 1153, 1172, 1223, 1244, 1301, 1306, 1324, 1354, 1366, 1423, 1459, 1466, 1483, 1489, 1556, 1571, 1597, 1601, 1637, 1646, 1663, 1676, 1718, 1747, 1756, 1759, 1777, 1795, 1811, 1823, 1858, 1871, 1894, 1901, 1951]
def combinedFortySeven:List ℕ:=earlierFortyEight.filter (fun e => e != 1009)

theorem no1009_family {n:ℕ}(h:IsUnitaryPerfect n)(only:∀p:ℕ,p.Prime ∧ p≠2 ∧ p^2∣n ↔ p=3):
    n.factorization 3%2018≠1009:=by
  have hn0:=h.2.ne'
  have threeSq:=(only 3).mpr rfl
  have threeDiv:3∣n:=(by decide : 3∣3^2).trans threeSq.2.2
  have three:=Nat.mem_primeFactors.mpr ⟨Nat.prime_three,threeDiv,hn0⟩
  have simple:∀p∈n.primeFactors,p≠2→p≠3→n.factorization p=1:=by
    intro p pf two three
    have pr:=Nat.prime_of_mem_primeFactors pf
    have pos:=pr.factorization_pos_of_dvd hn0 (Nat.dvd_of_mem_primeFactors pf)
    have :¬2≤n.factorization p:=fun hh=>three ((only p).mp ⟨pr,two,(pr.pow_dvd_iff_le_factorization hn0).mpr hh⟩)
    omega
  exact excluded_unitary h three simple 1009 (by decide +kernel)

theorem combine_forty_eight {n:ℕ}(h:IsUnitaryPerfect n)(only:∀p:ℕ,p.Prime ∧ p≠2 ∧ p^2∣n ↔ p=3)
    (prior:n.factorization 3∈earlierFortyEight):n.factorization 3∈combinedFortySeven:=by
  have bad:=no1009_family h only
  exact List.mem_filter.mpr ⟨prior,by simp;omega⟩

theorem combined_count:combinedFortySeven.length=47:=by decide +kernel
#print axioms no1009_family
#print axioms combine_forty_eight
#print axioms combined_count
end Erdos1052.Exponents800to1200
