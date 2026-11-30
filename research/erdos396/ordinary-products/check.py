import math
from itertools import product
from scipy.special import bdtr

def valuation(n,p):
    e=0
    while n%p==0:
        e+=1
        n//=p
    return e

def carries(n,p):
    total=0
    q=p
    while q<=2*n:
        total+=2*(n%q)>=q
        q*=p
    return total

def legendre(n,p):
    result=0
    while n:
        n//=p
        result+=n
    return result

def demand(r,D,b):
    # Exact beta shell endpoints. Entries with zero tail can be skipped.
    return r*sum(math.log1p(1/k)*bdtr(D*b-1,k-D,.5) for k in range(r*D,2*r*D))

checks=0
for r in (2,3,4):
 for v in product(range(1,5), repeat=r):
  for D in (1,2,3):
   L=[1+15*t for t in v]
   N=3+16*math.prod(L)**D
   assert (N-19)%15==0
   for p in (2,3,5,7,11,13,17,19,23,29,31):
    assert carries(N,p)==legendre(2*N,p)-2*legendre(N,p)
    assert valuation(N-3,p)==valuation(16,p)+D*sum(valuation(a,p) for a in L)
    checks+=1
print('seed, valuation and Legendre comparisons',checks)
for r,D in ((3,1),(3,2),(6,1),(6,3),(20,1)):
 for b in range(1,r+1):
    for k in range(r*D,2*r*D):
        n=k-D
        tail=sum(math.comb(n,s) for s in range(min(D*b,n+1)))/2**n
        assert abs(tail-bdtr(D*b-1,n,.5))<1e-12 if D*b-1<=n else tail==1
print('small shell probabilities agree with exact binomial arithmetic')
for r in (1000,10000,100000):
 D=1
 # Use the sharpened normal-tail centering, retaining absolute convergence
 # for sample sizes where the asymptotic log-log centering is still slow.
 from scipy.optimize import brentq
 from scipy.special import ndtr
 z=brentq(lambda z: math.sqrt(r)*(math.exp(-z*z/2)/math.sqrt(2*math.pi)-z*ndtr(-z))-1,.01,10)
 b=math.floor((r-math.sqrt(r)*z)/2)
 mean=demand(r,D,b)
 print('r',r,'b',b,'giant-failure mean',round(mean,8),'zero probability',round(math.exp(r*math.log1p(-mean/r)),8))
