import MixedWindow
import SeedBarriers
import SalofeBase

/-! The maximal fixed-center mixed block, built on Salofe's merged numerical witness. -/
namespace SalofeMixedBlock

private abbrev seed : ℕ := 70020105129170771310930252

theorem forty_three_at_salofe :
    (seed+25).descFactorial 43 ∣ seed.centralBinom :=
  MixedWindow.forty_three OMA.Helpers.erdos396_main

theorem no_extra_below : ¬(seed+25).descFactorial 44 ∣ seed.centralBinom := by
  intro hd
  have h : seed.descFactorial 19 ∣ (seed+25).descFactorial 44 := by decide +kernel
  exact (SalofeNeighbors.no_neighbor (m:=seed) (by decide) (by decide)) (h.trans hd)

theorem no_extra_above : ¬(seed+26).descFactorial 44 ∣ seed.centralBinom := by
  intro hd
  have h : 2^44 ∣ (seed+26).descFactorial 44 := by decide +kernel
  have low := (Nat.prime_two.pow_dvd_iff_le_factorization (Nat.centralBinom_ne_zero seed)).mp
    (h.trans hd)
  have hlog : Nat.log 2 (seed+seed)<90 := by decide +kernel
  rw [Nat.centralBinom_eq_two_mul_choose, two_mul,
    Nat.factorization_choose' (n:=seed) (k:=seed) Nat.prime_two hlog] at low
  revert low
  decide +kernel

#print axioms forty_three_at_salofe
#print axioms no_extra_below
#print axioms no_extra_above
end SalofeMixedBlock
