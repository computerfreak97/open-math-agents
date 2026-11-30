"""Outward rational margins for the nineteen changing seed multiples."""
from fractions import Fraction as F
from math import comb
from pathlib import Path


def log_bounds(z):
    h = (z-1)/(z+1)
    lo = 2*sum(h**(2*i+1)/(2*i+1) for i in range(18))
    return lo, lo+2*h**37/(37*(1-h*h))


def intensity(cut):
    lo, hi = F(0), F(0)
    for s in range(1,115):
        ratio = min(cut,F(1,s+1))*(s+2)
        if ratio>1:
            a,b = log_bounds(ratio)
            lo += a/2**s
            hi += b/2**s
    return lo, hi+F(1,2**114)


def dickman_lower(u, mesh=900, places=400):
    unit = 10**places
    rows = [unit]*(mesh+1)
    subtotal = (mesh-1)*unit
    for j in range(mesh+1, u*mesh+1):
        bottom = subtotal//(j-1)
        rows.append(bottom)
        subtotal += bottom-rows[j-mesh+1]
    return F(rows[-1],unit)


def floor_fraction(x, places):
    return F((x*10**places).__floor__(),10**places)


if __name__ == '__main__':
    u=96
    s=u-1
    loss=F(19*(s+2)*sum(comb(s,j) for j in range(19)),2**s)
    print('Full stretched demand conditional loss <',float(loss)+1e-15)
    _,t=intensity(F(1527,10000)); mu=342*t
    cubic=lambda z: (12-12*z+5*z*z-z**3)/12
    allcenters=cubic(mu)-loss
    _,t=intensity(F(59,1000))
    priority=F(58138,10**8)-324*t-loss
    rho=dickman_lower(u)
    assert allcenters>F(38,10**5) and priority>F(13,10**6)
    print('Every center .1527 conditional success >',floor_fraction(allcenters,8))
    print('Chosen .2615 and others .059 conditional success >',floor_fraction(priority,8))
    print('Dickman(96) lower bound >',float(rho)*.99999)
    for margin in (allcenters,priority):
        power=0
        while margin*rho*10**power <= 1:
            power+=1
        print('Corresponding ordinary relative density exceeds 10^',-power)
