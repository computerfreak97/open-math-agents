import SeedTransfer
import SeedBarriers

/-! A progression of new centers where the obstructing prime at the old bottom pays twice. -/
namespace SeedLift

private abbrev p : ℕ := 7789946459403533897
private abbrev a : ℕ := 70020105129170771310930252 - 18
private abbrev r : ℕ :=
  2346760111698642491172562339052967058477330482844478580690964865468230315329
private abbrev c : ℕ :=
  28686156525248352669643541223825392681610508856659483184415630355605022094936564572075593934236

theorem new_bottom_old_prime {t : ℕ} (ht : t ≡ r [MOD p^4]) :
    p^2 ∣ (a*t^101+18).centralBinom := by
  have h := ((ht.pow 101).mul_left' a).of_dvd (show p^5 ∣ a*p^4 by decide +kernel)
  have hmod : a*t^101+18 ≡ c [MOD p^5] := (h.add_right 18).trans (by decide +kernel)
  exact SeedTransfer.fixed_prime_power SalofeNeighbors.prime7789946459403533897 hmod
    (by decide +kernel)

#print axioms new_bottom_old_prime
end SeedLift
