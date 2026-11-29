"""Arithmetic checks for the mixed macroscopic-base and critical-band argument."""

from fractions import Fraction
from itertools import product
from math import factorial, gcd, prod


def forced_digit_count(value, prime, length):
    count = 0
    for _ in range(length):
        value, digit = divmod(value, prime)
        count += 2 * digit >= prime
    return count


def check_cofactor_words():
    cases = 0
    for prime in (3, 5, 7, 11):
        for length in range(1, 4):
            period = prime**length
            one_period = [
                forced_digit_count(value, prime, length) for value in range(period)
            ]
            for modulus in range(1, 2 * prime + 1):
                if gcd(prime, modulus) > 1:
                    continue
                for start in (0, 1, prime + 2):
                    for extra in (0, 1, period // 2, period - 1):
                        size = 2 * period + extra
                        word_counts = [
                            forced_digit_count(start + index * modulus, prime, length)
                            for index in range(size)
                        ]
                        for needed in (1, 2, 3):
                            observed = sum(count < needed for count in word_counts)
                            passing_words = sum(count < needed for count in one_period)
                            assert 2 * passing_words <= observed <= 3 * passing_words
                            cases += 1
    return cases


def check_combined_demand():
    cases = 0
    for endpoint in range(40, 130):
        for length in range(1, 25):
            for prime in (2, 3, 5, 7, 11, 13, 17, 19):
                exponents = []
                for value in range(endpoint - length + 1, endpoint + 1):
                    exponent = 0
                    while value % prime == 0:
                        exponent += 1
                        value //= prime
                    exponents.append(exponent)
                assert sum(exponents) <= Fraction(length, prime - 1) + max(exponents)
                cases += 1
    return cases


def derivative_contribution(power, frequency, order, location):
    rising = factorial(power + order - 2) // factorial(power - 2)
    return Fraction(frequency * rising * (-1)**order, location**(power + order - 1))


def check_growing_derivatives():
    cases = 0
    for first_power, order, signs in product((2, 4, 7), (12, 28, 64), ((5, -9), (-8, 11))):
        frequencies = {first_power: 1, first_power + 1: signs[0], first_power + 3: signs[1]}
        scale = 2**(2 * order + 16)
        leading_at_left = abs(derivative_contribution(first_power, 1, order, scale))
        for location in (scale, scale + 1, 3 * scale // 2, 2 * scale):
            leading = derivative_contribution(first_power, 1, order, location)
            other = sum(
                abs(derivative_contribution(power, frequency, order, location))
                for power, frequency in frequencies.items() if power != first_power
            )
            assert other <= abs(leading) / 100
            assert abs(leading) <= leading_at_left <= 2**(first_power + order - 1) * abs(leading)
            cases += 1
    return cases


def check_mixed_phase():
    cases = 0
    sources = ((3, 7, 19), (5, 11, 29))
    modes = ((2, -3, 5), (1, 0, -2))
    for bases, modulus, frequencies in product(sources, (4, 13, 17), modes):
        exponents = (3, 4, 2)
        for index, moving in enumerate(bases):
            multiplier = modulus * prod(p for j, p in enumerate(bases) if j != index)
            slope = multiplier * sum(
                Fraction(u, p**r) for j, (p, r, u) in enumerate(zip(bases, exponents, frequencies))
                if j != index
            )
            for location in (moving, moving + 1, moving + 15):
                new_bases = list(bases)
                new_bases[index] = location
                direct = modulus * prod(new_bases) * sum(
                    Fraction(u, p**r) for p, r, u in zip(new_bases, exponents, frequencies)
                )
                sliced = slope * location + Fraction(
                    multiplier * frequencies[index], location**(exponents[index] - 1)
                )
                assert direct == sliced
                cases += 1
    return cases


if __name__ == "__main__":
    print(check_cofactor_words(), "cofactor progression and carry-word counts")
    print(check_combined_demand(), "combined valuation inequalities")
    print(check_growing_derivatives(), "dyadic growing-derivative checks")
    print(check_mixed_phase(), "exact mixed CRT phase identities")
