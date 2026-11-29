"""Bielliptic quotients and reduction to the known residue disk."""
from sage.all import EllipticCurve, GF, PolynomialRing, QQ, ZZ, gcd, lcm, prod

R = PolynomialRing(QQ, 'x')
x = R.gen()


def certified_disk(forms, missing, anchor, p):
    a, h = forms[anchor]
    squares = {j*j % p for j in range(p)}
    endpoints = [n for n in range(p) if all((c*n+d) % p in squares for c, d in forms)]
    classes = [a*j+h for j in missing]
    assert all(s % p for s in classes) and a % p
    # At t = infinity all finite endpoint values of the normalized third form have
    # the same character. Its square value at n fixes that character.
    assert not all(s % p in squares for s in classes)
    possible = set()
    for t in range(p):
        for square in (True, False):
            def accepts(z):
                z %= p
                return z == 0 or (z in squares) == square
            if all(accepts(s*(t+j)) for j, s in zip(missing, classes)) and any(accepts(t+n) for n in endpoints):
                possible.add(t)
    assert possible == {h*pow(a, -1, p) % p}


def model(form, subsets):
    first, second = (set(s) for s in subsets)
    assert len(first) == len(second) == 4 and len(first & second) == 3
    b, c = (ZZ(next(iter(part))) for part in (first-second, second-first))
    a, h = form
    def s(j):
        return a*j+h
    shared = sorted(first & second)
    factors = [(s(c)*(b-j) + s(b)*(j-c)*x**2)/(s(j)*(b-c)) for j in shared]
    poly = R(prod(factors))
    assert poly(1) == 1
    denominator = lcm([v.denominator() for v in poly])
    content = gcd([ZZ(v*denominator) for v in poly])/denominator
    ky = QQ(content.squarefree_part()/content).sqrt()
    f = R(ky**2*poly)
    kx = QQ(1)
    for p in ZZ(f[0]*f[6]).prime_divisors():
        def scaling(slope):
            return min((v.valuation(p)+i*slope)//2 for i,v in enumerate(f) if v)
        def weight(slope):
            e = scaling(slope)
            return sum(v.valuation(p)+i*slope-2*e for i,v in enumerate(f) if v), abs(slope)
        slope = min(range(-6, 7), key=weight)
        e = scaling(slope)
        f = R(sum(v*QQ(p)**(i*slope-2*e)*x**i for i,v in enumerate(f)))
        kx /= QQ(p)**slope
        ky /= QQ(p)**e
    assert f(kx) == ky**2 and all(v in ZZ for v in f)
    a0, a2, a4, a6 = (f[i] for i in (0,2,4,6))
    curves = [EllipticCurve([0,a4,0,a2*a6,a0*a6**2]),
              EllipticCurve([0,a2,0,a4*a0,a6*a0**2])]
    points = [curves[0](a6*kx**2,a6*ky), curves[1](a0/kx**2,a0*ky/kx**3)]
    bare = R(prod((b-j)+(j-c)*x**2 for j in shared))
    return b, c, kx, ky, f, curves, points, bare
