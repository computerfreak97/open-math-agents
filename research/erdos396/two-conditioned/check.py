"""Rational density certificates for two prescribed rows and seventeen additional cuts."""
from fractions import Fraction as F
from math import floor, prod
from pathlib import Path
from importlib.util import spec_from_file_location, module_from_spec
from functools import lru_cache

library = Path(__file__).resolve().parents[1] / "fixed-shift" / "check.py"
spec = spec_from_file_location("fixed_shift", library)
prior = module_from_spec(spec)
spec.loader.exec_module(prior)
log_bounds = lru_cache(None)(prior.log_bounds)

def intensity(x):
    lower, upper = F(), F(1, 2**89)
    for d in range(1, 90):
        ratio = min(x, F(1, d)) * (d+1)
        if ratio > 1:
            l, h = log_bounds(ratio)
            lower += l / 2**(d-1)
            upper += h / 2**(d-1)
    return lower, upper

# The integral recurrence u*rho(u)=int_(u-1)^u rho(v)dv and monotonicity
# enclose each grid value by left and right sums, with outward rounding.
mesh = 5000
unit = 10**100
def dickman_table(max_u):
    lo = [unit]*(mesh+1)
    hi = lo[:]
    right = (mesh-1)*unit
    left = mesh*unit
    for j in range(mesh+1, max_u*mesh+1):
        lo.append(right//(j-1))
        hi.append((left+j-1)//j)
        right += lo[j]-lo[j-mesh+1]
        left += hi[j]-hi[j-mesh]
    return lo, hi
low, high = dickman_table(26)

def loss(u):
    # Campbell's formula at an atom t in a u-smooth partition; bound
    # rho(u*(1-t)) by the left grid endpoint evaluated at the largest t.
    total = F(high[(u-1)*mesh],unit*2**89)
    for d in range(u,90):
        t = F(1,d)
        total += (log_bounds(1+t)[1] * F(high[floor(u*(1-t)*mesh)],unit)
                  / 2**(d-1))
    return total

def prove(e,axis,s0,s1,mid,claim):
    e,s0,s1,mid=map(F,[e,s0,s1,mid])
    axis=[tuple(map(F,p)) for p in axis]
    ends=axis+[(s0-sum(v for _,v in axis),s1-sum(v for v,_ in axis))]
    assert all(a<b for a,b in ends)
    assert all(b<c for (_,b),(c,_) in zip(ends,ends[1:]))
    assert s1+F(1,3)<F(1,2) and s1+e+mid<F(1,2) and s1+3*e<F(1,2)
    cap=floor((1-s0)/e)
    assert (1-s0)/e!=cap
    c=1+F(cap,2)
    m=len(ends)
    # Weighted integer counts have a common envelope on the chosen sum slab.
    kbound=1/(m**m*prod(a for a,_ in ends))
    assert kbound!=floor(kbound)
    K=floor(kbound)
    M=prod((b-a)/b for a,b in axis)*(s1-s0)/ends[-1][1]
    tag_loss=sum(F(1,2**(floor(1/b)-1))for _,b in ends)
    lx,ux=intensity(e); ly=intensity(mid)[0]-ux
    assert ly>0
    bracket=(prior.dickman_lower(3*(1-s0))-intensity(F(1,3))[1]
             -17*ux-tag_loss+(18*lx)**2/2+(18*lx)*ly/2-c*(18*ux)**3/6)
    best,u=max((M*(F(low[k*mesh],unit)*bracket-loss(k))/K,k)
               for k in range(5,26))
    print("cutoff",float(e),"center u",u,"relative lower",float(best),
          "receiver margin",float(bracket),"tag cap",K,flush=True)
    assert best>F(claim)
    return best

if __name__=="__main__":
    prove(".1",[(".06667",".08255")],".16512",".16666",".23","1.55e-25")
    prove(".106",[(".03990",".04983"),(".04986",".05821")],".16628",".16666",".225","3.30e-30")
    prove(".1075",[(".05048",".05368"),(".05370",".05646")],".166635",".166665",".2257","3.23e-40")
    prove(".10765",[(".0325",".035"),(".0375",".040"),(".0425",".045")],".16665",".166665",".2256","4.56e-45")
    prove(".1077",[(".0377",".0381"),(".0392",".0396"),(".0420",".0424")],".166664",".166666",".2256","6.30e-53")
