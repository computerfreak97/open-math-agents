"""Check the exact attainable Salofe seed profiles and lift twice each demand."""
from pathlib import Path
from runpy import run_path
from sympy import Poly
from check import M, P, z

data=run_path(str(Path(__file__).resolve().parents[1]/"four-fixed-rows"/"check_four.py"))
seed,primes,rows,sqrtmod=(data[k] for k in ("SEED","PRIMES","ROWS","root_mod_prime"))


def valuation(n,p):
    assert n
    a=0
    while n%p==0:n//=p;a+=1
    return a


def find_root(v,p,N,der):
    if p>43:
        poly=Poly(P.as_expr()-M*seed,z,modulus=p)
        for f,m in poly.factor_list()[1]:
            assert m==1
            if f.degree()==1:
                root=-int(f.nth(0))%p
                k=(root-v)*pow(M,-1,p)%p
                assert (N(k)-seed)%p==0 and der(k)%p
                return k
        return None
    level=[0];mod=1
    while level:
        following=[]
        for k in level:
            if N(k)==seed:return k
            if der(k) and valuation(N(k)-seed,p)>2*valuation(der(k),p):return k
            following.extend(k+i*mod for i in range(p) if (N(k+i*mod)-seed)%(p*mod)==0)
        level=following;mod*=p
        assert mod<p**22
    return None


def main():
    for v in (243,):
        def N(k):
            z=v+M*k
            c=z**3-29*z*z+218*z-266
            return (c*c+196*71)//M
        def der(k):
            z=v+M*k
            c=z**3-29*z*z+218*z-266
            return 2*c*(3*z*z-58*z+218)
        exact=[];period=1
        for p in primes:
            k=find_root(v,p,N,der)
            if k is None:k=0;ref=N(k)
            else:ref=seed;exact.append(p)
            r=valuation(der(k),p);step=p**(r+1);low=1
            while low<=max(2*ref,2*seed,step*p**r):low*=p
            vals=[valuation(ref-i,p) for i in range(19)]
            demand=sum(vals)
            prec=low*p**(2*demand+2);dest=ref+prec-low
            while step*p**r<prec:
                den=step*p**r
                assert (dest-N(k))%den==0
                k+=step*((dest-N(k))//den*pow(der(k)//p**r,-1,p)%p)
                step*=p
            assert (N(k)-dest)%prec==0
            assert [valuation((N(k)-i)%prec,p) for i in range(19)]==vals
            if ref==seed:assert vals==[row.get(p,0) for row in rows]
            supply=0;pp=p
            while pp<=prec:
                supply+=2*(dest%pp)>=pp
                pp*=p
            assert supply>=2*demand
            period*=step
        print("v",v,"exact original profiles",len(exact),"incoming",len(set(exact)&set(rows[18])),
              "twice paid",len(primes),"CRT period bits",period.bit_length())
if __name__=="__main__":main()
