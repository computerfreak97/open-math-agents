"""Exact certificate for the reflected González-Jiménez–Xarles mask 140421.

Run with `sage -python six_squares_140421.py`.
"""
from itertools import product
from sage.all import (AA, GF, QQ, ZZ, EllipticCurve, PolynomialRing,
                      QuadraticField, legendre_symbol, matrix, prod)

K = QuadraticField(70, 's')
s = K.gen()
sigma = K.hom([-s], K)
R = PolynomialRing(K, 'u')
u = R.gen()
S = PolynomialRing(QQ, 'u')
t = S.gen()
anchor = QQ(5)/8
v = u - anchor
q = 1 + (-16*s+160)/15*v + (128*s-1088)/45*v**2
r = 1 + (-16*s-112)/15*v + (128*s+1088)/45*v**2
H = q*r
x7 = -5 + 16*t - 8*t**2
x10 = 5 - 10*t + 8*t**2
x15 = 5 - 8*t**2
forms = {j: ((10-j)*x7**2 + (j-7)*x10**2)/3 for j in [0, 4, 17]}


def conjugate(f):
    return R([sigma(a) for a in f])


def homogeneous(f, n, a, b):
    return sum(f[i]*a**i*b**(n-i) for i in range(n+1))


def projective_residues(p, depth):
    modulus = p**depth
    yield from ((ZZ(i), ZZ(1)) for i in range(modulus))
    yield from ((ZZ(1), ZZ(i)) for i in range(0, modulus, p))


def square_support():
    assert 5*x7**2 - 8*x10**2 + 3*x15**2 == 0
    bad = set(ZZ(2*70).prime_divisors())
    numerator = -5*(1-u)
    denominator = -5+8*u
    for g, j, multiplier in [(q, 0, 10*s-85), (r, 17, 10*s+85)]:
        gc = conjugate(g)
        squared = forms[j] / x7(anchor)**2
        assert g*gc == R(squared) and not squared.roots(QQ)
        assert g[2] and gc[2]
        for coefficient in g:
            for rational in coefficient.list():
                bad.update(rational.denominator().prime_divisors())
        norm = QQ(g.resultant(gc).norm())
        bad.update(norm.numerator().prime_divisors())
        bad.update(norm.denominator().prime_divisors())
        assert homogeneous(g, 2, numerator, denominator) == multiplier*gc
    assert bad == {2, 3, 5, 7}
    assert (10*s-85)*(10*s+85) == -225


def good_prime_twists():
    candidates = {prod(a for a, bit in zip([-1, 2, 3, 5, 7], bits) if bit)
                  for bits in product([0, 1], repeat=5)}
    for p in [17, 101]:
        F = GF(p)
        square_root = F(70).sqrt()
        polys = [f.change_ring(F) for f in forms.values()]
        def local(f, root):
            return [F(a[0])+F(a[1])*root for a in f]
        factors = [(local(f, square_root), local(f, -square_root)) for f in (q, r)]
        for x, y in projective_residues(p, 1):
            x, y = F(x), F(y)
            if any(not homogeneous(f, 4, x, y).is_square() for f in polys):
                continue
            values = [homogeneous(g, 2, x, y) or homogeneous(gc, 2, x, y)
                      for g, gc in factors]
            assert all(values) and prod(values).is_square()
        candidates = {n for n in candidates if legendre_symbol(n, p) == 1}
    assert candidates == {1, -1, 21, -21, 30, -30, 70, -70}


def residue_disks(p, depth):
    primes = K.primes_above(p)
    bounds = {j: min(a.valuation(p) for a in f if a) for j, f in forms.items()}
    h_bounds = [min(a.valuation(P) for a in H if a) for P in primes]
    survivors = []
    for x, y in projective_residues(p, depth):
        possible = True
        for j, poly in forms.items():
            z = homogeneous(poly, 4, x, y)
            if z and z.valuation(p) < bounds[j]+depth:
                k = z.valuation(p)
                if k % 2 or not GF(p)(z/ZZ(p)**k).is_square():
                    possible = False
                    break
        if not possible:
            continue
        z = homogeneous(H, 4, x, y)
        if p == 3:
            # Every representative ±21 or ±30 has odd valuation at both split places.
            if any(z and z.valuation(P) < h_bounds[i]+depth and z.valuation(P) % 2 == 0
                   for i, P in enumerate(primes)):
                continue
        else:
            assert p == 7 and len(primes) == 1
            P = primes[0]
            assert P.ramification_index() == 2 and s.valuation(P) == 1
            if z and z.valuation(P) < h_bounds[0]+2*depth:
                k = z.valuation(P)
                if k % 2 or not P.residue_field()(z/s**k).is_square():
                    continue
        survivors.append((x, y))
    return survivors


def local_square(z, P, p):
    if not z:
        return True
    k = z.valuation(P)
    if k % 2:
        return False
    pi = s if p == 2 else K.uniformizer(P)
    unit = z/pi**k
    if p != 2:
        return P.residue_field()(unit).is_square()
    # O_K=Z[s] and v_P(2)=2. A unit square modulo P^5 is a local square.
    return any((unit-(a+b*s)**2).valuation(P) >= 5
               for a, b in product(range(32), repeat=2))


def elliptic_rank():
    curves = [(-13*s, K(2890)), (26*s, K(270))]
    assert curves[1] == (-2*curves[0][0], curves[0][0]**2-4*curves[0][1])
    groups = [K.selmer_generators(K.ideal(b).prime_factors(), 2, proof=True)
              for a, b in curves]
    assert [len(g) for g in groups] == [6, 6]
    rows = [[], []]
    for place in K.embeddings(AA):
        side = 0 if place(s) < 0 else 1
        a, b = curves[side]
        x = -a/2
        assert place(x) < 0 and place(x*(x*x+a*x+b)) > 0
        rows[1-side].append([int(place(g) < 0) for g in groups[1-side]])
    # Each tuple gives the rational prime, residue of s when split, curve and
    # a local descent element. None denotes the point (0,0), with descent value b.
    witnesses = [
        (2, None, 0, None), (2, None, 1, None),
        (2, None, 0, s+1), (2, None, 1, 337*s+4900),
        (3, 2, 1, None), (3, 2, 1, -s-8),
        (3, 1, 1, None), (3, 1, 1, K(-1)),
        (5, None, 0, None), (5, None, 0, s+70),
        (17, 11, 0, None), (17, 11, 1, K(10)),
        (17, 6, 0, None), (17, 6, 1, K(-10))]
    for p, residue, side, x in witnesses:
        ideals = [P for P in K.primes_above(p)
                  if residue is None or P.residue_field()(s) == residue]
        assert len(ideals) == 1
        P = ideals[0]
        a, b = curves[side]
        if x is None:
            x = b
        else:
            assert local_square(x*(x*x+a*x+b), P, p)
        rows[1-side].append([int(K.hilbert_symbol(x, g, P) < 0) for g in groups[1-side]])
    bounds = [len(g)-matrix(GF(2), m).rank() for g, m in zip(groups, rows)]
    assert bounds == [1, 2]
    print('two-isogeny dimensions at most', bounds, 'rank at most', sum(bounds)-2)


def ramified_logarithm():
    shifted_q, shifted_r = q(u+anchor), r(u+anchor)
    e, d, c, b, a = list(shifted_q*shifted_r)
    assert e == 1
    E = EllipticCurve(K, [0, c, 0, b*d-4*a, a*d*d+b*b-4*a*c])
    t2 = -(shifted_q[2]*shifted_r[0]+shifted_q[0]*shifted_r[2])
    assert E(t2, 0)
    scale = QQ(16)/15
    assert (3*t2+c)/scale**2 == -13*s
    assert (3*t2**2+2*c*t2+b*d-4*a)/scale**4 == 2890
    P = K.primes_above(7)[0]
    assert E.discriminant().valuation(P) == 0 and all(z.valuation(P) >= 0 for z in H if z)
    x0 = d*d/4-c
    minus = E(x0, (-d*x0-2*b)/2)
    point = 28*minus
    X, Y = point[0], point[1]
    displacement = (2*Y+d*X+2*b)/(X*X-4*a)
    assert displacement.valuation(P) == 3
    assert (X*displacement**2-d*displacement-2).valuation(P) == 0
    assert ((X*displacement**2-d*displacement-2)/2-1).valuation(P) > 0
    for parameter, w in [(anchor, QQ(1)), (QQ(1), QQ(8)/5)]:
        assert H(parameter) == w*w and K(w).valuation(P) == 0
    print('surviving 7-adic parameters', [anchor, 1], 'ramified logarithm valuation', 3)


if __name__ == '__main__':
    square_support()
    good_prime_twists()
    assert residue_disks(3, 3) == []
    assert residue_disks(7, 1) == [(1, 1), (5, 1)]
    elliptic_rank()
    ramified_logarithm()
    print('Only constant affine square values at indices 0,4,7,10,15,17.')
