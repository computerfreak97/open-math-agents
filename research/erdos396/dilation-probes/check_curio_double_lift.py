"""Exact arithmetic for the double norm factorization and the alternative Curio lift."""
from collections import Counter
from fractions import Fraction as F
from math import isqrt
import sympy as sp

s = sp.Symbol("s")
m, n = 9050841, 6582140
u, r = F(m, n), F(8027, 5813)
assert u*u*r*r*(r*r-1)+24*u*r*r == 73*(r*r-1)
M, z0 = 2*m*n*288, 30038335906984021
assert (z0*z0-m*m-73*n*n-34*m*n) % M == 0
t = 6+(s*s - m*m - 73*n*n)/(2*m*n)
P = sp.Poly(sp.cancel(((t*t-109)**2-144)/3456), s, domain=sp.QQ)
labels = [[g for g,e in sp.factor_list(P-j)[1] for _ in range(e)] for j in range(19)]
assert len(set(g for row in labels for g in row)) == sum(map(len,labels))
print("alternative lift",m,n,r,"input root",z0,"modulus",M)
for rows in (labels[:4],labels):
    all_f = [g for row in rows for g in row]
    print("fibers",len(rows),"degrees",sorted(Counter(g.degree() for g in all_f).items()))
    assert all(g.degree()>=2 for g in all_f)
    for g in all_f:
        if g.degree() == 2:
            assert all(P.diff().rem(g**h).degree()>=h for h in range(1,8))
        else:
            assert all(P.diff((s,h)).rem(g).degree()>0 for h in range(1,8))
    print("all seven jet tests at each label passed")

old_u, old_s, seed = F(73,90),1061,456503
assert (73*old_s**2-7093)//180 == seed
v = F(1,114122)
assert (v+9)**2 == v*v+2*v*(seed-6)+73
assert (old_u*old_s)**2 == old_u**2+2*old_u*(seed-6)+73
assert old_u/v == F(20827265,225)
print("one-branch conic seed",seed,old_u*old_s,v+9,"square class",20827265)

# The ternary comparison conic of the first two double lifts has no primitive
# solution modulo 7^2.  A nonzero vector modulo 7 would be primitive.
A,B,C = u, -old_u, -(old_u-u)*(old_u*u-73)
den = sp.ilcm(*(z.denominator for z in (A,B,C)))
coeff = [int(z*den) for z in (A,B,C)]
gcd = sp.igcd(*coeff)
coeff = [a//gcd for a in coeff]
def permitted(x,y,z):
    return (coeff[0]*x*x+coeff[1]*y*y+coeff[2]*z*z)%49==0
assert not any(permitted(x,y,z) and any(h%7 for h in (x,y,z))
               for x in range(49) for y in range(49) for z in range(49))
print("comparison conic modulo 49 has no primitive zero", [a%49 for a in coeff])
