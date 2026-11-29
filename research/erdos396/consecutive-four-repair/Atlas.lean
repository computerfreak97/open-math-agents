import Mathlib

namespace FourPositionRepair

/-- Three prime factors above the two-thirds power do not fit into a square-sized value. -/
theorem three_large {a b c v : ℕ} (ha : v < a^3) (hb : v < b^3) (hc : v < c^3) :
    v^3 < (a*b*c)^3 := by
  calc
    v^3 = v*v*v := by ring
    _ < a^3 * b^3 * c^3 := by gcongr
    _ = (a*b*c)^3 := by ring

def bad (r : ℤ) (u : ℕ) : Bool :=
  let z := (((151-r)*u)^2 % 408)
  !((2*z>408) || (2*z==408 && r>0) || (z==0 && r<0))

def units : List ℕ := (List.range 408).filter fun u => Nat.gcd u 408 == 1

theorem exceptional_classes :
    ([19,-19,49,-49,53,-53] : List ℤ).map (fun r => units.countP (bad r)) =
       [64,0,0,32,96,0] ∧ units.length=128 := by decide +kernel

theorem exceptional_fibers :
    (19:ℤ)^2+408*5=49^2 ∧ (19:ℤ)^2+408*6=53^2 ∧ (19:ℤ)^2+408*8=3625 :=
  by norm_num

#print axioms exceptional_classes
#print axioms three_large

end FourPositionRepair
