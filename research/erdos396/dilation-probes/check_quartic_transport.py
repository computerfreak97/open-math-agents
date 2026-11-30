"""Check the small-base cost and the exact old-prime valuation identity."""
from fractions import Fraction as F
from math import factorial, log2, ceil, prod


def valuation(n, p):
    v = 0
    while n % p == 0:
        n //= p
        v += 1
    return v


tested = 0
for w in (19,20,25,40,67,100):
    for p in (2,3,5,7,11,13,17,19,23,31,43,67):
        a = w+13
        old = prod(range(a-w+1,a+1))
        v = valuation(old,p)
        if v == 0:
            continue
        exponent = 5*v
        new = 3+p**exponent*(2*p+1)
        assert new >= w
        actual = sum(valuation(new-j,p) for j in range(w))
        expected = exponent+valuation(factorial(3)*factorial(w-4),p)
        assert actual == expected <= 6*v
        tested += 1

# The quartic critical values t=0 and t^2=221 never give an integer row.
assert F(221**2-20**2,8*20**2).denominator > 1
assert F(-1,8).denominator > 1
# For w>=19, K>=log2(w)/2, so 16w/(K*2^K) <=32/2^20.
assert F(32,2**20) < F(31,10**6)
for w in list(range(19,5000))+[10**j for j in range(4,91)]:
    k = ceil(log2(w)-log2(log2(w))+20)
    assert k >= log2(w)/2
    assert F(16*w, k*2**k) <= F(32,2**20)
print(f'{tested} exact source valuations across six widths')
print('Two critical values of the triangular quartic are nonintegral')
print('Uniform additional small-prime loss bound < 0.000031')
