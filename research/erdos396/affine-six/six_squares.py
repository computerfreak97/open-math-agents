"""Exact split 2-descent and residue disks for three six-square problems.

Run with `sage -python six_squares.py` (tested on SageMath 9.5).
"""
from itertools import combinations
from math import gcd, prod

from sage.all import GF, QQ, ZZ, HyperellipticCurve, PolynomialRing, matrix


CASES = [
    ([0, 1, 5, 12, 13, 15], 17),
    ([0, 1, 3, 10, 14, 15], 17),
    ([0, 1, 4, 12, 14, 17], 19),
]


def span(vectors):
    basis = {}
    for value in vectors:
        while value:
            top = value.bit_length() - 1
            if top not in basis:
                basis[top] = value
                break
            value ^= basis[top]
    return basis


def remainder(value, basis):
    for index in sorted(basis, reverse=True):
        if (value >> index) & 1:
            value ^= basis[index]
    return value


def squareclass(value, prime):
    value = QQ(value)
    assert value
    if prime == 0:
        return int(value < 0)
    valuation = int(value.valuation(prime))
    unit = value / ZZ(prime) ** valuation
    if prime == 2:
        residue = int(unit.numerator() * unit.denominator().inverse_mod(8) % 8)
        return (valuation % 2) | {1: 0, 3: 6, 5: 4, 7: 2}[residue]
    return (valuation % 2) | (2 * int(not GF(prime)(unit).is_square()))


def rank_certificate(roots):
    differences = [ZZ(abs(a-b)) for a, b in combinations(roots, 2)]
    primes = sorted({2, *(p for v in differences for p in v.prime_divisors())})
    generators = [-1, *primes]
    columns = [(i, a) for i in range(4) for a in generators]
    constraints = []
    local = []
    for p in [0, *primes]:
        bits = 1 if p == 0 else 3 if p == 2 else 2
        target = 2 if p == 0 else 6 if p == 2 else 4

        def pack(values):
            return sum(squareclass(v, p) << (i*bits) for i, v in enumerate(values))

        images = [pack([prod(t-e for e in roots if e != t) if t == r else t-r
                        for r in roots]) for t in roots]

        def try_point(x):
            values = [x-r for r in roots]
            if all(values) and squareclass(prod(values), p) == 0:
                images.append(pack(values))

        if p == 0:
            for a, b in zip(roots, roots[1:]):
                try_point(QQ(a+b)/2)
        else:
            bound = max(int(v.valuation(p)) for v in differences) + 4
            for depth in range(bound+1):
                if len(span(images)) == target:
                    break
                for t in roots:
                    for unit in range(1, p):
                        try_point(t + unit*p**depth)
                        try_point(t - unit*p**depth)
        basis = span(images)
        assert len(basis) == target
        local.append((int(p), target))
        residues = [remainder((squareclass(a, p) << (i*bits)) ^
                              (squareclass(a, p) << (4*bits)), basis)
                    for i, a in columns]
        for bit in range(5*bits):
            constraints.append(sum(((v >> bit) & 1) << i for i, v in enumerate(residues)))
    gram = matrix(GF(2), [[(row >> i) & 1 for i in range(len(columns))]
                          for row in constraints])
    dimension = len(columns) - gram.rank()
    print('local Kummer dimensions', local, 'global dimension', dimension)
    assert dimension == 5


def verify(indices, p):
    print('indices', indices, 'mask', sum(1 << j for j in indices))
    values = [ZZ(j - indices[0]) for j in indices[1:]]
    scale = prod(values)
    branch = [scale // j for j in values]
    raw = [branch[0]-b for b in branch]
    z = prod(q**(e//2) for q, e in ZZ(gcd(*raw)).factor())
    roots = sorted(ZZ(v//z**2) for v in raw)
    rank_certificate(roots)
    squares = {i*i % p for i in range(1, p)}
    possible = [t for t in range(p)
                if len({(t+j) % p in squares for j in indices if (t+j) % p}) <= 1]
    assert possible == []
    R = PolynomialRing(QQ, 'x')
    x = R.gen()
    f = prod(x-e for e in roots)
    x0 = QQ(branch[0])/z**2
    y0 = QQ(f(x0)).sqrt()
    F = GF(p)
    assert F(y0) and F(f.discriminant())
    rational_jacobian = HyperellipticCurve(f).jacobian()(QQ)
    point = rational_jacobian([x-x0, R(y0)])
    fp = f.change_ring(F)
    local_jacobian = HyperellipticCurve(fp).jacobian()(F)
    dp = 2 * local_jacobian([fp.parent().gen()-F(x0), fp.parent()(F(y0))])
    order = 1
    current = dp
    while current:
        current += dp
        order += 1
    assert order % p
    a, b = roots[:2]
    torsion = rational_jacobian([(x-a)*(x-b), R(0)])
    translated = (2*order)*point + torsion
    u, v = translated[0], translated[1]
    assert all(QQ(c).valuation(p) >= 0 for c in list(u) + list(v))
    assert all(c.valuation(p) >= 1 for c in (u-(x-a)*(x-b)))
    first = v(a) / f.derivative()(a)
    second = v(b) / f.derivative()(b)
    logs = [first+second, a*first+b*second]
    assert min(z.valuation(p) for z in logs) == 1
    U, V = [F(z/p) for z in logs]
    value = V-U*F(x0)
    assert value

    def coefficients_mod_p2(poly):
        return [int(c.numerator()*c.denominator().inverse_mod(p*p) % (p*p)) for c in poly]

    print('quintic roots', roots, 'point', (x0, y0), 'prime', p, 'order', order)
    print('Mumford u,v modulo p^2', coefficients_mod_p2(u), coefficients_mod_p2(v))
    print('formal logarithm mod p', (U, V), 'differential value', value)


if __name__ == '__main__':
    for indices, prime in CASES:
        verify(indices, prime)
