import Mathlib

namespace Erdos396.CubicSource

def num (d s u : ℤ) : ℤ := u * (27*d + s^2 - u^2)

def den (d s : ℤ) : ℤ := 6 * (9*d - s^2)

theorem norm_split (d s u : ℤ) :
    num d s u ^ 2 - d * den d s ^ 2 =
      (u^2 - 36*d) * ((u - s)^2 - 9*d) * ((u + s)^2 - 9*d) := by
  unfold num den
  ring

theorem source_split (d s u : ℤ) :
    num d s u ^ 2 - s^2 * den d s ^ 2 =
      (u - 2*s) * (u + 2*s) *
      ((u + s)^2 - (27*d - 2*s^2)) * ((u - s)^2 - (27*d - 2*s^2)) := by
  unfold num den
  ring

theorem source_value (d s : ℤ) : num d s (2*s) = s * den d s := by
  unfold num den
  ring

theorem three_squares :
    ((64997 - 19*988 : ℤ) = 215^2) ∧
    ((64997 - 7*988 : ℤ) = 241^2) ∧
    ((64997 - 988 : ℤ) = 253^2) ∧
    ((64997 + 13*988 : ℤ) = 279^2) ∧
    ((64997 + 988 : ℤ) = 65985) := by decide

theorem incoming_squares :
    ((67771517401 - 11*3382012920 : ℤ) = 174841^2) ∧
    ((67771517401 + 5*3382012920 : ℤ) = 291001^2) ∧
    ((67771517401 + 17*3382012920 : ℤ) = 353929^2) ∧
    ((67771517401 + 19*3382012920 : ℤ) = 363359^2) ∧
    ((67771517401 - 19*3382012920 : ℤ) = 3513271921) := by decide

theorem fraction_fresh_digit (q : ℕ) (hq : Odd q) :
    2*((q+1)/2) = q+1 := by
  obtain ⟨k,hk⟩ := hq
  omega

#print axioms norm_split
#print axioms source_split
#print axioms source_value
#print axioms three_squares
#print axioms incoming_squares
#print axioms fraction_fresh_digit
end Erdos396.CubicSource
