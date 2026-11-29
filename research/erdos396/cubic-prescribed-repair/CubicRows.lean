import Mathlib

namespace CubicPrescribedRepair

theorem factorizations (x : ℤ) :
    x^3-1729*x+22560=(x-15)*(x-32)*(x+47) ∧
    x^3-1729*x+13320=(x-8)*(x-37)*(x+45) ∧
    x^3-1729*x-5160=(x+3)*(x+40)*(x-43) := by
  constructor
  · ring
  constructor <;> ring

def bad (z sign : ℤ) : Bool :=
  let a := z % 9240
  !((2*a>9240) || (2*a==9240 && sign>0) || (a==0 && sign<0))

def units := (List.range 9240).filter fun u => Nat.gcd u 9240 == 1
def fail2 (r : ℤ) (u : ℕ) := bad ((6113+2*r)*(6113-r)^2*u^2) (3*r^2-1729)
def fail3 (r : ℤ) (u : ℕ) := bad ((6113-r)^3*u^3) r
def counts (r : ℤ) : ℕ × ℕ :=
  (units.countP (fail2 r),units.countP (fun u => fail2 r u && fail3 r u))

set_option maxRecDepth 65536
set_option maxHeartbeats 0

theorem unit_count : units.length=1920 := by decide +kernel
theorem branch_0 : counts (15)=(1024,512) := by decide +kernel
theorem branch_1 : counts (32)=(832,416) := by decide +kernel
theorem branch_2 : counts (-47)=(0,0) := by decide +kernel
theorem branch_3 : counts (8)=(0,0) := by decide +kernel
theorem branch_4 : counts (37)=(768,384) := by decide +kernel
theorem branch_5 : counts (-45)=(1024,512) := by decide +kernel
theorem branch_6 : counts (-3)=(640,320) := by decide +kernel
theorem branch_7 : counts (-40)=(768,384) := by decide +kernel
theorem branch_8 : counts (43)=(1152,576) := by decide +kernel

/-- Irreducibility of the designated residual monic cubic follows from this prime reduction. -/
theorem no_root_mod13 : (List.range 13).all (fun x => ((x:ℤ)^3-1729*x+68760)%13 != 0) = true := by decide +kernel

#print axioms branch_0
#print axioms no_root_mod13
end CubicPrescribedRepair
