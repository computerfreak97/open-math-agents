"""Replay full-period arithmetic and the continuous prime-tail constant."""

from collections import Counter
from fractions import Fraction
from itertools import product
from math import exp, log, pi, prod, sqrt

from scipy.integrate import quad
from scipy.special import log_ndtr


def cuts(n, prime, heights):
    return tuple(int(2 * (n % prime**j) >= prime**j) for j in heights)


def check_words(samples):
    periods = [p**max(heights) for p, heights in samples]
    marginals = [
        Counter(cuts(n, p, heights) for n in range(period))
        for (p, heights), period in zip(samples, periods)
    ]
    counts = Counter(
        tuple(cuts(n, p, heights) for p, heights in samples)
        for n in range(prod(periods))
    )
    for item in product(*(marginal.items() for marginal in marginals)):
        states, multiplicities = zip(*item)
        assert counts[states] == prod(multiplicities)
    return prod(periods)


def check_covariances(p, depth):
    # Midpoints of a uniform subdivision at every discontinuity of every level.
    periods = 2 * p**depth
    states = [
        tuple(1 if (2 * n + 1) % (4 * p**j) >= 2 * p**j else -1
              for j in range(1, depth + 1))
        for n in range(periods)
    ]
    assert all(sum(row[j] for row in states) == 0 for j in range(depth))
    for i, j in product(range(depth), repeat=2):
        observed = Fraction(sum(row[i] * row[j] for row in states), periods)
        predicted = Fraction(1, p**abs(i-j)) if p != 2 or i == j else 0
        assert observed == predicted
    return periods


def critical_integral(ell, a, v):
    numerator = ell - a * log(ell) + v

    def density(h):
        logp = ell - h
        z = sqrt(2) * numerator / sqrt(logp)
        return exp(logp - log(logp) + log_ndtr(-z))

    proxy = quad(density, 0, 40, epsabs=1e-10)[0]
    predicted = exp(-2*v) * ell**(2*a-1.5) / (4*sqrt(pi))
    return proxy / predicted


if __name__ == '__main__':
    pairs = sum(check_words([(p, (1, 3, 4)), (q, (1, 2, 3))])
                for p, q in [(2, 3), (3, 5), (5, 7)])
    four = check_words([(2, (1, 3)), (3, (1, 2)), (5, (2,)), (7, (1,))])
    chain = sum(check_covariances(p, depth) for p, depth in [(2, 8), (3, 7), (5, 5), (7, 4)])
    for a in [0.5, 0.75, 1]:
        for v in [-1, 0, 1]:
            assert abs(critical_integral(500000, a, v) - 1) < 0.001
    print(f'{pairs} two-base and {four} four-base CRT states; '
          f'{chain} stationary-word cells; nine normalized prime-tail integrals passed')
