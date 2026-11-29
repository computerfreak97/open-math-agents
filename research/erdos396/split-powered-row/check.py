"""Exact Taylor-sign verification and a rational upper bound for one powered row."""
from argparse import ArgumentParser
from fractions import Fraction
from math import comb, log1p


def mul_linear(values, constant, limit):
    out = [0] * min(len(values) + 1, limit + 1)
    for j in range(len(out)):
        out[j] = (values[j] * constant if j < len(values) else 0) + (values[j-1] if j else 0)
    return out


def signed_roots(roots, degree, surplus):
    count = 2 * surplus * degree
    for s, root in enumerate(roots[:-2 * surplus]):
        values = [1]
        for other in roots:
            if other != root:
                for _ in range(degree):
                    values = mul_linear(values, root - other, count - 1)
        assert len(values) == count
        signs = [c > 0 for c in values]
        assert 0 not in values and all(a != b for a, b in zip(signs, signs[1:]))
        assert sum(c < 0 for c in values) == surplus * degree
        yield s


def bounds(m, d, b, exceptions):
    degree = m * d
    demand = b * d
    cuts = (2 * b + 1) * d
    first = degree // (cuts - 1)
    tail = Fraction(2 * sum((demand - k) * comb(first, k)
                            for k in range(min(demand, first + 1))),
                    2**first)
    upper = Fraction(2 * b * exceptions, m) + Fraction(m - exceptions, degree) * tail
    return first, upper


parser = ArgumentParser()
parser.add_argument("--factors", type=int, default=180)
parser.add_argument("--power", type=int, default=3)
parser.add_argument("--surplus", type=int, default=1)
parser.add_argument("--check-roots", type=int, default=12)
parser.add_argument("--spacing", type=int, default=1024)
args = parser.parse_args()
assert args.power >= 1 and args.surplus >= 1 and args.factors > 2 * args.surplus
assert args.check_roots > 2 * args.surplus and args.spacing >= 2
roots = [-args.spacing**j for j in range(args.check_roots, 0, -1)]
signed = list(signed_roots(roots, args.power, args.surplus))
first, upper = bounds(args.factors, args.power, args.surplus, 2 * args.surplus)
print(f"Taylor signs checked at {len(signed)} of {len(roots)} roots, "
      f"with {args.surplus * args.power} negative prefixes per checked root.")
print(f"First retained high-digit band {first}; exact failure upper bound {upper}.")
print(f"Numerical interval for limiting failure proportions: "
      f"{log1p(1/(args.factors * args.power)):.8f} to {float(upper):.8f}.")

if args.power % 2:
    roots = roots[:-1] + [args.spacing**(3 * args.check_roots)]
    for root in roots[:-1]:
        values = [1]
        for other in roots:
            if other != root:
                for _ in range(args.power):
                    values = mul_linear(values, root - other, 2 * args.surplus * args.power - 1)
        assert sum(c < 0 for c in values) >= args.surplus * args.power
    _, odd_upper = bounds(args.factors, args.power, args.surplus, 1)
    print(f"One-exception odd-power example checked at all {len(roots)-1} old roots; "
          f"numerical one-exception upper bound {float(odd_upper):.8f}.")

if args.power % 2 and args.factors * args.power >= 10:
    from decimal import Decimal, localcontext

    d = args.factors * args.power
    t = args.surplus * args.power
    q0 = (d + 1)//2 + 2

    def tail_prob(j):
        return Fraction(sum(comb(j, a) for a in range(min(t, j+1))), 2**j)

    def tail_sum(j):
        return Fraction(2*sum((t-a)*comb(j, a) for a in range(min(t,j+1))), 2**j)

    if q0 >= max(args.power, 5):
        with localcontext() as context:
            context.prec = 50
            def dec(f):
                return Decimal(f.numerator) / Decimal(f.denominator)

            total = (Decimal(d+1)/Decimal(d)).ln()
            for q in range(q0, d+1):
                total += dec(tail_prob(d+1-q)) * (Decimal(q*q)/Decimal(q*q-1)).ln()
            first = d//((2*args.surplus+1)*args.power-1)
            # log(4/3) < 1; all remaining estimates here are rational.
            delta = (Fraction(args.factors-1,d)*tail_sum(first) +
                     Fraction(1,d)*tail_sum(d//3) +
                     tail_prob(d+1-max(args.power,q0-1)))
            print(f"Exact-band main term for the powered row: {total:.17f}.")
            print(f"Rational bound for the omitted upper density: {dec(delta):.4E}.")
