import Mathlib

namespace WindowFixedShift

theorem graph_edge
    {a b c m h j la lb : ℤ} (hc : c ≠ 0)
    (hcoeff : a - b = j * c)
    (ha : c * la = a * m + h) (hb : c * lb = b * m + h) :
    b * la + h * j = a * lb := by
  apply mul_left_cancel₀ hc
  calc
    c * (b * la + h * j) = b * (c * la) + h * (j * c) := by ring
    _ = b * (a * m + h) + h * (a - b) := by rw [ha, ← hcoeff]
    _ = a * (b * m + h) := by ring
    _ = c * (a * lb) := by rw [← hb]; ring

theorem graph_quotient
    {a b c z h j : ℤ} (hcoeff : a - b = j * c) :
    b * z + h * j = a * z + j * (h - c * z) := by
  have ha : a = b + j * c := by omega
  rw [ha]
  ring

theorem local_unit_dvd {p h m : ℕ} (hcop : p.Coprime h) :
    p ∣ h * m ↔ p ∣ m := hcop.dvd_mul_left

theorem progression_filter {h i D : ℕ} :
    (h * i) % (h * D) = h * (i % D) := by
  exact Nat.mul_mod_mul_left h i D

end WindowFixedShift
