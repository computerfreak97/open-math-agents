"""Complete integral-h search and the scalar signs through the width-18 witness."""
from fractions import Fraction
from math import gcd, isqrt

DELTA = 409
X0 = 40993688820355
D = 53931132
E = 31159785837614135588
OLD = {1:1, 2:5, 3:7, 6:11, 8:13, 13:17, 16:19}


def square(value):
    return value >= 0 and isqrt(value)**2 == value


def normalized_ratios(h, delta_j):
    quantity = (h*h+4*DELTA)**2-16*h*h*delta_j
    if not square(quantity):
        return set()
    ratios = set()
    for sign in {-1,1}:
        value = 2*(h*h+4*DELTA+sign*isqrt(quantity))
        if value > 0 and square(value):
            ratios.add(Fraction(isqrt(value),2*h))
    return ratios


def integral_h():
    records = []
    for j in range(18):
        delta_j = 24*j-23
        if square(delta_j):
            continue
        constant = 64*delta_j*(DELTA-delta_j)
        # If D_j = b^2 + constant is another square, |constant| >= 2b-1
        # once b=h^2+4*DELTA-8*delta_j is positive.
        max_h = isqrt(max(0, (abs(constant)+1)//2-4*DELTA+8*delta_j))
        for h in range(1,max_h+1):
            for ratio in sorted(normalized_ratios(h,delta_j)):
                residues = {((t*(t-h)-DELTA)//h) % 24 for t in range(24*h)
                            if (t*t-DELTA) % h == 0
                            and gcd((t*(t-h)-DELTA)//h,6) == 1}
                records.append((j,h,str(ratio),bool(residues)))
    assert records == [(4,15,'2/5',True),(9,44,'1/2',False),
                       (11,465,'1/15',False),(14,21,'2',False)]
    assert all(not square(15**2+4*DELTA+4*15*sign*X0) for sign in (-1,1))
    print('Normalized integral bottom parameters', records)


def scalar_signs():
    for sign in (1,-1):
        seed_x = sign*X0
        d0,e0 = (D,E) if sign == 1 else (4,(X0*X0-DELTA)//4)
        h = d0+e0-2*seed_x
        t0 = d0-seed_x
        for flip_three in (False, True):
            z = next(u for u in range(0,24,8) if
                     (seed_x+(2*t0-h)*u+h*u*u) % 3 ==
                     (-seed_x if flip_three else seed_x) % 3 and
                     (2*(t0+h*u)-h) % 3 != 0)
            t = t0+h*z
            x = (t*(t-h)-DELTA)//h
            d,e = (t*t-DELTA)//h, ((t-h)**2-DELTA)//h
            high_sites = [j for j,r in OLD.items()
                          if (x-r)**2 % 24 in (12,16) and (x+r)**2 % 24 in (16,0)]
            valid = []
            for direction in (1,-1):
                d_good = d*d%24 in ((0,16) if direction == 1 else (12,16))
                e_good = e*e%24 in ((12,16) if direction == 1 else (0,16))
                if d_good and e_good:
                    valid.append(direction)
            assert valid
            print('seed sign',sign,'3-adic sign flip',flip_three,'z',z,
                  'x mod 24',x%24,'bottom direction',valid,'old sites',high_sites)


if __name__ == '__main__':
    integral_h()
    scalar_signs()
