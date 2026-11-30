"""Exact inherited first-moment and binomial costs for the median critical radius."""
from fractions import Fraction as F
from math import comb
from check_seed_scales import intensity, dickman_lower


width = 19
_, upper = intensity(F(135394,10**6))
ordinary_cost = width*(width-1)*upper
u = 300
s = (66*u)//100-2
# For v >= u the retained count is >= floor(.66 v)-2, so v <= (s+3)/.66.
stretched_loss = width*F(50*(s+3),33)*F(sum(comb(s,j) for j in range(width)),2**s)
assert (s+4)*(s+1) < 2*(s+3)*(s+1-(width-1))
margin = (1-ordinary_cost)/2**width-stretched_loss
assert margin > F(64,10**13)
rho = dickman_lower(u,900,1200)
net = rho*margin
exponent = 0
while 10**exponent*net <= 1:
    exponent += 1
print('342-row normalized loss <',float(ordinary_cost)+1e-14)
print('All stretched primes normalized loss <',float(stretched_loss)*1.00001)
print('Joint margin conditional on smooth parameter > 6.4e-12')
print(f'Unconditional relative proportion > 10^-{exponent}')
