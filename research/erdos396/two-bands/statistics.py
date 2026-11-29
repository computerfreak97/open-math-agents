"""Enclose the displayed two-moment probabilities using rational arithmetic."""
from fractions import Fraction as F
from math import comb
from verify import intensity,log_bounds

w=19
b=F(23,45)
L_lo,L_hi=log_bounds(2*b)
first_lo,first_hi=intensity(F(1,2))
mean_lo=first_lo+w*L_lo
mean_hi=first_hi+w*L_hi
# For u>=1/2, -log(2(1-u)) >= 2(u-1/2).
I_lo=L_lo**2+(b-F(1,2))**2/b
var_hi=mean_hi-w*I_lo
cantelli_hi=var_hi/(var_hi+mean_lo**2)
assert cantelli_hi<F(13229,100000)
print("Total mean",float(mean_lo),"Cantelli upper bound",float(cantelli_hi))

b=F(17,33)
L_lo,L_hi=log_bounds(2*b)
bad=w*L_lo-comb(w,2)*L_hi**2
assert bad>F(4148,10000)
print("Upper-band obstruction, first minus second moment",float(bad))
