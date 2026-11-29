import Mathlib

namespace CubicSeven

def c (t : ℤ) := t^3 - 29*t^2 + 218*t - 266
def p (t : ℤ) := c t ^ 2 + 196*71
def q (u t : ℤ) := t^2+(u-29)*t+(u^2-29*u+218)

theorem fiber (u t : ℤ) : c t - c u = (t-u) * q u t := by
  unfold c q
  ring

theorem values : ([0,14,12,10,3,7,19] : List ℤ).map c =
    [-19*14,-11*14,-7*14,1*14,11*14,13*14,19*14] := by decide

theorem row (a t j : ℤ) (h : a^2=24*j-71) :
    p t-4704*j=(c t-14*a)*(c t+14*a) := by
  unfold p
  linear_combination (norm := ring_nf) 196*h

theorem admissible (n : ℤ) : ∃ x : ℤ, c (243+4704*n) = 14*(11+24*x) := by
  refine ⟨(4704^3/336)*n^3 + (4704^2*700/336)*n^2 +
    14*(3*243^2-58*243+218)*n + 37765, ?_⟩
  unfold c
  norm_num
  ring

def strong (a : ℤ) : Bool :=
  let v := (11-a)^2%24
  2*v>24 || (2*v==24 && a>0) || (v==0 && a<0)

theorem signs :
    ([-19,-17,-13,-11,-7,-5,-1,1,5,7,11,13,17,19] : List ℤ).filter strong =
      [-17,-13,-5,-1,5,7,17,19] := by decide

theorem unit24 (u : ZMod 24) (h : IsUnit u) : u^2=1 := by
  revert h
  revert u
  decide +kernel

theorem binomCounts :
    (List.range 3).foldl (fun n k => n+Nat.choose 10 k) 0 = 56 ∧
    (List.range 4).foldl (fun n k => n+Nat.choose 11 k) 0 = 232 ∧
    (List.range 5).foldl (fun n k => n+Nat.choose 13 k) 0 = 1093 := by decide

#print axioms fiber
#print axioms row
#print axioms admissible
#print axioms signs
#print axioms unit24
#print axioms binomCounts
end CubicSeven
