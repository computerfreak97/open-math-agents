"""Exact binomial/degree budget for the example with 19 rows, 90% cofactor height."""
from fractions import Fraction
from itertools import count
from math import comb


def failure(k, need):
    return Fraction(sum(comb(k,j)*4**(k-j) for j in range(need)),5**k)


def example(width, power, delta, error, smoothness=2):
    v0 = (1/(1-delta)).__floor__()
    assert delta+Fraction(1,v0+1)<1
    need=power*v0
    for k in count(5*need+1):
        # P[Bin(k+1,1/5)<need]/P[Bin(k,1/5)<need]
        # is at most (4/5)(k+1)/(k-need+2).
        assert 4*(k+2)<5*(k-need+2)
        j = max(smoothness,4*k*k+4)+1
        t = failure(k,need)
        loss = 30*delta/(1-delta)*(2*width*t + 8*width*(j+1)**width*(k+1)*t)
        if loss < error/2:
            print("width, power, delta, allowed loss:", width,power,delta,error)
            print("multiplicity limit, required cuts, chosen K, J:",v0,need,k,j)
            # Ceiling in billionths is an outward rational bound.
            print("sieve loss <= ", (loss*10**9).__ceil__(),"/ 10^9",sep="")
            return


if __name__ == "__main__":
    example(19,1,Fraction(9,10),Fraction(1,100))
    example(19,2,Fraction(3,4),Fraction(1,1000))
