"""Directed joint lower proportions for the full cutoff and two residual ranks."""
from fractions import Fraction as F
from math import ceil
from eighth import prior


def charge(c):
    m, scale=24000,10**16
    assert (m*c).denominator==1
    total=0
    for j in range(int(m*c),m//3):
        delta=F(m-3*j,j)
        # Left cell value and an odd-power lower bound for log(1+delta).
        z=delta/(2+delta)
        log_lo=2*(z+z**3/3+z**5/5)
        total += ceil(scale*19*(delta-log_lo)/(8*j))
    return F(total,scale)


def main():
    expectations={'.25':'.303','.26':'.245','.27':'.198','.28':'.154',
                  '.29':'.111','.30':'.067','.31':'.021'}
    for s,target in expectations.items():
        c=F(s); lo,hi=[19*x for x in prior.intensity(c)]
        proxy=max(1-hi+((2*k-1)*lo**2-hi**3)/(k*(k+1)) for k in (2,3,4))
        result=proxy-charge(c)
        print('cutoff',c,'rank tail upper',float(charge(c)),'joint cubic lower',float(result))
        assert result>F(target)
    for c,old,bound in [(F('.25'),F('.11604'),F('.04')),
                        (F('.26'),F('.05040'),F('.001')),
                        (F('.318'),F('.00122384'),F('.00086')),
                        (F('.319'),F('.00073209'),F('.000437'))]:
        result=old-charge(c)
        print('cutoff',c,'old source lower',float(old),'joint lower',float(result))
        assert result>bound


if __name__=='__main__':main()
