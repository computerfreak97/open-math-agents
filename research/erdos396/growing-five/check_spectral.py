"""Exact arithmetic checks for the spectral level and the six-row deductions."""
from fractions import Fraction as F
from math import gcd
from pathlib import Path
from runpy import run_path

previous = run_path(str(Path(__file__).resolve().with_name('check_balanced.py')))
log_range = previous['log_range']
small = previous['cost_below']
theta = F(7, 64)
slope = F(1, 2) + theta


def level(beta):
    return (1-slope*beta)/(1-2*theta)


def estimates():
    beta_max = F(6, 5)
    for beta in (F(1), beta_max):
        admissible = level(beta)
        assert beta-1 < 2*admissible
        assert beta-1+admissible < 1
        assert admissible <= beta/2
        assert slope*beta+(1-2*theta)*admissible == 1
    sigma = F(114, 139)
    assert 2*(1-sigma) == level(2-sigma)
    assert 2-sigma < beta_max
    # Integral of (b-x)/(1-slope*x) from 1 to b.
    b = F(119, 100)
    lo_log, _ = log_range((1-slope)/(1-slope*b))
    integral_hi = (b-1)/slope + (b-1/slope)/slope*lo_log
    c = 1-1/b-2*(1-2*theta)*integral_hi/b
    assert c > F(9191107, 10**8)
    q = small(F(1,2))
    for ratio, den in [(F(8,7),64),(F(7,6),32),(F(9,8),8),(F(16,15),8),(F(5,4),4)]:
        q += log_range(ratio)[1]/den
    assert q < F(87156,10**6)
    print('full factor, no additional subtractions', float(c-q))
    rows=[('.36','1',0,'.00060'),('.30','.999',0,'.00169'),
          ('.32','.9995',0,'.00212'),('.32','.9998',1,'.00118'),
          ('.30','.9999',2,'.00045'),('.30','1',2,'.00068')]
    for b,s,count,goal in rows:
        b,s,goal=F(b),F(s),F(goal)
        result=c-q-(28-count)*small(b)-F(16,7)*log_range(1/s)[1]-count*small(F(1,2))
        assert result>goal
        print('full',b,s,count,float(result))
    for b,s,goal in [('.4','.98','.0307'),('.48','.992','.0321'),
                     ('.47','.996','.0471')]:
        b,s,goal=F(b),F(s),F(goal)
        result=c-29*small(b)-F(71,28)*log_range(1/s)[1]
        assert result>goal
        print('upper',b,s,float(result))


def cusps():
    tests=0
    for stride in range(1,96):
        for index in (1,2,3,5,11,13,17,30):
            if gcd(stride,index)>1:
                continue
            level_modulus=index*stride**2
            for c in range(-9,10):
                if gcd(c,index)>1:
                    continue
                for a in range(-9,10):
                    if gcd(a,c)!=1:
                        continue
                    divisor=gcd(a,stride)
                    v=gcd(abs(stride*c)//divisor,level_modulus)
                    width=level_modulus//gcd(level_modulus,v*v)
                    assert stride**2%v==0
                    assert index<=width<=level_modulus
                    assert (v*width)%stride==0
                    tests+=1
    print(tests,'primitive-column width and singularity checks')


if __name__=='__main__':
    estimates()
    cusps()
