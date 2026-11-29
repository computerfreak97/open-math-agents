"""Recompute two 11-adic height equations, with the Bianchi–Padurariu source."""
import hashlib
import sys
from pathlib import Path
from sage.all import EllipticCurve, GF, Infinity, PolynomialRing, QQ, ZZ, floor, log, pari
sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "paired-third"))
from models import model
from local_heights import check as check_away
import verify_global as parent
from verify_global import specialize, SOURCE_DIGEST

I = (-17,-13,-5,11,13)
P = 11


def reduced_height(source, b, c, expected):
    common = tuple(j for j in I if j not in (b,c))
    m = model((0,1), [(*common,b),(*common,c)])
    _, _, x0, y0, f, curves, points, _ = m
    assert f.discriminant().valuation(P) == 0 and (f[0]*f[6]).valuation(P) == 0
    for E, point in zip(curves, points):
        assert E.has_good_reduction(P) and E.is_ordinary(P) and point.order() == Infinity
        emin = E.minimal_model()
        image = E.isomorphism_to(emin)(point)
        rank = pari.ellrank(emin.pari_curve(), 0, [list(image.xy())])
        assert rank[0] == rank[1] == 1
    check_away((0,1),I,m)
    env = dict(vars(parent),qa=x0,ka=y0)
    exec(specialize(source),env)
    rho,epsilon = env["quadratic_chabauty_bielliptic"](f,ZZ(P),ZZ(12),Omega=[0])
    n = rho.prec()
    tail = n - floor(log(n)/log(P)) - floor(log(n-1)/log(P)) + epsilon
    val = min(rho[i].valuation() for i in range(1,n))
    assert val == 1 and tail >= 9 and all(rho[i].precision_absolute()>val for i in range(1,n))
    # Relative to the infinity slope parameter s=A/H the derivative of the
    # square root of (1+bs)/(1+cs) at s=0 is (b-c)/2.
    deriv = x0*QQ(b-c)/2
    assert deriv.valuation(P)==0
    fp = GF(P)
    polynomial = PolynomialRing(fp,"T")([0]+[fp(rho[i]/QQ(P)**val)*fp(deriv)**i for i in range(1,n)])
    assert polynomial == polynomial.parent()(expected)
    print("signed pair",b,c,"reduced height",polynomial,"tail",tail,flush=True)
    return polynomial


def main():
    source = Path(sys.argv[1]).read_bytes()
    assert hashlib.sha256(source).hexdigest()==SOURCE_DIGEST
    squares = {j*j%P for j in range(P)}
    for t in range(P):
        assert not any(all((t+j)%P==0 or (((t+j)%P in squares)==square)
                           for j in I) for square in (True,False))
    # Two auxiliary four-index rank-zero cases of the signed outer audit.
    for a,b,c,d in [(-19,-7,1,13),(-17,-5,-1,11)]:
        u=(b-a)*(d-c)
        v=(d-a)*(c-b)
        E=EllipticCurve([0,v-u,0,-u*v,0])
        rank=pari.ellrank(E.pari_curve())
        assert rank[0]==rank[1]==0 and E.torsion_subgroup().order()==8
        print("four-index rank-zero curve", (a,b,c,d), E.cremona_label(),flush=True)
    h1 = reduced_height(source.decode(),-17,-5,[0,4,3])
    h2 = reduced_height(source.decode(),-17,11,[0,6,4])
    assert set(h1.roots(multiplicities=False)) & set(h2.roots(multiplicities=False)) == {0}
    assert h1[1] and h2[1]
    print("The only rational affine slope on mask 41475 is zero.")


if __name__ == "__main__":
    main()
