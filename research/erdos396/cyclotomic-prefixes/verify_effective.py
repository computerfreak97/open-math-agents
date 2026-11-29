"""Check finite sign certificates and give effective thresholds in the multiplier H."""
from fractions import Fraction
from itertools import count
from math import comb
import sys

from sage.all import PolynomialRing, ZZ, moebius


def verify(order, surplus=1):
    assert order>1 and order%2 and moebius(order)
    ring=PolynomialRing(ZZ,'Y')
    variable=ring.gen()
    cyclotomic=ring.cyclotomic_polynomial(order)
    degree=int(cyclotomic.degree())
    quotient,remainder=(variable**order-1).quo_rem(cyclotomic)
    assert not remainder

    # coefficients[k,i] is the coefficient of Y^(degree−1) in the ith
    # cyclotomic digit of quotient^k, starting at digit zero.
    power=ring.one()
    coefficients={}
    negative=[]
    candidates=[]
    need=surplus*degree
    for m in count(1):
        power*=quotient
        polynomial=power
        i=0
        while polynomial:
            polynomial,digit=polynomial.quo_rem(cyclotomic)
            if digit[degree-1]:
                coefficients[m,i]=int(digit[degree-1])
            i+=1
        leading=coefficients.get((m,0),0)
        if leading>=0:
            continue
        weight=sum(abs(coefficients.get((k,m-k),0)) for k in range(1,m))
        threshold=max(2*m,m*(2+weight//abs(leading)))
        negative.append((m,threshold))
        if len(negative)<=need:
            continue
        denominator=sum(k+1 for k,_ in negative)-surplus
        saving=Fraction(len(negative)-need,denominator)
        if saving*(m+1)>=1:
            break
        candidates.append((saving,len(negative)))

    saving,number=max(candidates)
    selected=negative[:number]
    bound=max(threshold for _,threshold in selected)
    assert all((m+1)*saving<1 for m,_ in selected)
    assert sum(1-(m+1)*saving for m,_ in selected)==surplus*(degree-saving)
    for m,_ in selected:
        value=sum(coefficients.get((k,m-k),0)*comb(bound,k) for k in range(1,m+1))
        assert value<0
    print(f'order {order}, H >= {bound}, {number} negative digits, '
          f'prime-power exponent > {degree-saving}',flush=True)


if __name__=='__main__':
    if len(sys.argv)<2:
        raise SystemExit('supply one or more odd squarefree orders greater than one')
    for argument in sys.argv[1:]:
        verify(int(argument))
