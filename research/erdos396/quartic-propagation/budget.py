"""Certified upper bounds from rational shell weights and Decimal directed error."""
from decimal import Decimal as D, getcontext
from fractions import Fraction as F

getcontext().prec = 60
END = 200
CUTS = {F(4, k) for k in range(4, END + 1)}
CUTS.update(F(m, m + 1) for m in range(1, 5))
CUTS.add(F(1))


def log_fraction(x):
    return (D(x.numerator) / D(x.denominator)).ln()


def upper_loss(bound, irrational):
    """Weighted logarithmic shell integral up to bound, rounded upwards."""
    points = sorted({c for c in CUTS if c < bound} | {bound})
    # At beta=4/200 the next shell has d=199. Its tail is <2^-197.
    result = D(2) ** -197
    for left, right in zip(points, points[1:]):
        beta = (left + right) / 2
        maximum = int(4 / beta - 1)
        orders = {m for m in range(1, maximum + 1)
                  if m > 4 or m * (1 - beta) > beta}
        orders.update(irrational)
        result += D(2) ** -len(orders) * log_fraction(right / left)
    # Correct rounding of ln and 500 elementary operations at 60 digits.
    return result + D('1e-54')


def margins():
    center_full = upper_loss(F(1), [1, 3])
    other_full = upper_loss(F(1), [1, 2, 3])
    for beta, theta, claimed in [
        (F(2, 3), F(355, 1000), D('.02')),
        (F(3, 4), F(367, 1000), D('.01')),
        (F(4, 5), F(374, 1000), D('.004')),
    ]:
        center = upper_loss(beta, [1, 3])
        other = upper_loss(beta, [1, 2, 3])
        high_cost = 2 * log_fraction(F(1, 2) / (4 * theta - 1)) + D('1e-54')
        margin = 1 - 4*center_full - 2*other_full - 10*center - 11*other - high_cost
        assert margin > claimed
        print('fixed quartic:', beta, theta, 'margin', format(margin, '.9f'))
    for beta in [F(2, 3), F(37, 50), F(21, 25)]:
        center = upper_loss(beta, [1, 3])
        other = upper_loss(beta, [1, 2, 3])
        print('matrix:', beta, 'each direction', format(1-28*center-24*other, '.9f'),
              'averaged', format(1-14*center-13*other, '.9f'))


if __name__ == '__main__':
    margins()
