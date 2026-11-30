"""Exact prime-class and harmonic shell budgets for the two fixed quartics."""
from fractions import Fraction
from functools import cache
from math import gcd
from pathlib import Path
from runpy import run_path

F = Fraction
log_bounds = run_path(str(Path(__file__).resolve().parents[1]/'fixed-shift'/'check.py'))['log_bounds']
# numerator center, denominator, parameter class, reduced unit modulus, linear roots
families = {
    28:(1157,18816,59,1176,(-39,-31,-25,25,31,39)),
    20:(221,3200,11,200,(-21,-19,-11,-9,-1,1,9,11,19,21))}

@cache
def signed_counts(K,rad):
    C,D,v,reduced,roots = families[K]
    units = [u for u in range(reduced) if gcd(u,reduced)==1]
    missing = [0]*8
    for r in roots:
        coefficients = (4*r*(r*r-C),6*r*r-2*C,4*r)
        acc = 0
        passed = []
        for h,c in enumerate(coefficients,1):
            acc += c*(v-r)**h
            assert reduced % (D//gcd(D,acc)) == 0
            # Compare the signed correction against R=N^(h/4) at equality.
            boundary = h>rad or (h==rad and abs(c)**4>D**(4-h))
            good = set()
            for u in units:
                residue = -acc*pow(u,h+1,D)%D
                if 2*residue>D or (boundary and ((2*residue==D and c>0) or (residue==0 and c<0))):
                    good.add(u)
            passed.append(good)
        for mask in range(8):
            accepted = set().union(*(passed[i] for i in range(3) if mask & (1<<i)))
            missing[mask] += len(units)-len(accepted)
    return tuple(F(n,len(units)) for n in missing)

@cache
def shell_weights(rad,B):
    bottom = F(1,32)
    cuts = {bottom,B}|{F(i,i+1) for i in (1,2,3) if bottom<F(i,i+1)<B}
    for j in range(1,130):
        for edge in (F(4,j),rad/j):
            if bottom<edge<B:
                cuts.add(edge)
    nonlin = F(1,2**60)
    affine = [F(1,2**60)]+[F()]*7
    for lo,hi in zip(sorted(cuts),sorted(cuts)[1:]):
        beta = (lo+hi)/2
        active = int(4/beta)-max(1,int(rad/beta))
        mask = sum(1<<(h-1) for h in (1,2,3) if beta>F(h,h+1) and (h+1)*beta>rad)
        weight = log_bounds(hi/lo)[1]
        nonlin += weight/2**active
        affine[mask] += weight/2**(active-mask.bit_count())
    return nonlin,tuple(affine)

# family, radius in N, complete/partial sixth, all-row cutoff exponent, lower margin
cases = [(28,'1/4',0,'21/400','.50087'),(28,'1/4',0,'7/50','.41639'),
         (28,'3/8',0,0,'.21552'),(28,'3/8',0,'49/400','.09959'),
         (28,'2/5',0,'1/10','.06393'),(28,'167/400',0,'1/20','.00569'),
         (28,'1/4',2,'49/400','.35676'),(28,'3/8',2,'1/10','.04315'),
         (28,'31/80',2,'2/25','.01068'),(20,'1/4',0,0,'.35404'),
         (20,'1/4',0,'71/400','.11004'),(20,'101/400',0,'1/20','.00889')]
if __name__=='__main__':
    for K,radius,extra,cutoff,claimed in cases:
        rad,B = 4*F(radius),4*F(cutoff)
        q,weights = shell_weights(rad,F(1))
        linear = sum(a*b for a,b in zip(signed_counts(K,rad),weights))
        remain = 17 if K==20 else 16-extra
        margin = 1-(7+extra)*q-linear-(remain*shell_weights(rad,B)[0] if B else 0)
        assert margin>F(claimed),(K,radius,extra,cutoff,float(margin),claimed)
        print('K',K,'square radius',radius,'extra quadratic branches',extra,'low cutoff',
              cutoff,'relative lower bound',float(margin))
