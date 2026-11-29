"""Replay every quadratic identity, signed class, and lower bound using rationals."""
from collections import Counter
from fractions import Fraction as F
from functools import cache
from math import gcd, isqrt
from pathlib import Path
from runpy import run_path

here = Path(__file__).resolve().parent
prior = run_path(str(here.parent/'fixed-shift'/'check.py'))
log_bounds = cache(prior['log_bounds'])


@cache
def shell_cost(beta):
    # The last geometric tail is at most 2^-149.
    total = F(1,2**149)
    for h in range(3,150):
        lower = F(2,h+2)
        upper = min(beta,F(2,h+1))
        if upper>lower:
            total += log_bounds(upper/lower)[1]/2**h
    return total


@cache
def signed_loss(modulus,divisor,positive):
    units = [u for u in range(modulus) if gcd(u,modulus)==1]
    def fails(u):
        z = (divisor*u)**2 % modulus
        return not (2*z>modulus or (2*z==modulus and positive) or (z==0 and not positive))
    return F(sum(fails(u)for u in units),len(units))


def profiles(shape):
    d,e,modulus,a,b,c,x = shape
    assert 0<a<b<c and b*b-a*a==modulus*d and c*c-a*a==modulus*e
    assert (x*x-a*a)%modulus==0 and 0<=x<modulus
    signs = [s for r in (a,b,c) for s in (r,-r)]
    costs = [signed_loss(modulus,gcd(x-s,modulus),s>0) for s in signs]
    return sum(costs)-max(costs)


def verify():
    rows = [tuple(map(int,line.split())) for line in (here/'shapes.tsv').read_text().splitlines()]
    assert Counter((r[0],r[1])for r in rows)==Counter((d,e)for e in range(2,19)for d in range(1,e))
    rho = prior['integer_dickman_lower'](6)
    cutoffs = [(F(1,4),'5.9e-7'),(F(13,50),'3.6e-7'),(F(27,100),'1.3e-7'),(F(11,40),'1.9e-8')]
    best = [F(1)]*len(cutoffs)
    words = 0
    for shape in rows:
        d,e,modulus,a,b,c,x = shape
        remaining_loss = profiles(shape)
        assert remaining_loss <= 1
        for first in range(19-e):
            words += 1
            discriminants = [a*a+modulus*(offset-first) for offset in range(19) if offset-first not in (0,d,e)]
            assert all(discriminants)
            other = 16 + sum(q>0 and isqrt(q)**2==q for q in discriminants)
            for index,(cutoff,_) in enumerate(cutoffs):
                margin = (1-5*shell_cost(F(1,2))-remaining_loss*log_bounds(F(2))[1]
                          -F(13,2**12)-other*shell_cost(cutoff))
                best[index] = min(best[index],rho*margin)
    assert words==969
    for (cutoff,claim),value in zip(cutoffs,best):
        print('cutoff in endpoint',cutoff/2,'relative lower density',float(value))
        assert value>F(claim)


if __name__=='__main__':
    verify()
