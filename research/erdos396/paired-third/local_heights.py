"""Exhaust the non-p height differences on the six simultaneous square conditions."""
from sage.all import Qp, ZZ


class Refine(Exception):
    pass


def valuation(z):
    v = z.valuation()
    if v >= z.precision_absolute():
        raise Refine
    return v


def unit(z):
    return z.valuation() <= 0 and valuation(z) == 0


def non_square(z, p):
    if z.valuation() >= z.precision_absolute():
        return False
    if z.valuation() % 2:
        return True
    enough = 3 if p == 2 else 1
    return z.precision_relative() >= enough and not z.is_square()


def minimal_height(curve, change, x, p):
    u, r, _, _ = change
    X = (x-r)/u**2
    if X.valuation() < 0:
        return -valuation(X)
    a1, _, _, _, _ = curve.a_invariants()
    b2, b4, b6, b8 = curve.b_invariants()
    B2 = 4*X**3+b2*X**2+2*b4*X+b6
    if B2.valuation() <= 0 and valuation(B2) <= 0:
        return ZZ(0)
    # In Silverman's formula, B=2Y+a1*X+a3, and 2A=6X^2+b2*X+b4-a1*B.
    # At 2 the unique nonzero residue decides whether the two integral terms in A cancel.
    half = ZZ(2).valuation(p)
    low = B2.valuation()/2
    if low <= half and B2.valuation() >= B2.precision_absolute():
        raise Refine
    if unit((6*X**2+b2*X+b4)/2) != (a1.valuation(p)+low == half):
        return ZZ(0)
    if curve.c4().valuation(p) == 0:
        N = curve.discriminant().valuation(p)
        m = (N if B2.valuation() >= N else valuation(B2))/2
        return -m*(N-m)/N
    C = 3*X**4+b2*X**3+3*b4*X**2+3*b6*X+b8
    if C.valuation() >= 3*low and B2.valuation() < B2.precision_absolute():
        return -valuation(B2)/3
    if C.valuation() < 3*low:
        return -valuation(C)/4
    raise Refine


def local_values(form, missing, model, p):
    a, h = form
    b, c, kx, _, f, es, _, _ = model
    s = lambda j: a*j+h
    minimal = [E.minimal_model() for E in es]
    changes = [E.isomorphism_to(e).tuple() for E,e in zip(es,minimal)]
    K = Qp(p,40)
    def value(x, inverse):
        for j in missing:
            if j in (b,c):
                continue
            L = s(c)*(b-j)
            M = s(b)*(j-c)/kx**2
            z = (L*x**2+M if inverse else L+M*x**2)/(s(j)*(b-c))
            if non_square(z,p):
                return None
        i, j = (1,0) if inverse else (0,1)
        small, large = (f[0],f[6]) if inverse else (f[6],f[0])
        w1 = minimal_height(minimal[i],changes[i],small*x**2,p)
        u,r,_,_ = changes[j]
        # The far image can approach infinity. In that case the pole valuation
        # cancels the explicit logarithm, even in the chart containing x=0.
        if large.valuation(p)-2*x.valuation() < min(r.valuation(p),2*u.valuation(p)):
            w = -w1+2*u.valuation(p)-large.valuation(p)
        else:
            xv = valuation(x)
            w = -w1+minimal_height(minimal[j],changes[j],large/x**2,p)-2*xv
        return -w if inverse else w
    target = value(K(kx),False)
    stack = [(0,0,False),(0,1,True)]
    while stack:
        residue, depth, inverse = stack.pop()
        try:
            result = value(K(residue).add_bigoh(depth),inverse)
        except Refine:
            assert depth < 15
            stack.extend((residue+k*p**depth,depth+1,inverse) for k in range(p))
            continue
        assert result in (None,target), (p,residue,depth,result,target)


def check(form, missing, model):
    f, bare = model[4], model[7]
    for p in sorted(set(f.discriminant().support()) | set((f[0]*f[6]).support())):
        if p > 2 and (bare[6]*bare.discriminant()).valuation(p) == 0:
            # The original sextic becomes isomorphic to the bare model after
            # adjoining square roots of the x and y scalars. Apply BP Prop. 2.6.
            continue
        local_values(form,missing,model,p)
