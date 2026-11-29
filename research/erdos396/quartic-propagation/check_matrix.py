"""Exact seed, second-cut identities, and modular quartic-root counts."""
from sympy import primerange

X0 = 40993688820355
C = 70020105129170771310930252
DELTA = 409


def characteristic(value, p):
    residue = pow(value % p, (p-1)//2, p)
    return -1 if residue == p-1 else residue


def direction(p, s, t):
    # Work over F_p. Choose freely whenever one direction coordinate is nonzero.
    if t % p:
        a, b = pow(t, -1, p), 0
    elif s % p:
        a, b = 0, pow(s, -1, p)
    else:
        return
    indices = {r: 0 for r in range(p)}
    for w in range(p):
        aa, bb = (a+s*w) % p, (b-t*w) % p
        assert (aa*t+bb*s) % p == 1
        u, v = 2*aa+s, -2*bb+t
        x = aa*u+DELTA*bb*v
        indices[x % p] += 1
        A, B = aa*aa-DELTA*bb*bb, u*u-DELTA*v*v
        assert (x*x-DELTA-A*B) % p == 0
    H = s*s-DELTA*t*t
    for r, count in indices.items():
        expected = 1 if H % p == 0 else 1+characteristic(H*H+8*H*r+16*DELTA, p)
        assert expected == count


a,b,u,v = -20,1,91097086267501,4554854313375
assert a*v+b*u == 1 and a*u+DELTA*b*v == X0 and X0*X0+23 == 24*C
D,E = 2*(a*a-DELTA*b*b), (u*u-DELTA*v*v)//2
assert D*E == 24*(C-18) and D%24 == 6 and E%24 == 8
primes = list(primerange(5, 110))
for prime in primes:
    for s in range(1, 9):
        for t in range(9):
            direction(prime,s,t)
print('Seed, matrix identities and', len(primes), 'prime-modulus root distributions checked.')
