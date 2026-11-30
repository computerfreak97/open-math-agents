"""Replay the order inequalities for marked collisions and poles."""
from fractions import Fraction as Q
from itertools import product

cases = 0
for labels in range(4, 22):
    for a, b in product(range(1, 21), repeat=2):
        # Two poles and one pole at an even-order marked branch.
        total = a + b
        assert (Q(labels, 2) - 1) * total - 2 >= (Q(labels, 2) - 2) * total
        pole, hit = 2*a, 2*b
        assert (Q(labels, 2)-1)*pole + Q(hit,2)-2 >= (Q(labels,2)-2)*pole
        assert (Q(labels, 2)-1)*pole-1 >= (Q(labels,2)-2)*pole
        # Both critical ordinates meet a marked fiber in a primitive model.
        hit_a, hit_b = 3+Q(a-1, 2), 3+Q(b-1, 2)
        assert (hit_a+hit_b)/2 - 2 >= 1
        cases += 4
    count = labels - 1
    genus = 1 + Q(6**count * (3*count-5), 12)
    assert genus.denominator == 1 and 4*genus >= labels
    cube_genus = 1 + 3**(labels-1)*Q(labels-3, 3)
    assert cube_genus.denominator == 1 and 4*cube_genus >= labels
assert 1+Q(6**2*(3*2-5),12)==4 and 1+Q(6**3*(3*3-5),12)==73
print(cases, "local order comparisons; 18 pairs of cover genus bounds")
