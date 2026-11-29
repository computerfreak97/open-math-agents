from math import prod, factorial,comb,ceil,floor
from fractions import Fraction as Q
import collections
from pathlib import Path
N=18
nodes=[(),(0,18),(0,9,18),(0,4,13,18),(0,3,9,15,18),(0,2,6,12,16,18),(0,1,5,9,13,17,18),(0,1,3,7,11,15,17,18),(0,1,3,6,9,12,15,17,18),(0,1,2,5,7,11,13,16,17,18)]
weights=[tuple(Q(factorial(r),prod(i-j for j in S if j!=i))for i in S)for r,S in enumerate(nodes)]
bounds=[N*sum(max(v,0)for v in ws) for ws in weights]
def classify(d):
    ans=[]
    reached=collections.Counter()
    def descend(r,hs,coeff):
        reached[r]+=1
        if r==0:
            if max(hs)-min(hs)<=N:
                for c in range(-min(hs),N-max(hs)+1):
                    ans.append((c,*reversed(coeff)))
            return
        center=-sum(hs[i]*v for i,v in zip(nodes[r],weights[r]))
        for a in range(ceil(center-bounds[r]),floor(center+bounds[r])+1):
            if r==d and a<=0:continue
            descend(r-1,[h+a*comb(i,r)for i,h in enumerate(hs)],coeff+[a])
    descend(d,[0]*(N+1),[])
    return ans,reached
if __name__=='__main__':
    for d in range(2,10):
        ans,reached=classify(d)
        classes=collections.defaultdict(list)
        for a in ans:
            classes[a[1:]].append(a[0])
        print(d,len(ans),dict(reached),'classes',len(classes))
        if d==9:
            for c,zero in classes.items():
                print(zero,c)
