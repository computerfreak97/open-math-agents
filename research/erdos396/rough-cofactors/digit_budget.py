"""Sufficient cut counts for the relative-rough small-prime estimate."""
import argparse
from fractions import Fraction
from itertools import count
from math import comb


def binomial_lower_tail(trials, target):
    return Fraction(sum(comb(trials, successes) for successes in range(target)),
                    2**trials)


def choose_levels(labels, surplus, theta, error):
    assert labels > 0 and surplus > 0 and 0 < theta < 1 and 0 < error < 1
    for start in count(3*surplus):
        tail = binomial_lower_tail(start, surplus)
        # The adjacent ratio of the binomial tail decreases with the number of trials.
        ratio = Fraction(start+1, 2*(start-surplus+2))
        shell_loss = 4*labels*tail/((start+1)*(1-ratio))
        if shell_loss <= error/8:
            break
    inverse_split = 3*(start+1)
    # log(inverse_split) <= ceil(log_2(inverse_split)) since log(2)<1.
    log_upper = (inverse_split-1).bit_length()
    for levels in count(surplus):
        high_loss = 8*labels*binomial_lower_tail(levels, surplus)*log_upper
        if high_loss <= error/8:
            break
    return start, levels, 4*levels//(1-theta)+1, shell_loss, high_loss


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--labels', type=int, required=True)
    parser.add_argument('--surplus', type=int, default=1)
    parser.add_argument('--theta', type=Fraction, default=Fraction(9, 10))
    parser.add_argument('--error', type=Fraction, default=Fraction(1, 100))
    args = parser.parse_args()
    start, levels, degree, low, high = choose_levels(args.labels, args.surplus, args.theta, args.error)
    print(f'Start local-digit shells at {start}; reserve {levels} high Weyl levels.')
    print(f'Total degree D >= {degree} meets the strict high-digit length condition.')
    print(f'Low shell relative loss <= {float(low):.10g}; high relative loss <= {float(high):.10g}.')
