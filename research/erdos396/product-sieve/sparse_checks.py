"""Check the isolated digit Fourier support and rigorous bounds for the mean."""
from fractions import Fraction
from math import gcd
from cmath import exp, pi
from itertools import product


def cyclic_logarithms(p):
    order = p * (p - 1)
    for g in range(2, p * p):
        if gcd(g, p) != 1:
            continue
        logs = {}
        u = 1
        while u not in logs:
            logs[u] = len(logs)
            u = u * g % (p * p)
        if len(logs) == order:
            return logs
    raise ValueError(p)


def check_cosets():
    tested = 0
    for p in [5, 7, 11, 13, 17, 19, 23]:
        logs = cyclic_logarithms(p)
        order = p * (p - 1)
        roots = [exp(2j * pi * k / (p * p)) for k in range(p * p)]
        chars = [exp(2j * pi * n / order) for n in range(order)]
        for A, delta, k in product([2, 7], [-8, -3, 2, 7], [-2, 1, 3]):
            if A * delta * k % p == 0:
                continue
            lifts = [u for u in logs if (A * u - delta) % p == 0]
            for n in range(order):
                full = sum(roots[(k * (18 + A * u)) % (p * p)] *
                           chars[-n * logs[u] % order] for u in lifts)
                in_coset = (n * logs[1+p] - (p-1) * k * delta) % order == 0
                assert abs(abs(full) - (p if in_coset else 0)) < 1e-10
                tested += 1
    print('multiplicative Fourier coefficients checked', tested)


def log_bounds(x):
    """Use the positive atanh series and its geometric tail."""
    t = (x - 1) / (x + 1)
    assert 0 <= t < 1
    low = 2 * sum(t ** (2*k+1) / (2*k+1) for k in range(20))
    tail = 2*t**41/(41*(1-t*t))
    return low, low + tail


def constants():
    Q = Fraction
    # The uncomputed log(1+1/h) is below 1/h for h>=65.
    e4 = sum(Q(1, 2**(h-1)) * log_bounds(Q(h+1, h))[1] for h in range(4, 65)) + Q(1,65*2**63)
    upper = lambda u: e4 + log_bounds(4*u)[1] / 4
    at257 = 1-18*upper(Q(257,1000))
    at_third = upper(Q(1,3))
    two = 1-6*at_third
    global27 = 1-Q(18,28)*(at_third+log_bounds(Q(3,2))[1]+1)
    assert at257 > Q(1411,100000) and two > Q(2812,10000) and global27 > Q(194,10000)
    assert 1-18*upper(Q(25780739317,10**11)) > 0
    # The unpowered 128-input estimate also pays the finitely truncated tails.
    log200up = 8 * log_bounds(Q(2))[1]  # 200 < 2^8
    log25600up = 15 * log_bounds(Q(2))[1]
    trim = 18 * Q(1,2**23) * log25600up + 128 * Q(1,2**24) * log200up + 146*Q(1,2**49)
    assert at257-trim > Q(14,1000)
    print('lower proportions at .257, two at cube root, twenty-seven global:',
          *(format(float(v), '.12f') for v in (at257,two,global27)))
    print('finite 128-factor .257 lower margin:', format(float(at257-trim), '.12f'))


if __name__ == '__main__':
    check_cosets()
    constants()
