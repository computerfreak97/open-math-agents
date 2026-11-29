"""Exact quartic factorizations and divided-derivative degree patterns."""
from collections import Counter
import sympy as sp

SEED = 70020105129170771310930252
X0 = 40993688820355
DELTA = 409


def verify(seed_x, left, right):
    h = left+right-2*seed_x
    t0 = left-seed_x
    assert seed_x**2 == 24*SEED-23 and left*right == seed_x**2-DELTA
    assert h > 0 and t0*(t0-h)-DELTA == h*seed_x
    assert (t0*t0-DELTA)//h == left and ((t0-h)**2-DELTA)//h == right
    z = sp.symbols('z')
    vertex = h*h+4*DELTA
    x = (z*z-vertex)/(4*h)
    N = (x*x+23)/24
    assert sp.expand(x.subs(z,2*t0-h)) == seed_x
    assert sp.expand(x*x-DELTA-((z+h)**2-4*DELTA)*((z-h)**2-4*DELTA)/(16*h*h)) == 0
    counts = Counter()
    for j in range(19):
        factors = sp.factor_list(sp.Poly(N-j,z,domain=sp.QQ))[1]
        for factor,multiplicity in factors:
            assert multiplicity == 1
            remainders = [sp.Poly(sp.diff(N,z,i),z,domain=sp.QQ).rem(factor)
                          for i in range(1,5)]
            assert all(not remainder.is_zero for remainder in remainders)
            orders = tuple(m+1 for m,r in enumerate(remainders) if r.degree() > 0)
            counts[(factor.degree(),orders)] += 1
    expected = {(2,(1,3)):14,(2,(1,2,3)):2,(4,(1,2,3)):11}
    assert counts == expected
    print('seed x',seed_x,'h',h,'counts',dict(counts))


if __name__ == '__main__':
    verify(X0,53931132,31159785837614135588)
    verify(-X0,4,(X0*X0-DELTA)//4)
