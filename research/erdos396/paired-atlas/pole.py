"""Compare rational rank-one elliptic quotients with a common pole."""
from functools import lru_cache
from itertools import combinations
from pathlib import Path
import sys

from sage.all import EllipticCurve, GF, Infinity, PolynomialRing, QQ, Qp, ZZ, pari, prod

sys.path.insert(0,str(Path(__file__).resolve().parent.parent/'paired-third'))
from local_heights import Refine, minimal_height, non_square, valuation

ring = PolynomialRing(QQ,'z')
z = ring.gen()


@lru_cache(None)
def quotient(form, indices, pole):
    a,h = form
    center = QQ(h)/a
    c = ZZ(prod(a*j+h for j in indices)).squarefree_part()
    poly = ring(c*prod(1+(j-pole)*z for j in indices if j != pole))
    d,b1,b2,b3 = poly.list()
    E = EllipticCurve([0,b2,0,b3*b1,b3**2*d])
    z0 = 1/(center+pole)
    P = E(b3*z0,b3*QQ(poly(z0)).sqrt())
    assert P.order() == Infinity
    return E,P,b3


def check_away(form, indices, first, second, pole):
    models = [quotient(form,q,pole) for q in (first,second)]
    minimal = [E.minimal_model() for E,_,_ in models]
    changes = [E.isomorphism_to(m).tuple() for (E,_,_),m in zip(models,minimal)]
    scales = [a for E,P,a in models]
    a,h = form
    z0 = 1/(QQ(h)/a+pole)
    support = ZZ(2*prod(i-j for i,j in combinations(set(first)|set(second),2))).prime_divisors()
    for q in support:
        K = Qp(q,38)

        def at(x, inverse):
            values = [((x+j-pole) if inverse else 1+(j-pole)*x)/(a*j+h) for j in indices]
            if any(non_square(v*w,q) for v,w in combinations(values,2)):
                return None
            if inverse:
                deep = all(s.valuation(q)-x.valuation() < min(r.valuation(q),2*u.valuation(q))
                           for s,(u,r,_,_) in zip(scales,changes))
                if deep:
                    return (scales[1].valuation(q)-scales[0].valuation(q)
                            +2*changes[0][0].valuation(q)-2*changes[1][0].valuation(q))
                valuation(x)
                x = 1/x
            return (minimal_height(minimal[0],changes[0],scales[0]*x,q)
                    -minimal_height(minimal[1],changes[1],scales[1]*x,q))

        expected = at(K(z0),False)
        assert expected is not None
        todo = [(0,0,False),(0,1,True)]
        while todo:
            residue,depth,inverse = todo.pop()
            try:
                value = at(K(residue).add_bigoh(depth),inverse)
                if value is None or value == expected:
                    continue
                assert depth < 5,(q,residue,depth,value,expected)
            except Refine:
                assert depth < 16
            todo.extend((residue+j*q**depth,depth+1,inverse) for j in range(q))


def expansions(form, indices, pole, p, primitive_integral):
    E,P,a = quotient(form,indices,pole)
    center = QQ(form[1])/form[0]
    x,y = P.xy()
    assert E.discriminant().valuation(p) == 0 and E.is_ordinary(p)
    assert all(v.valuation(p) == 0 for v in (a,y,center+pole))
    m = E.change_ring(GF(p))(P).order()
    assert m % p
    K = Qp(p,20)
    Q = m*P
    formal_log = E.formal_group().log(prec=28).truncate()
    log0 = formal_log(-K(Q[0]/Q[1]))/m
    minimal = E.minimal_model()
    height = minimal.padic_height(p,14)(E.isomorphism_to(minimal)(P))
    alpha = height/log0**2
    c = (4*E.a2()-E.padic_E2(p,14,check_hypotheses=False))/12
    integral = primitive_integral(E,E.change_ring(K)(P),p,m,14) + c*log0
    first = 2*(integral-alpha*log0)
    second = c-alpha
    w = -a/((center+pole)**2*2*y)
    assert w.valuation(p) == 0
    assert first.valuation() >= 0 and second.valuation() >= -1
    assert first.precision_absolute() >= 1 and second.precision_absolute() >= 0
    residue = GF(p)
    return residue(first*w),residue(p*second*w*w)
