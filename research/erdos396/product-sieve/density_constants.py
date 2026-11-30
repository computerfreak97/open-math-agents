"""Rational checks for the explicit cutoff and the dyadic-box multiplicity."""
from fractions import Fraction as Q
from itertools import product
from math import factorial


def main():
    x=Q(53,1800)
    lower_exp=sum(x**k/factorial(k) for k in range(4))
    assert lower_exp>Q(69,67)
    u_upper=1+2/(lower_exp-1)
    assert 1/(2*u_upper)>Q(1,136)
    a=Q(53,200)
    assert (a-a**3/3)/2>Q(1,8)
    print('lower bound for the width-18 cutoff',float(1/(2*u_upper)))
    for d in range(1,7):
        for h in range(1,4):
            n=sum(abs(sum(v))<=h for v in product(range(-h,h+1),repeat=d))
            assert n*(2*d+1)>=(2*h+1)**d
    print('symmetric input boxes independently counted:',18)

if __name__=='__main__':
    main()
