"""Replay the local alternatives and the actual upward coefficients."""
from math import gcd, prod


SMALL = (2, 3, 5, 7, 11, 13, 17)


def v(n, p):
    assert n
    e = 0
    while n % p == 0:
        e += 1
        n //= p
    return e


def check_local():
    tested = 0
    for w in range(1, 19):
        for C in range(w+1, w+101):
            for sign in (-1,1):
                for p in SMALL:
                    if not any((C+sign*d) % p == 0 for d in range(1,w+1)):
                        continue
                    s = v(C,p)
                    rigid = (-sign*C) % (p**(s+1)) <= w
                    # The infinite-valuation center has the vector v_p(d).
                    old = [v(C+sign*d,p) for d in range(1,w+1)]
                    at_zero = [v(d,p) for d in range(1,w+1)]
                    assert rigid == (old != at_zero)
                    if rigid:
                        d = (-sign*C) % (p**(s+1))
                        assert 1 <= d <= w and old[d-1] > s and v(d,p) == s
                    tested += 1
    print('local alternatives over both directions:',tested)


def actual():
    c = 70020105129170771310930252
    P = prod(c-i for i in range(18))
    assert gcd(P,c+1) == 17 and gcd(P,c-18) == 6
    for C,sign,expected in [(c+1,-1,[1,17]),(c-18,1,[6])]:
        rigid = [p for p in SMALL if (-sign*C) % (p**(v(C,p)+1)) <= 18]
        valid = [d for d in range(1,19) if all(v(d,p) == v(C,p) for p in rigid)]
        assert valid == expected
        print('old rows C %+d*d: rigid through 18, eligible distances' % sign,rigid,valid)
    assert (c+1) % 289 == 68 and (c+1) % 8 == 5 and (c+1) % 9 == 4
    assert 5 not in {n*n % 8 for n in range(8)}
    assert 4 not in {n**3 % 9 for n in range(9)}
    for n in range(1,19):
        if n in (1,17):
            continue
        for l in (2,3,5,7):
            if all(v(n,p)%l == 0 for p in SMALL):
                assert (l,n) in [(2,4),(2,9),(2,16),(3,8)]
    # Two explicit nontrivial exponent blocks check the factorization schema.
    m1,m17 = 5,7
    E = next(e for e in range(2,100) if e % m1 == 0 and e % m17 == 1)
    for z in range(1,12):
        n = 17**E*z**(m1*m17)
        assert n-1 == (17**(E//m1)*z**m17)**m1-1
        assert n-17 == 17*((17**((E-1)//m17)*z**m1)**m17-1)
        assert v(n-17,17) == v(c-16,17) == 1
    print('upward local residues (mod 289,8,9):',68,5,4)


if __name__ == '__main__':
    check_local()
    actual()
