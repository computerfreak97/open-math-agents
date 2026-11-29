"""Replay the averaged spectral sieve exponents and original-quartic margins."""
from fractions import Fraction as F
from pathlib import Path
from runpy import run_path

prior = run_path(str(Path(__file__).with_name('check_spectral.py')))
theta=prior['theta']
small=prior['small']
log_bounds=prior['log_range']


def level(beta):
    return (F(1,2)-theta*beta)/(1-2*theta)


def main():
    beta_top=F(5,4)
    assert beta_top*(F(1,2)+theta)+(beta_top-1)*(1-2*theta)==F(245,256)
    for beta in (F(1),beta_top):
        k=level(beta)
        assert k<=beta/2
        assert beta-1+k < 1
        assert F(1,2)+theta*beta+(1-2*theta)*k==1
    sigma=F(82,107)
    assert 2*(1-sigma)==level(2-sigma)
    assert 2-sigma < beta_top
    a=F(1,2)
    b=F(609,500)
    log_lo,_=log_bounds((a-theta)/(a-theta*b))
    integral_hi=(b-1)/theta + (b-a/theta)/theta*log_lo
    c=1-1/b-2*(1-2*theta)*integral_hi/b
    assert c>F(9930772,10**8)
    q=small(F(1,2))
    for ratio,den in [(F(8,7),64),(F(7,6),32),(F(9,8),8),(F(16,15),8),(F(5,4),4)]:
        q+=log_bounds(ratio)[1]/den
    assert c-q>F(12152,10**6)
    print('smooth and full factor', float(c),float(c-q))
    for a,b,s,goal in [(3,'.36','.999','.00113'),(3,'.375','.9995','.00052'),
                       (2,'.37','.999','.00152'),(1,'.4','.9999','.00095'),
                       (0,'.4','.9995','.00137')]:
        b,s,goal=F(b),F(s),F(goal)
        margin=c-q-(28-a)*small(b)-F(16,7)*log_bounds(1/s)[1]-a*small(F(1,2))
        assert margin>goal
        print(a,b,s,float(margin))


if __name__=='__main__':
    main()
