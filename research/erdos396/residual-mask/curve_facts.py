"""Check the Mordell-Weil group and a conservative canonical-height constant."""
from sage.all import *

E=EllipticCurve([0,211,0,91*78+91*42+78*42,546**2])
G=E(-90,24);T=E(0,546)
assert E.conductor()==2184 and E.gens(proof=True)==[G]
tors=E.torsion_points()
assert len(tors)==8 and T.order()==4 and set(2*P for P in tors)=={E(0),2*T}
assert E.discriminant()==8414025984 and E.j_invariant()==QQ(115562131792)/32867289
assert E.b2()==844
x=(16*G)[0]
assert max(abs(x.numerator()),x.denominator()).nbits()==628
assert ((2*G+T)[0]/546)==QQ(120)/121
assert all((1+(QQ(120)/121)*i).is_square() for i in (0,6,7,13,19))
print('rank one, saturated generator (-90,24), torsion C4 x C2, H_x(16G) has 628 bits')
