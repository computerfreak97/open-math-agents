"""Outward single-row first- and second-largest screen error bounds."""
from fractions import Fraction as F
import numpy as np
from eighth import prior,lo,hi


def main():
    unit=10**16
    grid=4200
    rho=np.asarray([x*unit//prior.unit for x in lo],dtype=np.int64)
    pass_one_upper=sum(F(hi[j*prior.mesh],prior.unit*2**(j-1)) for j in range(2,38))+F(1,2**35)
    gain=0
    for i in range(grid//35,grid//2):
        j=np.arange(grid//35,i)
        if not len(j):continue
        allowable=(i+j+2<=grid)
        # rho((1-x-y)/y) is at least its value at the cell's upper argument.
        idx=((grid-i-j)*prior.mesh+j-1)//j
        good=allowable&(idx<len(rho))
        cells=j[good]
        if not len(cells):continue
        density=rho[idx[good]]
        high_fail_exp=grid//(i+1)-1
        paid=density-((density+(1<<high_fail_exp)-1)>>high_fail_exp)
        # On a cell beginning at j/grid the smallest failure rate is the
        # interior right limit at this left endpoint.
        low_fail_exp=(grid+cells-1)//cells-2
        spent=(paid>>low_fail_exp)//((i+1)*(cells+1))
        gain+=int(np.sum(spent))
    c1=F('.11422365')
    q1=pass_one_upper-c1
    q2=q1-F(gain,unit)
    print('largest passes upper',float(pass_one_upper),'first false clear upper',float(q1))
    print('largest pays and second fails lower',gain/unit,'second false clear upper',float(q2))
    for n,q in [(1,q1),(2,q2)]:
        print('tested ranks',n,'all nineteen correct lower',float(1-19*q))
    print('largest screen and full cutoff .1 lower',float(1-19*(q1+prior.intensity(F('.1'))[1])))
    assert 1-19*q1>F('.01157')
    assert 1-19*q2>F('.84')
    assert 1-19*(q1+prior.intensity(F('.1'))[1])>F('.00504')


if __name__=='__main__':main()
