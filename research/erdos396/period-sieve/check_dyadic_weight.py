"""Exact finite replay of the dyadic weight, including its conditional color law."""
from fractions import Fraction
from itertools import product
from math import prod

MODULI = (3, 5, 7)
GRID = 16
PATTERNS = ({0: 1, 1: 3}, {1: 0, 2: 1}, {0: 2, 1: 1, 2: 5}, {2: 6})


def overlap(q, color, cell):
    """Conditional mass of a dyadic cell within the indicated equal-size color."""
    numerator = min((color + 1) * GRID, (cell + 1) * q)
    numerator -= max(color * GRID, cell * q)
    return Fraction(max(numerator, 0), GRID)


def replay():
    local = {(i, c): [(cell, w) for cell in range(GRID)
                       if (w := overlap(q, c, cell)) > 0]
             for i, q in enumerate(MODULI) for c in range(q)}
    assert all(sum(w for _, w in terms) == 1 for terms in local.values())
    bad_cells = set()
    for cells in product(range(GRID), repeat=len(MODULI)):
        if any(all(overlap(MODULI[i], c, cells[i]) > 0 for i, c in pat.items())
               for pat in PATTERNS):
            bad_cells.add(cells)
    expected = 1 - Fraction(len(bad_cells), GRID**len(MODULI))
    weights = {}
    for colors in product(*(range(q) for q in MODULI)):
        weight = sum(prod(w for _, w in terms)
                     for terms in product(*(local[i, c] for i, c in enumerate(colors)))
                     if tuple(cell for cell, _ in terms) not in bad_cells)
        if any(all(colors[i] == c for i, c in pat.items()) for pat in PATTERNS):
            assert weight == 0
        assert 0 <= weight <= 1
        weights[colors] = weight
    assert sum(weights.values()) == prod(MODULI) * expected
    for d in (1, 2, 11, 13):
        for residue in range(d):
            total = sum(weights[tuple(n % q for q in MODULI)]
                        for n in range(residue, d * prod(MODULI), d))
            assert total == prod(MODULI) * expected
    print(f"{len(weights)} exact conditional color weights, "
          f"{GRID**len(MODULI)} dyadic patterns, mean {expected}, "
          "27 progression checks")


if __name__ == "__main__":
    replay()
