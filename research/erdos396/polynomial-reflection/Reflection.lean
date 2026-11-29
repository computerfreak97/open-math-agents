import Mathlib

namespace Erdos396.PolynomialReflection

/-- Coefficients in increasing order after multiplication by X + a. -/
def mulLinear (a : Int) (p : List Int) : List Int :=
  List.zipWith (· + ·) ((p.map (a * ·)) ++ [0]) (0 :: p)

def shifted (d i : Nat) : List Int :=
  (List.range d).foldl (fun p j => mulLinear ((i : Int) - j) p) [1]

def firstNegative (d i : Nat) : Option Nat :=
  let p := shifted d i
  ((List.range d).map (· + 1)).find? (fun h =>
    2 * p[h]! - (if h = 1 then 1 else 0) < 0)

theorem cutoff19 :
    (List.range 19).map (firstNegative 19) =
      [some 2,some 1,some 2,some 1,some 2,some 1,some 2,some 1,some 2,some 1,
       some 3,some 1,some 3,some 1,some 3,some 1,some 4,some 1,none] := by
  decide +kernel

theorem cutoff20 :
    (List.range 19).map (firstNegative 20) =
      [some 1,some 2,some 1,some 2,some 1,some 2,some 1,some 2,some 1,some 2,
       some 1,some 3,some 1,some 3,some 1,some 3,some 1,some 4,some 1] := by
  decide +kernel

theorem row_factorization (n k i T h : ℤ) :
    (k - n + T * ((n-i)*h)) - (k-i) = (n-i) * (T*h-1) := by ring

end Erdos396.PolynomialReflection
