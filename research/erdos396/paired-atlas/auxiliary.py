"""Reduce a rational rank-one Mordell–Weil group modulo an auxiliary prime."""
from sage.all import GF, Qp, QQ, ZZ

from pole import quotient


def restrict(form, indices, endpoint_forms, quartet, pole, p, q, residues):
    E,P,a = quotient(form,quartet,pole)
    Ep = E.change_ring(GF(p))
    assert Ep.order() % p and q != p
    m = Ep(P).order()
    K = Qp(p,14)
    R = m*P
    log = E.formal_group().log(prec=20).truncate()(-K(R[0]/R[1]))/m
    assert log.valuation() == 1
    center = QQ(form[1])/form[0]
    w = -a/((center+pole)**2*2*P[1])
    assert w.valuation(p) == 0
    fp = GF(p)
    scalars = {t:int(1+fp(w)*t/fp(log/p)) for t in residues}
    assert E.discriminant().valuation(q) == 0
    assert all((form[0]*j+form[1])%q for j in indices)
    assert P[0].denominator()%q and P[1].denominator()%q
    k = GF(q)
    Eq = E.change_ring(k)
    order = Eq.order()
    assert order.valuation(p) == 1
    cofactor = order//p
    image = cofactor*Eq(P)
    assert image
    logs = {i*image:i for i in range(p)}
    assert len(logs) == p
    squares = {i*i%q for i in range(q)}
    endpoints = [n for n in range(q) if all((a*n+b)%q in squares for a,b in endpoint_forms)]
    values = [form[0]*j+form[1] for j in indices]

    def possible(t):
        if t is None:
            chars = {s%q in squares for s in values}
            return (bool(endpoints) and chars <= {True}) if endpoint_forms else len(chars) == 1
        for sign in (False,True):
            def agrees(v):
                v %= q
                return v == 0 or (v in squares) == sign
            if all(agrees(s*(j+t)) for j,s in zip(indices,values)):
                if not endpoint_forms or any(agrees(t+n) for n in endpoints):
                    return True
        return False

    seen = set()
    for t in [None,*range(q)]:
        if not possible(t):
            continue
        if t is not None and (t+pole)%q == 0:
            seen.add(0)
            continue
        x = k(0) if t is None else k(a)/k(t+pole)
        for point in Eq.lift_x(x,all=True):
            seen.add(logs[cofactor*point])
    return {t for t,i in scalars.items() if i in seen}
