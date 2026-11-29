"""Replay the one-prime ordinary constants without enumerating endpoints."""
from math import comb
from fractions import Fraction
import mpmath as mp

mp.mp.dps = 60

def central_coefficient(j):
    return mp.mpf(comb(2*j, j))/4**j

def window_constant(w):
    primes = [p for p in range(2,w) if all(p%n for n in range(2,int(p**0.5)+1))]
    duplicates = sum((Fraction(w,p)-1 for p in primes), Fraction(0))
    return w*(mp.mertens+mp.euler-2)/2-mp.mpf(duplicates.numerator)/(2*duplicates.denominator)

for k in range(1,81):
    log_ratio = mp.log1p(mp.mpf(1)/k)
    direct = mp.fsum(mp.mpf(comb(k-1,j))/2**(k-1) *
                     abs(mp.mpf(j)/(k*(k+1))-log_ratio/2) for j in range(k))
    l = k//2
    simplified = central_coefficient(l)*(
        log_ratio/2 if k%2 else log_ratio-mp.mpf(1)/(2*(k+1)))
    assert abs(direct-simplified) < mp.mpf('1e-56')

def f(a):
    # The integrand at zero extends continuously with value 2 log 2.
    eps = mp.mpf('1e-25')
    return eps*2*mp.log(2) + mp.quad(
        lambda s: mp.beta(s,mp.mpf('.5')) - 1/s, [eps,mp.mpf('.001'),a])

absolute = (mp.log(2)+f(mp.mpf('.5'))+f(1)-mp.pi/2+1)/2
assert abs(absolute-mp.mpf('.95287686518403149738977171985891448')) < mp.mpf('1e-34')
assert abs(window_constant(19)-mp.mpf('-20.85926630900971')) < mp.mpf('1e-14')
print('single-row mean signed discrepancy:', mp.nstr(mp.euler/2-1,30))
print('single-row mean absolute discrepancy:', mp.nstr(absolute,30))
print('width-19 second-order constant:', mp.nstr(window_constant(19),30))
