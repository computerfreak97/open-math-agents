import Mathlib

namespace Erdos396.LocalBlock

private theorem nextFactorization (n p : ℕ) (h : ¬p ∣ 2*(2*n+1)) :
    (n+1).factorization p + (n+1).centralBinom.factorization p =
      n.centralBinom.factorization p := by
  have e := congrArg (fun v : ℕ => v.factorization p) (Nat.succ_mul_centralBinom_succ n)
  simpa only [Nat.factorization_mul (by positivity : n+1 ≠ 0)
      (Nat.centralBinom_ne_zero _), Nat.factorization_mul (by positivity : 2*(2*n+1) ≠ 0)
      (Nat.centralBinom_ne_zero _), Finsupp.add_apply,
      Nat.factorization_eq_zero_of_not_dvd h, zero_add] using e

/-- A later center retains every p-adic valuation from the row itself. -/
theorem rightTransfer {p m : ℕ} (hp : p.Prime) (hp2 : 2<p) (hm : p ∣ m)
    (j : ℕ) (bound : 2*j<p) :
    (m+j).centralBinom.factorization p = m.centralBinom.factorization p := by
  induction j with
  | zero => simp
  | succ j ih =>
    have numerator : ¬p ∣ 2*(2*(m+j)+1) := by
      intro h
      rcases hp.dvd_mul.mp h with h|h
      · have := Nat.le_of_dvd (by decide : 0<2) h
        omega
      · have a : p ∣ 2*m := dvd_mul_of_dvd_right hm 2
        have e : 2*(m+j)+1=2*m+(2*j+1) := by omega
        rw [e] at h
        have z : p ∣ 2*j+1 := (Nat.dvd_add_iff_right a).mpr h
        have := Nat.le_of_dvd (by omega : 0<2*j+1) z
        omega
    have denominator : ¬p ∣ m+j+1 := by
      intro h
      have z : p ∣ j+1 := (Nat.dvd_add_iff_right hm).mpr (by simpa [Nat.add_assoc] using h)
      have := Nat.le_of_dvd (by omega : 0<j+1) z
      omega
    have e := nextFactorization (m+j) p numerator
    rw [Nat.factorization_eq_zero_of_not_dvd denominator,zero_add] at e
    exact e.trans (ih (by omega))

/-- An earlier center receives exactly one extra full copy of the row's p-part. -/
theorem leftTransfer {p t : ℕ} (hp : p.Prime) (hp2 : 2<p) (j : ℕ)
    (hm : p ∣ t+(j+1)) (bound : 2*(j+1)<p) :
    t.centralBinom.factorization p =
       (t+(j+1)).centralBinom.factorization p + (t+(j+1)).factorization p := by
  induction j generalizing t with
  | zero =>
    simp only [Nat.zero_add] at hm bound ⊢
    have numerator : ¬p ∣ 2*(2*t+1) := by
      intro h
      rcases hp.dvd_mul.mp h with h|h
      · have := Nat.le_of_dvd (by decide : 0<2) h
        omega
      · have e : p ∣ (2*t+1)+1 := by simpa [Nat.mul_add] using (dvd_mul_of_dvd_right hm 2)
        have z : p ∣ 1 := (Nat.dvd_add_iff_right h).mpr e
        have := Nat.le_of_dvd (by decide : 0<1) z
        omega
    have e := nextFactorization t p numerator
    omega
  | succ j ih =>
    have numerator : ¬p ∣ 2*(2*t+1) := by
      intro h
      rcases hp.dvd_mul.mp h with h|h
      · have := Nat.le_of_dvd (by decide : 0<2) h
        omega
      · have a : p ∣ 2*(t+(j+1+1)) := dvd_mul_of_dvd_right hm 2
        have e : 2*(t+(j+1+1))=(2*t+1)+(2*j+3) := by omega
        rw [e] at a
        have z : p ∣ 2*j+3 := (Nat.dvd_add_iff_right h).mpr a
        have := Nat.le_of_dvd (by omega : 0<2*j+3) z
        omega
    have denominator : ¬p ∣ t+1 := by
      intro h
      have z : p ∣ j+1 := (Nat.dvd_add_iff_right h).mpr (by convert hm using 1; omega)
      have := Nat.le_of_dvd (by omega : 0<j+1) z
      omega
    have e := nextFactorization t p numerator
    rw [Nat.factorization_eq_zero_of_not_dvd denominator,zero_add] at e
    have ce : t+1+(j+1)=t+(j+1+1) := by omega
    rw [← ce] at hm ⊢
    exact e.symm.trans (ih hm (by omega))

/-- The rowwise price at an arbitrary center within less than half a base. -/
theorem localDeficit {p t m : ℕ} (hp : p.Prime) (hp2 : 2 < p) (hm : p ∣ m)
    (h₁ : 2*(t-m) < p) (h₂ : 2*(m-t) < p) (a : ℕ) :
    (a+1)*m.factorization p - t.centralBinom.factorization p =
    (if t < m then a else a+1)*m.factorization p - m.centralBinom.factorization p := by
  by_cases h : t < m
  · rw [if_pos h]
    let j := m-t-1
    have eq : t+(j+1)=m := by dsimp [j]; omega
    have e := leftTransfer hp hp2 j (eq.symm ▸ hm) (by dsimp [j]; omega)
    rw [eq] at e
    rw [e,Nat.add_mul,one_mul]
    omega
  · rw [if_neg h]
    have eq : m+(t-m)=t := by omega
    have e := rightTransfer hp hp2 hm (t-m) h₁
    rw [eq] at e
    rw [e]

private theorem equal_row {p x w m n : ℕ} (hp : 2*w < p) (hm : x ≤ m) (hm' : m ≤ x+w)
    (hn : x ≤ n) (hn' : n ≤ x+w) (hpm : p ∣ m) (hpn : p ∣ n) : m=n := by
  by_contra h
  rcases lt_or_gt_of_ne h with h | h
  · have hd := Nat.dvd_sub hpn hpm
    have he := Nat.le_of_dvd (by omega : 0 < n-m) hd
    omega
  · have hd := Nat.dvd_sub hpm hpn
    have he := Nat.le_of_dvd (by omega : 0 < m-n) hd
    omega

/-- Exact additive deficits for any selected rows at a large prime. -/
theorem largePrimeBlockDeficit (S : Finset ℕ) (e : ℕ → ℕ) {p x w t : ℕ}
    (hp : p.Prime) (hp2 : 2 < p) (hw : 2*w < p) (ht : x ≤ t) (ht' : t ≤ x+w)
    (hin : ∀ m ∈ S, x ≤ m ∧ m ≤ x+w) :
    (∑ m ∈ S,(e m+1)*m.factorization p) - t.centralBinom.factorization p =
      ∑ m ∈ S, ((if t < m then e m else e m+1)*m.factorization p - m.centralBinom.factorization p) := by
  classical
  by_cases hs : ∃ m ∈ S, p ∣ m
  · obtain ⟨m,hmem,hpm⟩ := hs
    have hoff : ∀ k ∈ S,k ≠ m → k.factorization p=0 := by
      intro k hk hkm
      apply Nat.factorization_eq_zero_of_not_dvd
      intro hkdiv
      exact hkm (equal_row hw (hin k hk).1 (hin k hk).2 (hin m hmem).1
        (hin m hmem).2 hkdiv hpm)
    rw [Finset.sum_eq_single m (fun k hk hkm => by simp [hoff k hk hkm]) (by simp [hmem]),
        Finset.sum_eq_single m (fun k hk hkm => by simp [hoff k hk hkm]) (by simp [hmem])]
    have h := hin m hmem
    exact localDeficit hp hp2 hpm (by omega) (by omega) (e m)
  · have hz : ∀ m ∈ S, m.factorization p=0 := by
      intro m hm
      apply Nat.factorization_eq_zero_of_not_dvd
      exact fun h => hs ⟨m,hm,h⟩
    rw [Finset.sum_eq_zero (fun m hm => by simp [hz m hm]),
        Finset.sum_eq_zero (fun m hm => by simp [hz m hm])]
    simp

#print axioms rightTransfer
#print axioms leftTransfer
#print axioms largePrimeBlockDeficit
end Erdos396.LocalBlock
