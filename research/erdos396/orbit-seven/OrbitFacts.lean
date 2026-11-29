import Mathlib
namespace OcticOrbit

def e : ℤ := 785439071
def w : ℤ := 303498429
def k : ℤ := 4*e*w
def c : ℤ := e^2+132*w^2
def b : ℤ := 50423*34346
def f (y u : ℤ) := y^2+2*u*y+2*u^2-c

theorem split_identity (y u h : ℤ)
    (H : 4*u^2*(c-u^2)=k^2*h) :
    (y^2-c)^2-k^2*h = f y u*f y (-u) := by
  unfold f
  linear_combination H

theorem simultaneous (y : ℤ) :
    (y^2-c)^2-k^2*33=f y e*f y (-e) ∧
    (y^2-c)^2-k^2*129=f y b*f y (-b) := by
  constructor <;> apply split_identity <;> norm_num [c,e,k,w,b]

theorem classes :
    (364795505896297875073^2-c-13*k)%(384*k)=0 ∧
    (363320791912153210513^2-c-3749*k)%(384*k)=0 := by
  norm_num [c,e,w,k]

def center (t r u : ℤ) : Bool :=
  let d := 4*r*(r^2-77)
  let a := (-d*(t-r)*u^2)%384
  2*a>384 || (2*a==384 && d>0) || (a==0 && d<0)

def units : List ℕ := (List.range 384).filter (fun u => Nat.gcd u 384==1)

theorem centered :
    units.all (fun u => center 13 (-11) u && center 13 11 u &&
                         center 3749 (-5) u && center 3749 5 u) := by decide +kernel

#print axioms simultaneous
#print axioms classes
#print axioms centered
end OcticOrbit
