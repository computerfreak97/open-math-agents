"""Replay the fixed-width sextic probabilities in the joint upper theorem."""
from decimal import Decimal as D, getcontext
from fractions import Fraction as F
from math import comb
getcontext().prec=100
def dec(x):return D(x.numerator)/D(x.denominator)
a,b=F(4,25),F(41,250)
assert 36*b<6 and 3*b<1-6*b+3*a
prob=F(6,32)
lower=1-6*prob+15*prob**2-20*prob**3
assert lower==F(277,1024)
population=dec(lower)*(dec(b/a).ln()/12)**6
for r,B,claimed in [(15,F(9,100),"6.9e-19"),(18,F(2,25),"6.4e-22"),(30,F(1,40),"1.29e-71")]:
    upper=F(sum(comb(30,h) for h in range(r,31)),2**30)
    beta=dec(B)
    c=6*D(2).ln()
    lost=132*beta/c*(-c/beta).exp()
    margin=population*dec(upper)**6-lost
    print("copies",r+2,"all-low exponent",B/6,"tail",lost,"ordinary fraction",margin)
    assert margin>D(claimed)
