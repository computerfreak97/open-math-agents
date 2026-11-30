"""Local divisibility, fixed divisors and identities for the two prescribed quartics."""
from math import gcd
import sympy as s
X,A=s.symbols('X A')
F=X**2-73
for sign in (-1,1):
    z=X+sign*A
    assert s.expand((z**2-73-A**2)**2-4*A**2-
                    F*(F+4*A**2+sign*4*A*X)-3*(96*A**2)) == 0
# a=2 gives D=384, a=6 gives D=3456. An integer-valued quadratic can have
# fixed divisor 2 after taking primitive coefficient content; check the two values.
for a,D,shared,stride in ((6,3456,17,3456),(6,3456,3421,3456),
                          (2,384,17,384),(2,384,367,384),
                          (2,384,29,3456),(2,384,3409,3456)):
    f=shared**2-73
    assert (2*f*f)%D==0
    for sign in (-1,1):
        assert f*(f+4*a*a+sign*4*a*shared)%D==0
    coeff=(stride**2,2*stride*shared,f)
    content=gcd(*coeff)
    h0,h1,h2=(v//content for v in coeff)
    assert gcd(h2,h0+h1+h2,4*h0+2*h1+h2)==1
    print('shift',a,'shared s =',shared,'mod',stride,'content',content)
print('Both symbolic quartic identities and all selected sieve classes pass')
