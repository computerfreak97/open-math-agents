"""Rational bounds for the exterior-root distribution up to five eighths."""
from fractions import Fraction as Q
from sparse_checks import log_bounds


def main():
    v = Q(5, 8)
    e = sum(Q(1, 2**(h-1))*log_bounds(Q(h+1, h))[1] for h in range(3, 80))
    e += Q(1, 2**78)
    per_row = e + log_bounds(3*v)[1] + (1-v)/v
    no_more_than_24 = 1 - Q(18,25)*per_row
    one_giant_lower = log_bounds(2*v)[0]
    one_giant_upper = log_bounds(2*v)[1] + (1-v)/v
    four_smooth = 1 - Q(18,15)*one_giant_upper
    print('unpaid primes per exterior row, at most 24 globally:',float(per_row),float(no_more_than_24))
    print('lower/upper giant incidence, four smooth rows:',float(one_giant_lower),float(one_giant_upper),float(four_smooth))
    assert no_more_than_24 > Q(291,10000)
    assert 1-one_giant_upper > Q(17685,100000)
    assert four_smooth > Q(122,10000)

if __name__ == '__main__':
    main()
