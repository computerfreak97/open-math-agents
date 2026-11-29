"""Exact seed reachability on the two third-multiple progressions."""
from math import comb
from pathlib import Path
from runpy import run_path
from check_orbit import CASES,P,M,k,c
base=run_path(str(Path(__file__).resolve().parents[1]/'four-fixed-rows'/'check_four.py'))
seed,primes,rows,sqrtmod=(base[k] for k in ('SEED','PRIMES','ROWS','root_mod_prime'))


def ordp(n,p):
    assert n
    a=0
    while n%p==0:n//=p;a+=1
    return a


def small(coeff,p,N,der):
    """Subdivide p-adic disks after canceling common coefficient content."""
    def cell(poly,z,step):
        a=min(ordp(t,p) for t in poly[1:] if t)
        if poly[0]%p**a:return None
        transformed=[t//p**a for t in poly]
        for r in range(p):
            if sum(t*pow(r,i,p) for i,t in enumerate(transformed))%p:continue
            root=z+step*r;degree=len(poly)-1
            if N(root)==seed or der(root) and ordp(N(root)-seed,p)>2*ordp(der(root),p):return root
            child=[p**i*sum(transformed[j]*comb(j,i)*r**(j-i) for j in range(i,degree+1))
                   for i in range(degree+1)]
            assert step<p**40
            ans=cell(child,root,step*p)
            if ans is not None:return ans
        return None
    return cell(coeff,0,1)


def main():
    for j,t,v,rs in CASES:
        def N(a):
            y=v+M*a;t=(y*y-c)//k;x=(t*t-77)//4
            return (x*x+71)//24
        def der(a):
            y=v+M*a
            return 8*y*(y*y-c)*((y*y-c)**2-77*k*k)
        coeff=[N(0)-seed]+[sum(int(P.nth(h))*comb(h,i)*v**(h-i) for h in range(i,9))*M**(i-1)
                             for i in range(1,9)]
        assert all(sum(co*f**i for i,co in enumerate(coeff))==N(f)-seed for f in (0,1,2))
        exact=[];per=1
        for p in primes:
            root=None
            if p>43 and M%p:
                b=24*seed-71
                assert (b*(77*77-16*b)*((c*c-77*k*k)**2-16*k**4*b))%p
                def sq(a):
                    if pow(a%p,(p-1)//2,p)!=1:return []
                    w=sqrtmod(a%p,p);return [w,-w]
                for x in sq(b):
                    for t0 in sq(77+4*x):
                        for y in sq(c+k*t0):root=(y-v)*pow(M,-1,p)%p
            else:root=small(coeff,p,N,der)
            if root is None:root=0;ref=N(0)
            else:exact.append(p);ref=seed
            a=ordp(der(root),p);step=p**(a+1);lo=1
            while lo<=max(2*seed,2*ref,step*p**a):lo*=p
            profile=[ordp(ref-i,p) for i in range(19)];debt=sum(profile)
            prec=lo*p**(2*debt+2);dest=ref+prec-lo
            while step*p**a<prec:
                den=step*p**a
                assert (dest-N(root))%den==0
                root+=step*((dest-N(root))//den*pow(der(root)//p**a,-1,p)%p)
                step*=p
            assert (N(root)-dest)%prec==0
            assert [ordp((N(root)-i)%prec,p) for i in range(19)]==profile
            if ref==seed:assert profile==[x.get(p,0) for x in rows]
            carry=0;pp=p
            while pp<=prec:
                carry+=2*(dest%pp)>=pp;pp*=p
            assert carry>=2*debt
            per*=step
        print('selected',j,'seed exact',len(exact),'incoming',len(set(exact)&set(rows[18])),
              'twice paid',len(primes),'period bits',per.bit_length())
if __name__=='__main__':main()
