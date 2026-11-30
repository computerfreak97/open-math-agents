"""Verify the nineteen absolute torus-root polynomials of Andrews's Bremner orbit."""
from math import isqrt

from sympy import Poly, Symbol

D = 570570
B = 5689
Z = Symbol('Z')
for i in range(19):
    if i < 8:
        discriminant = B**2 - 4 * D * i * (7-i)
        assert isqrt(discriminant)**2 == discriminant
    polynomial = Poly(B**2 * (Z**2-1)**2 - D*(7*(Z**2+1)+(4*i-14)*Z)**2,Z)
    content, factors = polynomial.factor_list()
    rebuilt = Poly(content,Z)
    units = []
    for factor, multiplicity in factors:
        assert factor.is_irreducible and factor.content() == 1
        rebuilt *= factor**multiplicity
        if abs(factor.LC()) == abs(factor.TC()) == 1:
            units.append((factor.as_expr(),multiplicity))
        else:
            assert abs(factor.LC()) > 1
    assert rebuilt == polynomial
    assert units == ({0:[(Z-1,2)],7:[(Z+1,2)]}.get(i,[]))
    print(i, [(f.degree(),int(f.LC()),int(f.TC()),k) for f,k in factors])
