"""Verify the exact leading digit using the Möbius product at one extra prime power."""
from itertools import combinations
from math import prod
def valuation(n,l):
 a=0
 while n%l==0:
  n//=l;a+=1
 return a
count=0
for ell in [3,5,7,11,13]:
 for h in [1,2,3]:
  for u in {ell**h-1,ell**h+1,2*ell**h-1,2*ell**h+1}:
   x=u if u%ell==1 else -u
   a=valuation(x-1,ell)
   for k in range(1,5):
    for ps in combinations([3,5,7,11,13,17,19],k):
     f=prod(p-1 for p in ps)
     cs=[valuation(p*p-1,ell) for p in ps]
     v=2*a+sum(cs)
     mod=ell**(v+1)
     yy=1
     for j in range(k+1):
      for ds in combinations(ps,j):
       z=(1+pow(u,2*prod(ds),mod))%mod
       yy=yy*(z if (k-j)%2==0 else pow(z,-1,mod))%mod
     middle=pow(u,f,mod)
     digit=pow(2,-1,ell)*((x-1)//ell**a)**2*prod((p*p-1)//ell**c for p,c in zip(ps,cs))
     assert (yy*pow(middle,-1,mod)-1-ell**v*digit)%mod==0,(ell,u,ps)
     count+=1
print('verified',count,'nonempty squarefree supports and local choices')
