"""Replay the partial six-row estimates and the reflected incoming CRT class."""

from fractions import Fraction as F
from math import gcd
from pathlib import Path
from runpy import run_path

from sympy import Poly, Symbol, factor_list

HERE = Path(__file__).resolve().parent
prior = run_path(str(HERE/'check.py'))
log_bounds, vp, seed = prior['logs'], prior['vp'], prior['sample']
D = 18816


def log_range(x):
    # The referenced Taylor bounds take an argument in [1,2].
    twos = 0
    while x > 2:
        x /= 2
        twos += 1
    small, large = log_bounds(x)
    low_two, high_two = log_bounds(F(2))
    return small + twos*low_two, large + twos*high_two


def cost_below(b):
    total = F(1, 2**180)
    for h in range(1, 190):
        lo = F(4, h+2)
        hi = min(b, F(4, h+1))
        if lo < hi:
            total += log_range(hi/lo)[1]/2**h
    return total


def signs():
    t = Symbol('t')
    selected = {3, 4, 5, 10, 15, 18}
    roots, quadratics, count = [], [], 0
    for j in range(19):
        fac = factor_list((t*t-1157)**2+71*28**2-D*j)[1]
        for f, e in fac:
            assert e == 1
            count += 1
            if j in selected:
                form = Poly(f,t)
                if form.degree() == 1:
                    roots.append(-int(form.nth(0)))
                else:
                    assert form.degree() == 2
                    quadratics.append(-int(form.nth(0)))
    assert count == 29 and len(quadratics) == 9 and 1185 in quadratics
    assert sorted(roots) == [-39, -31, -25, 25, 31, 39]
    units = [i for i in range(1176) if gcd(i,1176)==1]
    data = {}
    for root in roots:
        bad = set(units)
        residue = 0
        counts = []
        for h, coefficient in enumerate((4*root*(root**2-1157), 6*root**2-2314, 4*root), 1):
            residue += coefficient*(59-root)**h
            def fails(u):
                phase = -residue*pow(u, h+1, D) % D
                return not (2*phase>D or (2*phase==D and coefficient>0)
                            or (phase==0 and coefficient<0))
            bad = {u for u in bad if fails(u)}
            counts.append(F(len(bad),len(units)))
        data[root] = counts
    assert sum(row[-1] for row in data.values()) == F(2,7)
    return data


def constants():
    smooth = F(56,99)*log_range(F(10,7))[0]-F(5,33)
    assert smooth > F(5024037,10**8)
    data = signs()
    weights = [log_range(F(8,7))[1]/32+log_range(F(7,6))[1]/16,
               log_range(F(9,8))[1]/4,
               log_range(F(16,15))[1]/2+log_range(F(5,4))[1]]
    affine = {r: cost_below(F(1,2)) + sum(c*v for c,v in zip(row,weights))
              for r,row in data.items()}
    rows = [(.981,.3,[],.00079),(.985,.4,[],.00193),(.99,.44,[],.00397),
            (.995,.47,[],.00294),(.998,.48,[],.0058),
            (.995,.44,[-25,-31,-39],.01172),
            (.998,.36,[-25,-31,-39,31],.00563),
            (.999,.37,[-25,-31,-39,39],.00159)]
    for s,b,extra,goal in rows:
        s,b,goal = [F(str(x)) for x in (s,b,goal)]
        margin = (smooth - F(71,28)*log_range(1/s)[1] - 29*cost_below(b)
                  - sum(affine[r] for r in extra))
        assert margin > goal
        print(s,b,extra,float(margin))
    # An illustrative divisor-box certificate at sigma=.92.
    s,mu0,mu1,a0,a1,level,c = map(F,['.92','1.084','1.088','.17','.175','.18','.001'])
    assert 2-s < mu0 < mu1 and mu1-s < a0 < a1 < level < 1-3*mu1/4
    assert (level-a1)/c > 3


def reflected_seed():
    _, output, derivative = prior['source_data'](prior['CASES'][1])
    parameter, period = 0, 1
    exponents = {}
    for p in seed['PRIMES']:
        e = 5*sum(row.get(p,0) for row in seed['ROWS'])
        j = 10 if p==7 else 18
        if p not in (2,7):
            s = vp(53200,p)
            q = p**(e-s+1)
            z = -pow(224,-1,q) % q
        else:
            s = vp(derivative(0),p)
            q = p**(e-s+1)
            z, h = 0, 1
            while h<q:
                h=min(q,p if h==1 else h*h)
                z=(z-(output(z)-j)//p**s*pow(derivative(z)//p**s,-1,h))%h
        z=(z+p**(e-s))%q
        parameter += period*((z-parameter)*pow(period,-1,q)%q)
        period *= q
        exponents[p] = e,j
    t=59+D*parameter
    n=output(parameter)
    for p,(e,j) in exponents.items():
        assert vp(n-j,p)==e
        expected=(2 if p==2 else 1 if p==7 else e+vp(D,p)-vp(53200,p))
        assert vp(t+25,p)==expected
    print(f'{len(exponents)} source primes, {period.bit_length()}-bit exact class')


if __name__=='__main__':
    constants()
    reflected_seed()
