from itertools import combinations
from math import gcd,isqrt
from functools import lru_cache
from sympy import divisors
from fractions import Fraction
import sys,json
C=70020105129170771310930252

@lru_cache(maxsize=None)
def factors(n):
 return tuple(int(i) for i in divisors(n) if i*i<=n)
def square(n):return n>=0 and isqrt(n)**2==n
def one(i,j,k,B):
 d=j-i;h=k-i;result=set();const=4*h*(d-h)
 for b in range(1,B+1):
  N=abs(const)*b*b
  for f in factors(N):
   g=N//f
   if (f+g)%2:continue
   x=(g-f)//2 if const>0 else (g+f)//2
   for a in (x-(2*h-d)*b,-x-(2*h-d)*b):
    if a<=0 or gcd(a,b)!=1:continue
    v=(a-d*b)**2+4*a*b*(C-i)
    if square(v):result.add(Fraction(a,b))
 return result
if __name__=='__main__':
 B=int(sys.argv[1]);tested=0;out=[]
 for slots in combinations(range(19),3):
  if 18 not in slots:continue
  for ii,jj in combinations(slots,2):
   kk=next(n for n in slots if n not in (ii,jj))
   vals=one(ii,jj,kk,B);tested+=1
   if vals:out.append([slots,ii,jj,list(map(str,sorted(vals)))])
 print('complete signed distance denominator',B,'labelled incoming triples',tested,'hits',out,flush=True)
