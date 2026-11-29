"""Effective odd multiples and phase denominators for all seed triples and branches."""
from collections import Counter
from fractions import Fraction
from itertools import combinations
from math import isqrt
from pathlib import Path
from runpy import run_path

HERE=Path(__file__).resolve().parent
CURVES=run_path(str(HERE/'check_curves.py'))
SEED_PRIMES=run_path(str(HERE.parent/'prescribed-pair'/'check_pair.py'))['PRIMES']


def outside_seed(n):
    for p in SEED_PRIMES:
        while n%p==0:
            n//=p
    return n


def rational_sqrt(value):
    if value<0:return None
    v=Fraction(isqrt(value.numerator),isqrt(value.denominator))
    return v if v*v==value else None


def first_certificates(sites):
    ns,roots,A,B,z=CURVES['curve'](*sites)
    initial=(Fraction(0),Fraction(z))
    results=[None]*3
    for multiple in range(3,26,2):
        point=CURVES['mul'](multiple,initial,A,B)
        if not point or point[0]<=0:continue
        slope=point[0]/z
        values=[rational_sqrt(1+slope*x) for x in (0,*ns)]
        assert all(v is not None for v in values)
        additional=[j for j in range(19) if j not in sites and
                    rational_sqrt(1+slope*(j-sites[0])) is not None]
        if additional:continue
        for k in range(3):
            if results[k]:continue
            bits=[outside_seed(((values[k]+sign*values[l])**2/slope).denominator).bit_length()
                  for l in range(3) for sign in (-1,1) if l!=k or sign!=-1]
            if min(bits)>=240:
                results[k]=(multiple,min(bits))
        if all(results):return results
    raise ArithmeticError(sites)


if __name__=='__main__':
    counts=Counter()
    least=10**9
    for sites in combinations(range(19),3):
        for multiple,bits in first_certificates(sites):
            counts[multiple]+=1
            least=min(least,bits)
    assert sum(counts.values())==2907
    print('triple and designated site:',sum(counts.values()),'odd multiples',sorted(counts.items()),
          'minimum certificate bit length',least)
