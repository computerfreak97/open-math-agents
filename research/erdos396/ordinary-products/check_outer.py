from fractions import Fraction
from itertools import product
from math import gcd

count=0
for d in range(1,6):
 for A in (1,3,7):
  for p,q in ((11,13),(13,17),(17,19)):
   for i,j in ((1,2),(2,3),(4,5),(6,7)):
    if (p*q)%A==0 and A>1:continue
    roots=lambda a,mod: [u for u in range(1,mod) if gcd(u,mod)==1 and (A*u**d+9-a)%mod==0]
    ap=roots(i,p)
    aq=roots(j,q)
    crt=[u for u in range(1,p*q) if u%p in ap and u%q in aq]
    assert len(crt)==len(ap)*len(aq)
    for m in (1,2,5):
        seen=sum((m*y*z)%(p*q) in crt for y in range(1,p*q) if gcd(y,p*q)==1 for z in range(1,p*q) if gcd(z,p*q)==1)
        assert seen==(p-1)*(q-1)*len(crt)
        count+=1
print('unit pair and mixed-root tests',count)
for u in range(25,100):
 for v in range(1,8):
    a=Fraction(v,u)
    n=(2*u+v)//(2*v)
    assert abs(a-Fraction(1,n))<=Fraction(1,n*n)
print('continued-fraction denominator inequalities',75*7)
