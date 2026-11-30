"""Directed checks of the upper-band loss and exact mixed-root collisions."""

from fractions import Fraction as F
from math import comb


def weak(length,power):
    return F(sum(comb(length,h) for h in range(min(length+1,power))), 2**length)


def bands():
    cases=0
    for a in range(1,9):
        for A in range(10,48):
            for j in range(A,2*A+1):
                # On 1/2 <= x <= 1 in band floor(A/x)=j,
                # the largest tested inverse power always has a large increment.
                lower=max(F(1,2),F(A,j+1))
                upper=min(F(1),F(A,j))
                if upper < lower:
                    continue
                assert A-1-(j-4)*upper >= 4*upper-1
                assert 4*lower-1 >= 1
                # Going from j-1 to j-4 digits loses a factor of at most 8.
                assert weak(j-4,a) <= 8*weak(j-1,a)
                cases+=1
    print(cases,"reciprocal bands and truncated carry tails")


def collisions():
    cases=0
    for multiplier in (30,210,2310,30030):
        for w in range(2,13):
            for i in range(w):
                for old in range(w):
                    for new in range(w):
                        determinant=multiplier*old+i-new
                        assert (determinant==0)==(old==0 and new==i)
                        for p in (17,19,23,31,43):
                            if multiplier%p:
                                expected=(new-i)*pow(multiplier,-1,p)%p
                                assert (old%p==expected)==(determinant%p==0)
                                cases+=1
    print(cases,"mixed-root determinant checks")


if __name__=="__main__":
    bands()
    collisions()
