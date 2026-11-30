"""Certified rough-product inclusion-exclusion improvement from two disjoint bands."""
from fractions import Fraction as Q
from sparse_checks import log_bounds


def shell(h):
    return log_bounds(Q(h+1,h))


def moment(h_min,h_max,exponent,side):
    return 9*sum(Q(1,2**((h-2)*exponent))*shell(h)[side]
                 for h in range(h_min,h_max+1))


def main():
    # h = floor(log_p H). Per root the missing contribution above digit 2
    # is a=2^(2-h); the second digit alone misses on half the roots.
    for hmax in range(5,10):
        # The medium band consists of h in [4,hmax], so each exterior row
        # has at most hmax marked primes for H large off the boundary.
        mu = moment(4,hmax,1,0)
        diag = moment(4,hmax,2,1)
        gain_medium = (mu*mu-diag)/(18*hmax)
        hlow = max(6,hmax+1)
        m = moment(hlow,80,1,0)
        m_upper = moment(hlow,80,1,1)+Q(18,2**78)
        v = moment(hlow,80,2,1)+Q(18,2**156)
        gain_lower = (m*m-v)/2-(2*m_upper)**3/6
        gain = gain_medium + max(Q(0),gain_lower)
        print('last medium shell, medium bonus, low bonus, joined bonus:',
              hmax,*(format(float(t),'.12f') for t in (gain_medium,gain_lower,gain)))
        if hmax==5:
            e4=moment(4,80,1,1)+Q(18,2**78)
            for u in (Q(258,1000),Q(2582,10000),Q(25822,100000)):
                loss=e4+Q(9,2)*log_bounds(4*u)[1]
                print('cutoff and lower fraction:',float(u),format(float(1-loss+gain),'.12f'))
            assert 1-e4-Q(9,2)*log_bounds(4*Q(2582,10000))[1]+gain > Q(1,10000)


if __name__=='__main__':
    main()
