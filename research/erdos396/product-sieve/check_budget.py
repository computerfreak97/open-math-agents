"""Certify the finite numerical error budget with rational arithmetic."""

from fractions import Fraction as Q


# log((1+t)/(1-t)) = 2(t + t^3/3 + ...).
# After the first term all reciprocal odd denominators are at most 1/3.
def log_ratio_upper(h):
    t = Q(1, 2 * h)
    return 2 * t + 2 * t**3 / (3 * (1 - t * t))


# For h>=32 the logarithm in question is less than one.
exception = sum(Q(1, 2 ** (h - 1)) * log_ratio_upper(h) for h in range(4, 32)) + Q(
    1, 2**30
)
# log(128/a)<11 and log(1/a)<6 when a=1/200.
unselected_remainder = Q(18 * 11, 2**23)
selected_remainder = Q(128 * 6, 2**24)
small_remainder = Q(128 + 18, 2**49)
margin = (
    1 - 18 * exception - unselected_remainder - selected_remainder - small_remainder
)
assert exception < Q(53187, 1000000)
assert margin > Q(425, 10000)
print("One unselected row, certified upper", float(exception))
print("Full margin before limiting errors, certified lower", float(margin))
