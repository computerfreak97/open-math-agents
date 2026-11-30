"""Directed residual-prime counts on the thin saturated populations."""
from fractions import Fraction as F
from math import ceil
import numpy as np
from eighth import prior, lo


def larger_factors(mesh, scale, depth):
    length=16*mesh+1
    assert prior.mesh%mesh==0
    rho=np.array([lo[j*(prior.mesh//mesh)]*scale//prior.unit
                  for j in range(length)],dtype=np.int64)
    weights=np.array([scale//(j+1) if j>=mesh else 0
                      for j in range(length)],dtype=np.int64)
    kernel=weights.copy()
    lower=rho.copy()
    upper={1:scale-lower}
    for k in range(1,depth):
        # A complete k-dimensional cell requires sum(j_i)+k <= the argument.
        active=rho.copy()
        active[:k]=0
        assert int(max(active))*sum(map(int,kernel)) < 2**63
        lower += np.convolve(active,kernel)[:length]//scale
        upper[k+1]=np.maximum(0,scale-lower)
        if k+1<depth:
            assert int(max(kernel))*sum(map(int,weights)) < 2**63
            kernel=np.convolve(kernel,weights)[:length]//((k+1)*scale)
    return upper


def main():
    m, grid, scale=24000, 1000, 10**8
    upper=larger_factors(grid, scale, 4)
    cutoffs=[F(0),F('.12'),F('.15'),F('.16'),F('.17'),F('.18'),F('.19'),F('.2')]
    costs={(k,e):F(1,2**95) for k in upper for e in cutoffs}
    for j in range(m//100,m//2):
        t=F(j,m)
        rate=F(1,j*2**(m//(j+1)-1))
        arg=ceil(grid*(1-t)/t)
        for k,values in upper.items():
            tail=0 if t>=F(1,k+1) else F(int(values[arg]),scale) if arg<len(values) else F(1)
            for e in cutoffs:
                costs[k,e] += rate*(1 if t<e else tail)
    full=F('.11422365')
    print('one-row complete, lower bound for three complete at unspecified sites',float((19*full-2)/17))
    for k in (2,3,4):
        for e in cutoffs:
            print('deletions',k,'cutoff',e,'all nineteen',float(1-19*costs[k,e]),
                  'chosen complete and 18 others',float(full-18*costs[k,e]))
    for c,base in [(F('.319'),F('.00073209')),(F('.318'),F('.00122384'))]:
        loss=19*3*(F(1,3)-c)**3/(16*c**3)
        print('near-cubic',c,'rank loss upper',float(loss),'remaining lower',float(base-loss))
        assert base-loss>(F('.0004089') if c==F('.319') else F('.0008244'))
    assert (19*full-2)/17>F('.01')
    assert full-18*costs[3,F(0)] > F('.0778')
    assert full-18*costs[3,F('.15')] > F('.0024')
    assert (19*full-1)/18 - 19*costs[3,F(0)] > F('.0266')
    assert (19*full-2)/17 - 19*costs[4,F(0)] > F('.00679')


if __name__=='__main__':
    main()
