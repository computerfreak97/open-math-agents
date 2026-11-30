import Mathlib

namespace Erdos396.OrientedQuartic

theorem vertexFactor (s a d : ℤ) :
    ((s+a)^2-d-a^2)^2-4*a^2*d =
      (s^2-d)*((s+2*a)^2-d) := by ring

theorem incidenceSurplus {edges good bad smooth doubleMiss : ℤ}
    (hcover : edges - good ≤ bad)
    (hvertices : bad ≤ edges - smooth + doubleMiss) :
    smooth - doubleMiss ≤ good := by omega

#print axioms vertexFactor
#print axioms incidenceSurplus
end Erdos396.OrientedQuartic
