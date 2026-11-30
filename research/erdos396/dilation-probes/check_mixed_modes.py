"""Check the exact resonance criterion in finite three-base moment expansions."""
from fractions import Fraction
from itertools import product
from math import lcm


def signed_frequencies(p, first, last, coeff):
    return {Fraction(h*a,p**level) for a in coeff for h in (-2,-1,1,2)
            for level in range(first,last+1)}


def sums_within_base(p, first, last, coeff):
    modes = signed_frequencies(p, first, last, coeff)
    return sorted({x+y for x in modes for y in modes})


bases = [2,3,5]
modes = [sums_within_base(p,b,b+1,(1,2)) for p,b in zip(bases,(6,4,3))]
tested = 0
for point in product(*modes):
    common = lcm(*(component.denominator for component in point))
    numerator = sum(component.numerator*(common//component.denominator)
                    for component in point)
    assert (numerator == 0) == all(component == 0 for component in point)
    tested += 1
print(f'{tested} three-base grouped frequencies; only the componentwise zero survives')
