"""Rational enclosures of the biased-split entropy, weights and first-power margins."""
from fractions import Fraction as F
from itertools import combinations
from math import prod
from eighth import local_mass, lo, prior


def verify_split(q):
    r = 1-q
    for size in range(10):
        total = F(0)
        for k in range(size+1):
            for selected in combinations(range(size), k):
                selected = set(selected)
                weight = prod(q if i in selected else r for i in range(size))
                assert weight == q**k*r**(size-k)
                total += weight
        assert total == 1


if __name__ == "__main__":
    q, r, tau = F(33,50), F(17,50), F(1,10000)
    assert q + r == 1
    verify_split(q)
    verify_split(r)
    logq_lo, logq_hi = prior.log_bounds(1/q)
    logr_lo, logr_hi = prior.log_bounds(1/r)
    topq = 1-q-q*logq_lo+tau*logq_hi
    topr = 1-r-r*logr_lo+tau*logr_hi
    entropy_lower = 2*F(17,20)*(q*logq_lo+r*logr_lo)
    candidate_decay = 1-4*topq-2*topr
    assert entropy_lower > F('1.08')
    assert 2*topq < F('.132') < F('.14') < F('.15') < candidate_decay
    print("two-redraw entropy lower", float(entropy_lower))
    print("Cauchy diagonal exponent upper", float(2*topq))
    print("full candidate decay lower", float(candidate_decay))
    for cells, u, claimed in [(4,7,'3.71e-14'), (5,5,'2.66e-8')]:
        smooth = F(lo[u*prior.mesh],prior.unit)
        outer = local_mass(cells,1)[0]
        loss = local_mass(u,1)[1]
        lower = smooth*(smooth*(1-17*outer)-2*loss)
        assert lower > F(claimed)
        print("cutoff 1/"+str(cells), "exterior normalized loss upper",
              float(17*outer), "joint lower", float(lower))
