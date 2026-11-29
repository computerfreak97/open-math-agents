import Mathlib

namespace PowerMark
open Finset

theorem factorization_max {n i p e H : ℕ} (hp : p.Prime)
    (hi : i+i<p) (modulus : n ≡ i [MOD p^e])
    (hend : n+n<p^(H+2))
    (carry : ∀ j, e+1≤j → j<H+2 → p^j≤n%p^j+n%p^j) :
    (Nat.choose (n+n) n).factorization p = (H+2)-(e+1) := by
  rw [Nat.factorization_choose' hp (Nat.log_lt_of_lt_pow' (by omega) hend)]
  have hf : ((Ico 1 (H+2)).filter (fun j => p^j ≤ n%p^j+n%p^j)) = Ico (e+1) (H+2) := by
    ext j
    simp only [mem_filter, mem_Ico]
    constructor
    · rintro ⟨⟨h1,h2⟩, HC⟩
      refine ⟨?_, h2⟩
      by_contra! he
      have hp1 : 1≤p := hp.one_lt.le
      have hpow : p≤p^j := by simpa using (pow_le_pow_right₀ hp1 h1)
      have hmod : n ≡ i [MOD p^j] :=
        Nat.ModEq.of_dvd (pow_dvd_pow p (by omega : j≤e)) modulus
      have heq : n%p^j = i := by
        change n%p^j = i%p^j at hmod
        simpa [Nat.mod_eq_of_lt (by omega : i<p^j)] using hmod
      omega
    · rintro ⟨hl,hr⟩
      exact ⟨⟨by omega,hr⟩,carry j hl hr⟩
  rw [hf,Nat.card_Ico]

#print axioms factorization_max
end PowerMark
