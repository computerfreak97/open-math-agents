"""Exclude an additional multiplicatively dependent level at the 15 Salofe centers."""
from math import isqrt
c=70020105129170771310930252
cases=0
for center in range(2,17):
    a=c-center
    for offset in range(19):
        b=abs(center-offset)
        if b<=2:
            continue
        product=(a*a-4)*(b*b-4)
        assert isqrt(product)**2 < product
        cases+=1
assert cases==210
print(cases,"outside levels have a different real quadratic field")
