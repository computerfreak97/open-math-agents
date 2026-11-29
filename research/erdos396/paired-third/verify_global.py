"""Check the eight all-height inherited-squareclass exclusions in SageMath."""
import hashlib
import json
import sys
from pathlib import Path
from sage.all import *
from sage.repl.preparse import preparse
from models import model, certified_disk
from local_heights import check as check_away

SOURCE_DIGEST = '0ffc203aea0c27de5d55419931c406bad1f8590a82a5f0f9c64ea5dd5388220b'


def specialize(source):
    # Evaluate the published BP expansion at our rational point in its own disk.
    # BP Theorem 2.3 allows any infinite-order point on the elliptic quotient.
    changes = {
        'P1min = E1min.gens()[0]':
            'P1min = E1.isomorphism_to(E1min)(E1(a6*qa^2,a6*ka))',
        'P2min = E2min.gens()[0]':
            'P2min = E2.isomorphism_to(E2min)(E2(a0/qa^2,a0*ka/qa^3))',
        'D = Dnew': 'D = [Hp(qa,ka,1)]',
        'Q = Q_lift(HK, P, p)': 'Q = HK(qa,ka,1)',
    }
    for old,new in changes.items():
        assert source.count(old) == 1
        source = source.replace(old,new)
    # The omitted suffix tabulates all roots. We only use the authors' series
    # and certified tail estimate, then intersect the reductions for two curves.
    source = source.split('        for l in range(size_Omega):')[0]
    assert 'epsilon = min' in source
    return preparse(source+'\n        return rho,epsilon\n')


def reduced_height(source, form, m, p, precision):
    b,c,kx,ky,f,es,points,_ = m
    assert all(E.has_good_reduction(p) and E.is_ordinary(p) for E in es)
    for E,P in zip(es,points):
        minimal = E.minimal_model()
        image = E.isomorphism_to(minimal)(P)
        assert image.order() == Infinity
        rank_data = pari.ellrank(minimal.pari_curve(),0,[list(image.xy())])
        assert rank_data[0] == rank_data[1] == 1, rank_data
    env = dict(globals(),qa=kx,ka=ky)
    exec(source,env)
    rho,epsilon = env['quadratic_chabauty_bielliptic'](f,ZZ(p),ZZ(precision),Omega=[0])
    M = rho.prec()
    bound = M - floor(log(M)/log(p)) - floor(log(M-1)/log(p)) + epsilon
    shift = QQ(form[1])/form[0]
    derivative = kx/2*(1/(shift+b)-1/(shift+c))
    assert derivative.valuation(p) == 0
    v = min(rho[i].valuation() for i in range(1,M))
    assert bound > v and all(rho[i].precision_absolute() > v for i in range(1,M))
    fp = GF(p)
    out = [0] + [fp(rho[i]/QQ(p)**v)*fp(derivative)**i for i in range(1,M)]
    return PolynomialRing(fp,'T')(out)


def main():
    source = Path(sys.argv[1]).read_bytes()
    assert hashlib.sha256(source).hexdigest() == SOURCE_DIGEST
    source = specialize(source.decode())
    cases = json.loads(Path(__file__).with_name('certificates.json').read_text())
    for i,case in enumerate(cases):
        if len(sys.argv) > 2 and int(sys.argv[2]) != i:
            continue
        forms,missing = case['forms'],case['missing']
        for branch in case['branches']:
            anchor,p = branch['anchor_form'],branch['prime']
            certified_disk(forms,missing,anchor,p)
            common = set(range(p))
            simple = False
            for curve in branch['curves']:
                m = model(forms[anchor],curve['offset_sets'])
                check_away(forms[anchor],missing,m)
                h = reduced_height(source,forms[anchor],m,p,12)
                assert h == h.parent()(curve['height_coefficients'])
                common &= {int(z) for z in h.roots(multiplicities=False)}
                simple |= bool(h[1])
            assert common == {0} and simple
            print('verified',forms,anchor,p,flush=True)


if __name__ == '__main__':
    main()
