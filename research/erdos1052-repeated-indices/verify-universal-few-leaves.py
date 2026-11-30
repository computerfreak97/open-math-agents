"""Exact certificate for the modulo-15 unary transfer and the nonlinear bound."""
from fractions import Fraction as F

residues = [1, 2, 4, 7, 8, 11, 13, 14]
caps = [624, 674, 10, 398, 533, 696, 579, 10]
u, v = F(54526, 100000), F(38242, 100000)
z, scale, threshold = F(1, 10**12), 10**8, 1000
assert u**8 * 2**7 > 1 and v**8 * 3**7 > 1
assert u / (1-u) / (1-v) < 2
row = dict.fromkeys(residues, F(0))
for b in range(1, 5):
    for j in range(5):
        weight = u**b / (1-u**4)
        if j:
            weight *= v**j / (1-v**4)
        multiplier = 2**b * 3**j
        for y, cap in zip(residues, caps):
            x = (multiplier*y-1) % 15
            if x in row:
                row[x] += weight * cap

distortion = F(2*threshold, 2*threshold-1)
for x, cap in zip(residues, caps):
    slack = cap - distortion * row[x]
    assert slack >= 9
    print(f'residue {x:2d}: scaled unary headroom >= {int(1000*slack)}/1000')
all_children = F(sum(caps), scale) + threshold*z
fork = 4*all_children**2/(1-all_children)
initial = 4*(1+threshold)*z
assert initial + fork < F(8, scale)
print('all unary, endpoint and fork bounds pass')
assert F(3,4)**16 * 2**7 >= 1 and F(2,3)**16 * 3**7 >= 1
large_terminal_tail = F(18, 2**49)
assert initial + fork + large_terminal_tail < F(9, scale)
print('distinct-terminal endpoint 7/8 passes')
