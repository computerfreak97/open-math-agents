"""Enclose two spectral-site failure budgets by largest-prime shells."""
from fractions import Fraction as F
from functools import lru_cache
from itertools import product
from math import ceil, floor
from eighth import local_mass, lo, hi, prior


@lru_cache(None)
def harmonic(a, b):
    return prior.log_bounds(b/a)


def rho_lower(u):
    return F(lo[ceil(u*prior.mesh)], prior.unit)


def rho_upper(u):
    return F(hi[floor(u*prior.mesh)], prior.unit)


@lru_cache(None)
def failure_integral(u):
    # v=1/t, density factor rho(u(1-1/v)), monotone nonincreasing in v.
    stop, sub = 42, 16
    lower, upper = F(0), F(1, stop*2**(stop-2))
    for k in range(ceil(u*sub), stop*sub):
        a, b = F(k,sub), F(k+1,sub)
        small, large = harmonic(a, b)
        rate = F(1, 2**(floor(a)-1))
        lower += small*rate*rho_lower(u*(1-1/b))
        upper += large*rate*rho_upper(u*(1-1/a))
    return lower, upper


def shell(u, v):
    base_lo = max(0,rho_lower(u)-rho_upper(v))
    base_hi = rho_upper(u)-rho_lower(v)
    fault_hi = max(0,failure_integral(u)[1]-failure_integral(v)[0])
    return base_lo, base_hi, fault_hi


def index_lift():
    # Expanding the endpoint prime labels gives back the original edge sum.
    tuples = [[(2,), (3,)], [(5,)], [(7,), (11,), (13,)]]
    representations = [(0,1,17),(0,1,19),(1,2,23),(0,2,29)]
    def entry(i,j,t,s,e):
        return (t[0]*e-s[0]*(i+j+1)) % 13 - 6
    direct = sum((i+1)*(j+1)*sum(entry(i,j,t,s,e)
                  for t in tuples[i] for s in tuples[j])
                 for i,j,e in representations)
    lifted = {}
    for i,j,e in representations:
        for t,s in product(tuples[i],tuples[j]):
            key = ((i,t),(j,s))
            lifted[key] = lifted.get(key,0)+entry(i,j,t,s,e)
    tested = sum((i+1)*(j+1)*val for ((i,t),(j,s)),val in lifted.items())
    assert direct == tested
    assert sum(v*v for v in lifted.values()) == sum(
        entry(i,j,t,s,e)*entry(i,j,t,s,f) for i,j,e in representations
        for k,l,f in representations if (k,l)==(i,j)
        for t,s in product(tuples[i],tuples[j]))
    return len(lifted)


if __name__ == "__main__":
    print("lifted vertex-pair entries and exact squared-norm replay", index_lift())
    shells = [shell(F(j,8),F(j+1,8)) for j in range(16,64)]
    shells.append((rho_lower(F(8)),rho_upper(F(8)),failure_integral(F(8))[1]))
    for cut in (None, 8, 6, 5, 4):
        survival = 1-17*local_mass(cut,1)[0] if cut else 1
        lower = sum(max(0,survival*a[0]*b[0]-a[2]*b[1]-a[1]*b[2])
                    for a in shells for b in shells)
        print("cutoff", "none" if not cut else "1/"+str(cut),
              "rigorous lower density", float(lower))
