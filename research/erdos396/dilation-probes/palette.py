"""Exact one-sided Kummer-bit detection game on rational interval cells."""
from fractions import Fraction
from functools import lru_cache
from itertools import count
import sys


def cell_masks(limit):
    # A lower source bit is x in [0,1/2). After scaling d its bit is
    # floor(2*d*x) modulo 2. Open cells suffice for odd-prime denominators.
    bounds=sorted({Fraction(a,2*d) for d in range(2,limit+1)
                   for a in range(d+1)})
    examples={}
    for a,b in zip(bounds,bounds[1:]):
        v=(a+b)/2
        mask=sum((1<<(d-2)) for d in range(2,limit+1)
                 if (2*d*v).__floor__()%2)
        examples.setdefault(mask,v)
    masks=[]
    for mask in sorted(examples,key=int.bit_count,reverse=True):
        if mask and not any(mask & ~b == 0 for b in masks):
            masks.append(mask)
    return masks,examples


def obstruction(limit,k):
    masks,example=cell_masks(limit)
    bybit=[[mask for mask in masks if mask & (1<<i)] for i in range(limit-1)]
    @lru_cache(None)
    def cover(rest,steps):
        if not rest:
            return ()
        if not steps:
            return None
        largest=max((rest & m).bit_count() for m in masks)
        if largest*steps<rest.bit_count():
            return None
        # Use the rarest uncovered multiplier as the branching pivot.
        pivot=min((len(bybit[i]),i) for i in range(limit-1) if rest & (1<<i))[1]
        cand=sorted(bybit[pivot],key=lambda m:(rest & m).bit_count(),reverse=True)
        for m in cand:
            after=rest & ~m
            if not after:
                return (m,)
            if steps>1:
                ans=cover(after,steps-1)
                if ans is not None:
                    return (m,)+ans
        return None
    witness=cover((1<<(limit-1))-1,k)
    return None if witness is None else [example[m] for m in witness]


def main(k,last):
    # First locate the threshold exponentially, then by monotonicity.
    a,b=1,4
    while b<=last and obstruction(b,k) is not None:
        a,b=b,2*b
    b=min(b,last)
    if obstruction(b,k) is not None:
        print("no threshold through", b, flush=True)
        return
    while a+1<b:
        m=(a+b)//2
        if obstruction(m,k) is None:
            b=m
        else:
            a=m
    print("free positions",k,"least maximum multiplier",b,
          "last obstruction",list(map(str,obstruction(b-1,k))),flush=True)


if __name__=='__main__':
    main(int(sys.argv[1]),int(sys.argv[2]))
