from fractions import Fraction as Q
from functools import cache
from math import ceil
@cache
def upper_log(r):
    t=(r-1)/(r+1)
    v=2*sum(t**(2*j+1)/(2*j+1)for j in range(25))+2*t**51/(51*(1-t*t))
    return Q(ceil(v*10**23),10**23)
def S(c):
    total=Q(2,2**109)
    for h in range(2,110):
        lo=Q(2,h+1);hi=min(c,Q(2,h))
        if hi>lo:total+=Q(2,2**h)*upper_log(hi/lo)
    return total
h=upper_log(Q(3,2));k=upper_log(Q(4,3))
three=1-6*S(Q(1,2))-Q(5,6)*(h+k/2)
print("three",float(three))
for power in ['.1','.125','.15','.16','.17','.18','.19','.20']:
    # At an extra label the j=2 linear cut (affine or quadratic norm) is also free.
    beta=2*Q(power)
    lower=three-17*S(beta)
    print(power,float(lower))
four=three-S(Q(4,5))
print('three full and fourth through 4/5',float(four))
print('same and nineteen through 1/8',float(four-16*S(Q(1,4))))
assert three>Q('.2550')
for power,lower in [('.10','.2491'),('.125','.2265'),('.15','.1651'),('.18','.0274')]:
    assert three-17*S(2*Q(power))>Q(lower)
assert four-16*S(Q(1,4))>Q('.0172')
