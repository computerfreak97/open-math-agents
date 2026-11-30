"""Directed rational bounds for the Ford--Konyagin density at power one."""

from array import array
from fractions import Fraction
from math import comb


def density_bounds(mesh, depth, dilation=1, power=1, extra_digits=0):
    """Enclose the stick-breaking survival probability by its delay equation."""
    unit = 10**16
    denomin = 2**(depth+extra_digits)
    low = array('Q', [unit])
    high = array('Q', [unit])
    argument = mesh*dilation
    delays = [(argument // (j+1), -(-argument // (j+1)),
               2**(depth-j)*comb(j+extra_digits-1,power-1))
              for j in range(max(1,power-extra_digits),depth+1) if argument//(j+1) < mesh]
    for index in range(mesh):
        upper_loss = 0
        lower_loss = 0
        for floor_delay, ceil_delay, weight in delays:
            if index >= floor_delay:
                upper_loss += weight * high[max(0, index-ceil_delay)]
            if index >= ceil_delay:
                lower_loss += weight * low[max(0, index+1-floor_delay)]
        upper_step = -(-upper_loss // (denomin * max(1,index)))
        lower_step = lower_loss // (denomin * (index+1))
        low.append(max(0, low[-1]-upper_step))
        high.append(high[-1]-lower_step)
    if power == 1:
        tail = Fraction(depth+3, dilation*2**(depth+extra_digits))
    else:
        assert depth >= 4*power+5
        tail = Fraction(4*(depth+2)*comb(depth+extra_digits,power-1), dilation*2**(depth+1+extra_digits))
    return Fraction(low[-1], unit)-tail, Fraction(high[-1], unit)


if __name__ == '__main__':
    for divisions in (1000, 10000, 100000):
        lower, upper = density_bounds(divisions, 29)
        print(divisions, format(float(lower),'.10f'), format(float(upper),'.10f'), flush=True)
