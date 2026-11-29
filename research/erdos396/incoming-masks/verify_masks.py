"""Replay seven complete five-square slope classifications with BP's Sage source."""
import hashlib
import inspect
import itertools
import sys
from pathlib import Path
from sage.all import *
HERE=Path(__file__).resolve().parent
sys.path.insert(0,str(HERE.parent/'paired-third'))
import local_heights
import verify_global as bp
from models import model
SOURCE=Path(sys.argv[1]).read_text()
assert hashlib.sha256(SOURCE.encode()).hexdigest()==bp.SOURCE_DIGEST
TABLE={
 528465:((0,4,6,12,19),11,((0,6),(0,12))),
 532547:((0,1,6,13,19),17,((0,6),(6,13))),
 532561:((0,4,6,13,19),11,((0,13),)),
 557123:((0,1,6,15,19),37,((1,19),(6,15))),
 565251:((0,1,13,15,19),11,((1,13),(1,19))),
 565257:((0,3,13,15,19),17,((0,3),(0,13))),
}
EXPECTED={
 528465:[[0,7,10],[0,10,4]],532547:[[0,0,15],[0,4,3]],
 532561:[[0,6]],557123:[[0,4,15],[0,35,31]],
 565251:[[0,5,4],[0,8,1]],565257:[[0,14,3],[0,10,10]],
}
def projective_finite(I,p):
    sq={j*j%p for j in range(p)}
    return [t for t in range(p) if any(all((t+j)%p==0 or (((t+j)%p in sq)==sg) for j in I)
                                        for sg in (True,False))]


def checked_model(I,b,c,p):
    rest=[j for j in I if j not in (b,c)]
    m=model((0,1),[(*rest,b),(*rest,c)])
    assert (m[4].discriminant()*m[4][0]*m[4][6]).valuation(p)==0
    for E,P in zip(m[5],m[6]):
        assert E.has_good_reduction(p) and E.is_ordinary(p) and P.order()==Infinity
        em=E.minimal_model();G=E.isomorphism_to(em)(P)
        rank=pari.ellrank(em.pari_curve(),0,[list(G.xy())])
        assert rank[0]==rank[1]==1
    return m


def series(m,p,t):
    b,c,kx,ky,f=m[:5]
    K=Qp(p,36)
    if t is None:
        xc,yc=K(kx),K(ky)
        deriv=xc*(b-c)/2
    else:
        center=K(t)
        assert (center+c).valuation()==(center+b).valuation()==0
        xc=K(kx)*((center+b)/(center+c)).sqrt()
        yc=K(f(xc)).sqrt()
        deriv=xc*(1/(center+b)-1/(center+c))/2
    assert deriv.valuation()==yc.valuation()==0
    # The elliptic height constants still use the same rational points.
    # Only the local disk and its regular p-adic center have changed.
    raw=bp.specialize(SOURCE)
    for a,d in [('D = [Hp(qa,ka,Integer(1))]','D = [Hp(GF(p)(xc),GF(p)(yc),Integer(1))]'),
                ('Q = HK(qa,ka,Integer(1))','Q = HK(K(xc),K(yc),Integer(1))')]:
        assert raw.count(a)==1
        raw=raw.replace(a,d)
    env=dict(vars(bp),qa=kx,ka=ky,xc=xc,yc=yc)
    exec(raw,env)
    rho,eps=env['quadratic_chabauty_bielliptic'](f,ZZ(p),ZZ(13),Omega=[0])
    n=rho.prec()
    return rho,n-floor(log(n)/log(p))-floor(log(n-1)/log(p))+eps,deriv


def reduce(p,expansion,anchor,offset):
    rho,tail,deriv=expansion
    coeff=[rho[0]-anchor-offset]+[rho[i]for i in range(1,rho.prec())]
    v=min(a.valuation()for a in coeff)
    assert tail>v and all(a.precision_absolute()>v for a in coeff)
    F=GF(p)
    return PolynomialRing(F,'T')([F(a/QQ(p)**v)*F(deriv)**j for j,a in enumerate(coeff)])


def six():
    for mask,(I,p,pairs) in TABLE.items():
        assert sum(1<<j for j in I)==mask and not projective_finite(I,p)
        R=PolynomialRing(GF(p),'T');g=R(0)
        for (b,c),expected in zip(pairs,EXPECTED[mask]):
            m=checked_model(I,b,c,p)
            local_heights.check((0,1),I,m)
            loc=series(m,p,None)
            h=reduce(p,loc,loc[0][0],0)
            assert h==R(expected)
            g=g.gcd(h)
        assert list(g.roots())==[(GF(p)(0),1)]
        print(mask,I,'p',p,'only the diagonal',EXPECTED[mask],flush=True)


def all_local_options(m,I):
    """Use the imported exact ball traversal to retain every terminal value."""
    s=inspect.getsource(local_heights.local_values)
    edits=[('def local_values','def local_options'),
           ('target = value(K(kx),False)','target = value(K(kx),False)\n    options=set()'),
           ('assert result in (None,target), (p,residue,depth,result,target)',
            'if result is not None:options.add(result-target)')]
    for a,b in edits:
        assert s.count(a)==1;s=s.replace(a,b)
    env=dict(vars(local_heights));exec(s+'\n    return options\n',env)
    f,bare=m[4],m[7];out={}
    for q in sorted(set(f.discriminant().support())|set((f[0]*f[6]).support())):
        if q>2 and (bare[6]*bare.discriminant()).valuation(q)==0:continue
        choices=env['local_options']((0,1),I,m,q)
        if choices!={0}:out[q]=choices
    return out


def seventh():
    I=(0,2,11,12,15);p=17
    assert sum(1<<i for i in I)==38917 and projective_finite(I,p)==[12]
    assert [841-56*i for i in I]==[j*j for j in (29,27,15,13,1)]
    t_other=-QQ(841)/56
    assert (t_other-12).valuation(p)==1 and GF(p)((t_other-12)/p)==6
    expected={(0,2,None,0):[0,7,15],(0,2,None,1):[1,7,15],(0,15,None,0):[0,16,8],
              (0,2,12,0):[5,16],(0,2,12,1):[6,16],(0,15,12,0):[0,13,12]}
    for t,target in [(None,0),(12,6)]:
        points=set(range(p));simple=False;R=PolynomialRing(GF(p),'T')
        for b,c in [(0,2),(0,15)]:
            m=checked_model(I,b,c,p)
            out=all_local_options(m,I)
            assert out==({3:{0,QQ(2)/3}} if c==2 else {})
            anc=series(m,p,None);loc=anc if t is None else series(m,p,t)
            opts=[0,QQ(2)/3]if c==2 else [0]
            rootset=set()
            for i,o in enumerate(opts):
                h=reduce(p,loc,anc[0][0],o*Qp(p,25)(3).log())
                assert h==R(expected[b,c,t,i])
                rootset|={int(a)for a in h.roots(multiplicities=False)}
                if len(opts)==1 and h(target)==0 and h.derivative()(target)!=0:simple=True
            points&=rootset
        assert points=={target} and simple
    print('38917 exact slopes: 0 and -56/841 in the coordinate F(i)=F(0)(1+i*s)',flush=True)


if __name__=='__main__':
    six();seventh()
