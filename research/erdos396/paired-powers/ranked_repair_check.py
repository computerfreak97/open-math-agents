"""Outward integer quadrature for one complete position and eighteen ranked repairs."""
from fractions import Fraction as F
from math import ceil
import numpy as np
from eighth import lo, hi, prior


def table(m, scale):
    # For R on a 1/m grid: 1 minus lower bounds on zero and one prime >1/R.
    assert prior.mesh % m == 0
    length = 16*m+1
    step = prior.mesh//m
    rho = np.array([lo[k*step]*scale//prior.unit for k in range(length)], dtype=np.int64)
    weights = np.array([scale//(j+1) if j>=m else 0 for j in range(length)],dtype=np.int64)
    # Each product is nonnegative; this bound prevents finite-width overflow.
    assert scale*sum(map(int,weights)) < 2**63
    convolution = np.convolve(rho,weights)[:length] - rho[0]*weights
    # The right endpoint contributes no cell to the integral ending at k/m.
    for k in (0, m, m+1, 2*m-1, 3*m, length-1):
        assert int(convolution[k]) == sum(int(rho[k-j])*int(weights[j]) for j in range(m,k))
    return [max(0,scale-int(r)-int(c)//scale) for r,c in zip(rho,convolution)]


def main():
    scale, m, rad = 10**8, 24000, 2500
    rank = table(rad,scale)
    # Integral in s of 1_(all <=1/2) with a selected atom, plus harmonic upper sum.
    count = [0]*(m//2+1)
    harmonic = [0]*(m//2+1)
    for j in range(1,m//2):
        arg_index = ceil(F((2*m-2*j)*prior.mesh,m))
        density = lo[arg_index]*scale//prior.unit
        count[j+1] = count[j] + density//(j+1)
        harmonic[j+1] = harmonic[j] + (scale+j-1)//j
    def anchor_charge(cap):
        saving=F(0)
        for k in range(2,21):
            start=max((m+k)//(k+1),(10*cap+16)//17)
            if cap<=start: continue
            atom=F(count[cap]-count[start],scale)
            ln=F(harmonic[cap]-harmonic[start],scale)
            saving += max(0,atom-ln*ln/2)/2**k
        return F(hi[2*prior.mesh],prior.unit)-saving
    endpoints=[0,F(3,25),F(7,50),F(3,20),F(1,4)]
    charges={e:F(1,2**95) for e in endpoints}
    unconditional={e:F(1,2**95) for e in endpoints}
    # Below 1/100, the integral of f(t)dt/t < sum_(r>=100) 2^(1-r)/r.
    for j in range(m//100,m//3):
        t=F(j,m)
        v=m//(j+1)
        intensity=F(1,j*2**(v-1))
        resid=(1-t)/t
        loc=ceil(resid*rad)
        third=F(rank[loc],scale) if loc<len(rank) else F(1)
        c=anchor_charge(m//2-j-1)
        for e in endpoints:
            cost=intensity*(1 if t<e else third)
            charges[e]+=cost*c
            unconditional[e]+=cost
    for e in endpoints:
        full=F('0.11422365')-18*charges[e]
        plain=1-19*unconditional[e]
        print("cutoff",str(e),"one specified full, other ranks",float(full),
              "all ranks alone",float(plain))
    for e, bound in [(0,'.00756'),(F(3,25),'.00621'),
                     (F(7,50),'.00329'),(F(3,20),'.000176')]:
        assert F('0.11422365')-18*charges[e] > F(bound)
    assert 1-19*unconditional[0] > F('.586')
    assert 1-19*unconditional[F(1,4)] > F('.0191')


if __name__ == '__main__':
    main()
