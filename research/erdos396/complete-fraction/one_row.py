"""Directed rational bounds for the Ford--Konyagin density at power one."""

from array import array
from fractions import Fraction


def density_bounds(mesh, depth):
    """Enclose the stick-breaking survival probability by its delay equation."""
    unit = 10**16
    denomin = 2**depth
    low = array('Q', [unit])
    high = array('Q', [unit])
    delays = [(mesh // (j+1), -(-mesh // (j+1)), 2**(depth-j))
              for j in range(1,depth+1)]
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
    tail = Fraction(depth+3, 2**depth)
    return Fraction(low[-1], unit)-tail, Fraction(high[-1], unit)


if __name__ == '__main__':
    for divisions in (1000, 10000, 100000):
        lower, upper = density_bounds(divisions, 29)
        print(divisions, format(float(lower),'.10f'), format(float(upper),'.10f'), flush=True)
