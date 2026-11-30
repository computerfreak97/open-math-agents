"""Check pointwise stopped-selection probabilities with exact rational weights."""

from fractions import Fraction as Q
from itertools import combinations


def stopped_mass(atoms, actual_total, guaranteed_total, target, mass=Q(0)):
    if mass >= target:
        return Q(1), Q(1)
    exact, upper = Q(0), Q(0)
    for i, weight in enumerate(atoms):
        rest = atoms[:i] + atoms[i+1:]
        e, u = stopped_mass(rest, actual_total, guaranteed_total, target, mass + weight)
        exact += weight * e / (actual_total - mass)
        upper += weight * u / (guaranteed_total - mass)
    return exact, upper


if __name__ == "__main__":
    count = 0
    source = [Q(1, 11), Q(1, 9), Q(1, 7), Q(1, 6), Q(1, 5), Q(1, 4)]
    for k in range(2, 7):
        for subset in combinations(source, k):
            total = sum(subset)
            for fraction in (Q(1, 3), Q(2, 3), Q(9, 10)):
                guaranteed = total * Q(19, 20)
                exact, upper = stopped_mass(subset, total, guaranteed, guaranteed * fraction)
                assert exact == 1 and upper >= 1
                count += 1
    print("stopped rational size-biased selections", count)
