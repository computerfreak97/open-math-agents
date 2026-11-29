"""Compute a sufficient degree ratio for the sum of the bad-class errors."""
import argparse
from fractions import Fraction
from itertools import count
from math import comb


def tail(positions, need):
    return Fraction(sum(comb(positions, j)*4**(positions-j) for j in range(need)),
                    5**positions)


def phase_budget(width, surplus, delta, error):
    assert width >= 1 and surplus >= 1 and 0 < delta < 1 and 0 < error < 1
    inverse_gap = 1/(1-delta)
    exponent_limit = inverse_gap.numerator//inverse_gap.denominator
    need = surplus*exponent_limit
    assert delta + Fraction(1, exponent_limit+1) < 1
    # Conditioning on the surplus original 1/5-width boxes costs at most
    # 2*5**surplus. The finite Fourier approximation costs an additional factor two.
    conditioning = 4*5**surplus
    for positions in count(5*need):
        failure = tail(positions, need)
        # x=D/e < 2(r+1). The weighted tail (r+1)Pr[Bin(r,1/5)<need]
        # decreases for r>=5*need, by the adjacent binomial coefficient ratios.
        assert 4*(positions+2) < 5*(positions-need+2)
        total_bad = 2*width*conditioning*(positions+1)*failure
        density_loss = 30*delta/(1-delta)*total_bad
        if density_loss <= error/2:
            return exponent_limit, need, positions, density_loss


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--width', type=int, default=18)
    parser.add_argument('--surplus', type=int, default=1)
    parser.add_argument('--delta', type=Fraction, default=Fraction(9, 10))
    parser.add_argument('--error', type=Fraction, default=Fraction(1, 100))
    args = parser.parse_args()
    limit, need, positions, loss = phase_budget(args.width, args.surplus, args.delta, args.error)
    print(f'Handle exponents 1 through {limit} with {need} successful phase positions.')
    print(f'A minimum of {positions} additional positions suffices for every label.')
    print(f'It is sufficient to require D/deg(f) >= {2*positions} on all labels.')
    print(f'Upper proportion from bad actual cofactor classes <= {float(loss):.10g}.')
