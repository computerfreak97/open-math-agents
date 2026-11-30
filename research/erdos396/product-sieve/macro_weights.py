"""Exact bounds for the eighteen-site Brun--Hooley weight blocks."""
from fractions import Fraction as Q
from math import comb, factorial
from sparse_checks import log_bounds

rho=Q(31,25)
depth0=14
period=8
lam=18*log_bounds(rho)[1]
cost=rho/(rho-1)*(depth0+2/(rho**period-1))
last=30
def term(depth):
    return lam**depth/factorial(depth)
err=period*rho**18*(sum(term(j) for j in range(depth0,last,2))
                      +term(last)/(1-lam**2/((last+1)*(last+2))))
assert err < Q(801,1000)
assert cost < Q(7459,100)
assert cost*Q(2,299) < Q(499,1000)
for marks in range(101):
    for depth in range(2,45,2):
        u=sum((-1)**j*comb(marks,j) for j in range(min(depth,marks)+1))
        assert 0 <= u-int(marks==0) <= comb(marks,depth)
print('block mass upper, cost, supported endpoint exponent:',float(err),float(cost),float(cost*Q(2,299)))
print('pointwise block envelope tests',101*22)
