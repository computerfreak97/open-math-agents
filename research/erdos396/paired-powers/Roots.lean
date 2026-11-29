import Mathlib

namespace WindowTwoAnchors

/-- The transformed test at the first endpoint has this numerator. -/
theorem transformed_root {a b c m v h d : ℤ}
    (hrel : c * v = b * (a * m + h)) :
    b * (a * m + d) = c * v + b * (d-h) := by
  rw [hrel]
  ring

/-- The two transformed roots of the same third-site offset are separated by d*j. -/
theorem root_separation {a b c h d i j : ℤ} (hc : a = b+j*c) :
    -(h*(i+j)*c + a*(d-h)) + (h*i*c + b*(d-h)) = -(d*j*c) := by
  rw [hc]
  ring

/-- Coincidences across opposite endpoints constrain both coefficient pairs. -/
theorem cross_coincidences {a a' b b' c d d' h i j : ℤ}
    (ha : a = b+j*c) (ha' : a' = b'+j*c)
    (heq : h*i*c + b*(d-h) = h*(i+j)*c + a'*(d'-h)) :
    b*(d-h)-b'*(d'-h)=j*c*d' ∧ a*(d-h)-a'*(d'-h)=j*c*d := by
  rw [ha'] at heq
  rw [ha, ha']
  constructor <;> linarith [heq]

theorem trace_margin : (32:ℚ)/100 + 5*(1/1000 - 7/100) < 0 := by norm_num

theorem eighth_trace_margin : (31:ℚ)/100 + 4*(1/10000 - 78/1000) = -1/625 := by norm_num

end WindowTwoAnchors
