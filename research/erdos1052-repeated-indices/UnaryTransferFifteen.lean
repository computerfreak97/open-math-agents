import Mathlib
namespace Erdos1052.UnaryTransferFifteen

def frozenRows : List (ℕ × ℕ) :=
  [(1,624),(2,674),(4,10),(7,398),(8,533),(11,696),(13,579),(14,10)]

def denominator : ℕ :=
  (100000^4-54526^4)*(100000^4-38242^4)

def weightNumerator (b j : ℕ) : ℕ :=
  54526^b * 100000^(4-b) *
    (if j=0 then 100000^4-38242^4 else 38242^j*100000^(4-j))

def numerator (x : ℕ) : ℕ :=
  ((List.range 4).map fun b0 =>
    ((List.range 5).map fun j =>
      (frozenRows.map fun yw =>
        if (2^(b0+1)*3^j*yw.1-1)%15=x then weightNumerator (b0+1) j*yw.2 else 0).sum).sum).sum

set_option maxRecDepth 20000
set_option maxHeartbeats 4000000

theorem upper_roots :
    100000^8 ≤ 54526^8*2^7 ∧ 100000^8 ≤ 38242^8*3^7 := by decide +kernel

theorem matrix_slack :
    ∀ xw ∈ frozenRows, 2000*numerator xw.1 + 9*1999*denominator ≤
      xw.2*1999*denominator := by
  decide +kernel

#print axioms upper_roots
#print axioms matrix_slack
end Erdos1052.UnaryTransferFifteen
