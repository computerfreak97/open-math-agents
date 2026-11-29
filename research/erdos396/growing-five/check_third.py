"""Finite replays of the one- and two-prime formulas in ThirdDigit.md."""

from sympy import primerange


def binomial_valuation(n, p):
    out, power = 0, p
    while power <= 2*n:
        out += (2*n)//power - 2*(n//power)
        power *= p
    return out


if __name__ == '__main__':
    primes = list(primerange(11, 1250))
    cases = pairs = near = 0
    for p in primes:
        for q in range(1, 4*p):
            x = 1 + p*q
            if x % 24 != 11:
                continue
            n = (x*x+71)//24
            if p**4 <= 2*n:
                continue
            assert (n-3) % p == 0 and (n-3) % (p*p) != 0
            assert binomial_valuation(n, p) == int(q*q % (24*p) >= 12*p)
            cases += 1
        for l in primes:
            if l <= p:
                continue
            x = 1 + 2*p*l
            if x % 24 != 11:
                continue
            n = (x*x+71)//24
            if p**4 <= 2*n:
                continue
            d = l - p
            for r in (p,l):
                assert binomial_valuation(n, r) == int(d*d % (6*r) < 3*r)
            near += d*d < 3*p
            pairs += 1
    print(cases, 'one-prime cases;', pairs, 'two-prime pairs;', near, 'close pairs')
