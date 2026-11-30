"""Replay exact binary-cycle translations and complementary orbit checks, using standard Python."""
from functools import lru_cache
from math import gcd, isqrt


@lru_cache(maxsize=None)
def phi_value(n):
    value = 2**n - 1
    for d in range(1, n):
        if n % d == 0:
            value //= phi_value(d)
    return value


def smallest_primitive(n):
    value = phi_value(n)
    for p in range(5, min(value + 1, 300000)):
        if value % p == 0 and all(p % i for i in range(2, isqrt(p)+1)) and all(pow(2, d, p) != 1 for d in range(1, n)):
            return p
    return None


def single_cycle(n, prime, h, numerator, denominator):
    t = 2*n*3**h
    power = 2**t
    assert (power-1) % denominator == 0
    a = numerator
    shift = 0
    for j in range(t):
        digit = a % 2
        shift += digit << j
        a = (a + digit*denominator)//2
        assert 0 < a < denominator
    assert a == numerator
    assert denominator*shift == numerator*(power-1)
    assert shift % prime and power % prime == 1
    r = 3 % prime
    hit = (-r*pow(shift, -1, prime)) % prime
    assert 0 <= hit < prime and (r + hit*shift) % prime == 0


def complement_cycle(t, denominator, numerator):
    a = numerator
    word = []
    for _ in range(2*t):
        word.append(a)
        a = (a + (a % 2)*denominator)//2
    assert a == numerator
    assert all(word[i+t] == denominator-word[i] for i in range(t))
    odd = [i for i, z in enumerate(word) if z % 2]
    gaps = [v-u for u,v in zip(odd, odd[1:]+[odd[0]+2*t])]
    assert len(gaps)==t and sum(gaps)==2*t and any(g%2==0 for g in gaps)


if __name__ == '__main__':
    translations = complements = 0
    for n in range(3, 45):
        prime = smallest_primitive(n)
        if prime is None:
            continue
        for h in range(4):
            denominator = phi_value(n)*3**h
            for a in [1,3,7]:
                if a < denominator and gcd(a,denominator)==1:
                    single_cycle(n,prime,h,a,denominator)
                    translations += 1
    for d in range(1,18,2):
        for h in range(4):
            denominator = phi_value(2*d)*3**h
            for a in [1,3,7]:
                if a < denominator and gcd(a,denominator)==1:
                    complement_cycle(d*3**h,denominator,a)
                    complements += 1
    print('translated binary cycles',translations,'complementary binary cycles',complements)
