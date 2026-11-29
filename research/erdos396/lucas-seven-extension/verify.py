"""Replay the two ECPP chains and the obstruction to extensions of the Lucas window."""
import json
from math import gcd, prod
from pathlib import Path


def elliptic_add(first, second, coefficient, modulus):
    if first is None:
        return second
    if second is None:
        return first
    x, y = first
    u, v = second
    if x == u:
        if (y + v) % modulus == 0:
            return None
        assert y == v
        numerator, denominator = 3*x*x + coefficient, 2*y
    else:
        numerator, denominator = v-y, u-x
    slope = numerator * pow(denominator, -1, modulus) % modulus
    w = (slope*slope - x - u) % modulus
    return w, (slope*(x-w) - y) % modulus


def multiply(scalar, point, coefficient, modulus):
    result = None
    while scalar:
        if scalar % 2:
            result = elliptic_add(result, point, coefficient, modulus)
        scalar //= 2
        if scalar:
            point = elliptic_add(point, point, coefficient, modulus)
    return result


def terminal_prime(n, certificates):
    if n == 2:
        return
    generator = certificates[str(n)]['generator']
    factors = certificates[str(n)]['factors']
    assert n > 2 and n % 2 and 1 < generator < n
    assert all(2 <= p < n and e > 0 for p, e in factors)
    assert prod(p**e for p, e in factors) == n-1
    assert pow(generator, n-1, n) == 1
    for p, _ in factors:
        terminal_prime(p, certificates)
        assert gcd(pow(generator, (n-1)//p, n) - 1, n) == 1


def prime_from_chain(chain, terminals):
    last_n, last_t, last_s, _, _ = chain[-1]
    prime = (last_n+1-last_t)//last_s
    terminal_prime(prime, terminals)
    for n, trace, cofactor, coefficient, (x, y) in reversed(chain):
        assert n > 3 and gcd(n, 6) == 1 and trace**2 < 4*n
        assert cofactor > 0 and prime*cofactor == n+1-trace
        # Exact integer form of (sqrt(prime)-1)^4 > n.
        bound = (prime+1)**2 + 4*prime - n
        assert bound > 0 and bound**2 > 16*(prime+1)**2*prime
        constant = (y*y - x**3 - coefficient*x) % n
        assert gcd(4*coefficient**3 + 27*constant**2, n) == 1
        point = multiply(cofactor, (x % n, y % n), coefficient, n)
        assert point is not None
        assert multiply(prime, point, coefficient, n) is None
        prime = n
    return prime


def lucas(index):
    first, second = 2, 1
    for _ in range(index):
        first, second = second, first+second
    return first


def binomial_valuation(n, p):
    power, total = p, 0
    while power <= 2*n:
        total += (2*n)//power - 2*(n//power)
        power *= p
    return total


def main():
    data = json.loads(Path(__file__).with_name('certificates.json').read_text())
    small, large = [prime_from_chain(chain, data['terminal_prime_certificates'])
                    for chain in data['elliptic_curves']]
    endpoint = lucas(1330) + 3
    assert small == 3531495042124863863141
    assert (endpoint-10) % small == 0
    assert endpoint+6 == 33924*large
    assert len(str(endpoint)) == 278 and len(str(large)) == 274
    print('ECPP verified both primes. Lucas endpoint has 278 digits.')
    for width in (16, 17, 18):
        for shift in range(width-6):
            n = endpoint + shift
            # The first obstruction lies in the interval exactly when shift <= width-11.
            row, prime = (endpoint-10, small) if shift <= width-11 else (endpoint+6, large)
            assert n-width < row <= n
            assert row % prime == 0 and binomial_valuation(n, prime) == 0
        print(f'Width {width}: all {width-6} possible endpoints ruled out.')


if __name__ == '__main__':
    main()
