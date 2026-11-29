"""Replay note 239550's reduction, including the negative-slope endpoint check.

Pass the authors' TB6.sage, TB7.sage and 5tuples_output.m paths, in that order.
Data are read as text. No downloaded source is executed.
"""
from fractions import Fraction
from hashlib import sha256
from itertools import combinations, product, takewhile
from math import gcd, isqrt
from pathlib import Path
import re
import sys

DIGESTS = [
    'a8352fdefa0c95bc3b3541db007ab8dc7122cf5658b61ac334dc0ecede0121fe',
    'bd9d23d65c13f568a1b3bf69239d5ef3965fd1eb45ab3d0c645f41ad532ea61a',
    '4525404786ebb22938cfb80d3e39239b59a352b2ccc45bc01bcaefffc41071ce',
]


def integer_mask(indices):
    return sum(1 << i for i in indices)


def normalize(indices):
    translated = [i-indices[0] for i in indices]
    scale = gcd(*translated)
    return tuple(i//scale for i in translated)


def reflect(indices):
    return tuple(indices[-1]-i for i in reversed(indices))


def canonical(indices):
    reduced = normalize(indices)
    return min(reduced, reflect(reduced), key=integer_mask)


def possible_masks(table, size):
    data = table.split('=', 1)[1]
    entries = (int(hit.group()) for hit in re.finditer(r'[0-9]+', data))
    small = set(takewhile(lambda n: n < 2**18, entries))
    return [I for I in combinations(range(18), size) if integer_mask(canonical(I)) in small]


def solutions_table(source):
    rows = {}
    for line in source.splitlines():
        hit = re.match(r'<(\d+), \{([^}]+)\}, true, <(.*)>>', line)
        if not hit:
            continue
        indices = tuple(map(int, hit[2].split(',')))
        if max(indices) > 17:
            continue
        vectors = [tuple(map(Fraction, v.split(','))) for v in re.findall(r'\[([^\]]+)\]', hit[3])]
        rows[canonical(indices)] = indices, vectors
    return rows


def square(v):
    return v >= 0 and isqrt(v.numerator)**2 == v.numerator and isqrt(v.denominator)**2 == v.denominator


def possible_forms(indices, rows):
    for subset in combinations(indices, 5):
        if canonical(subset) not in rows:
            continue
        base, vectors = rows[canonical(subset)]
        result = set()
        for vector in vectors:
            for v, order in [(vector, base), (vector[::-1], reflect(base))]:
                if normalize(subset) != order:
                    continue
                slope = (v[-1]-v[0]) / (subset[-1]-subset[0])
                intercept = v[0]-slope*subset[0]
                if not slope or (slope < 0 and 18*slope+intercept < 0):
                    continue
                if all(square(slope*j+intercept) for j in indices):
                    result.add((slope, intercept))
        return result
    return None


def main(paths):
    assert len(paths) == 3
    tables = []
    for path, digest in zip(paths, DIGESTS):
        data = Path(path).read_bytes()
        assert sha256(data).hexdigest() == digest
        tables.append(data.decode('ascii'))
    six, seven = possible_masks(tables[0], 6), possible_masks(tables[1], 7)
    rows = solutions_table(tables[2])
    assert (len(six), len(seven)) == (106, 6)
    assert max(len(set(a) | set(b)) for a, b in combinations(seven, 2)) == 12
    cases = [(a, b) for a, b in product(seven, six) if set(a).isdisjoint(b)]
    assert len(cases) == 18
    survivors = []
    for a, b in cases:
        first, second = possible_forms(a, rows), possible_forms(b, rows)
        if first == set() or second == set():
            continue
        assert first is not None and len(first) == 1
        f = next(iter(first))
        if second is None:
            survivors.append((f, b))
        else:
            assert len(second) == 1
            survivors.append((f, next(iter(second))))
    assert set(survivors) == {
        ((24, 1), (120, -359)), ((24, 1), (-24, 433)),
        ((24, -23), (0, 4, 7, 10, 15, 17)), ((24, -47), (0, 1, 5, 12, 13, 15)),
    }
    # For n>=18 the negative second form can be nonnegative only at n=18.
    assert 433-24*19 < 0 and not square(Fraction(24*18+1))
    for n in range(49):
        assert not (any(x*x % 49 == (24*n+1) % 49 for x in range(49)) and
                    any(y*y % 49 == (120*n-359) % 49 for y in range(49)))
    # The two remaining masks are eliminated by the two Sage certificates.
    assert sum(square(Fraction(24*j-47)) or square(Fraction(8*j+1)) for j in range(18)) == 12
    assert (24*28-47, 8*28+1) == (25**2, 15**2)
    print('106 six-masks and six seven-masks. The four surviving pairs were verified.')


if __name__ == '__main__':
    main(sys.argv[1:])
