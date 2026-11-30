from fractions import Fraction as F
from itertools import product

for k in range(3,20):
    degree, cover = 2**(k-2), 3**k
    lines, blown = 2**k, 2**(k-1)
    nodes = k*blown
    e_square = degree*(k*k-7*k+16)//2
    c2 = cover*(e_square+blown) - (cover-cover//3)*(2*lines-2*nodes) - (cover-cover//9)*nodes
    c1 = cover*((k-F(7,3))**2*degree-F(blown,9))
    assert c1.denominator == 1
    assert (c1+c2)%12 == 0
    assert c1-c2 == F(9*k*k-37*k+10,18)*cover*degree
    if k==4: assert (c1,c2)==(828,720)
for k in range(3,9):
    signs=set(product((1,-1),repeat=k))
    for s in signs:
        assert tuple(-v for v in s) in signs
        for j in range(k):
            t=tuple(v if i!=j else -v for i,v in enumerate(s))
            assert t in signs and t!=s and t!=tuple(-v for v in s)
print("17 Chern pairs, local inertia checks for 504 sign vectors")
a = 3*1332 / (F(2)-F(1332,828))
assert a == 10212 and 3*a/4 == 7659
