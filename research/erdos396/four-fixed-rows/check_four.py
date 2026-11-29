"""Exact signed classes, local seed compatibility and a full finite-prime lift."""
from fractions import Fraction
from math import gcd, isqrt
from pathlib import Path
from runpy import run_path

HERE = Path(__file__).resolve().parent
data = run_path(str(HERE.parent/'prescribed-pair'/'check_pair.py'))
SEED, PRIMES, ROWS = data['SEED'], data['PRIMES'], data['ROWS']
shells = run_path(str(HERE.parent/'prescribed-pair'/'budget.py'))
S,ln,D = shells['tail'],shells['ln'],shells['D']
F=Fraction
CASES = [
    (264,17,0,215,(0,8,13,18)), (264,23,3,221,(3,8,17,18)),
    (264,29,1,95,(1,3,11,18)), (840,43,5,727,(5,11,14,18)),
    (840,19,1,751,(1,5,10,18)), (840,11,4,739,(4,5,16,18)),
]


def factor(n,p):
    assert n
    v=0
    while n%p==0:
        v+=1
        n//=p
    return v,n


def signed_loss(M,x,a):
    units=[u for u in range(M) if gcd(u,M)==1]
    def bad(u):
        y=((x-a)*u)**2%M
        return not (2*y>M or (2*y==M and a>0) or (y==0 and a<0))
    return F(sum(bad(u) for u in units),len(units))


def root_mod_prime(a,p):
    """Tonelli–Shanks, returning one root of a nonzero square."""
    a%=p
    assert a and pow(a,(p-1)//2,p)==1
    e,m=factor(p-1,2)
    if e==1:return pow(a,(p+1)//4,p)
    nonres=2
    while pow(nonres,(p-1)//2,p)!=p-1:nonres+=1
    c=pow(nonres,m,p); x=pow(a,(m+1)//2,p); t=pow(a,m,p)
    while t!=1:
        i=1; v=t*t%p
        while v!=1:
            v=v*v%p;i+=1
        assert i<e
        b=pow(c,1<<(e-i-1),p)
        x=x*b%p;t=t*b*b%p;c=b*b%p;e=i
    assert x*x%p==a
    return x


def local_seed_parameter(M,r,s,x,p):
    disc=r*r+M*(SEED-s)
    base=(x*x-r*r)//M+s
    if p!=2 and M%p==0:
        return (SEED-base)*pow(2*x,-1,p)%p
    if p==2:
        return 0 if (SEED-base)%2==0 else None
    e,u=factor(disc,p)
    if e%2 or pow(u%p,(p-1)//2,p)!=1:return None
    y=p**(e//2)*root_mod_prime(u,p)
    return ((y-x)*pow(M,-1,p**(e//2+1)))%(p**(e//2+1))


def main():
    for M,r,s,x,slots in CASES:
        def N(z): return M*z*z+2*x*z+(x*x-r*r)//M+s
        def dN(z): return 2*M*z+2*x
        allsplit=[]
        losses=[]
        for j in range(19):
            d=r*r+M*(j-s)
            if d<0 or isqrt(d)**2!=d:continue
            allsplit.append(j)
            if j not in slots:continue
            a=isqrt(d)
            losses.extend([signed_loss(M,x,a),signed_loss(M,x,-a)])
        expected = ([F(1,5),F(1,5),F(2,5),F(3,5)] if M==264
                    else [F(1,6),F(1,3),F(1,3),F(2,3)])
        assert sorted(losses)==[F(0)]*4+expected
        num_other_roots=15+len(allsplit)-4
        log_high=ln(F(3,2))
        as_decimal=lambda f:D(f.numerator)/D(f.denominator)
        worst=as_decimal(max(losses))
        remaining=as_decimal(sum(losses)-max(losses))
        central=worst*log_high
        first_moment=(1-8*S(F(1,2))-(worst+remaining)*(ln(F(4,3))/2+log_high)
                      +central*(remaining*log_high+7*S(F(1,2))))
        margin=first_moment-num_other_roots*S(F(1,5))-D('1e-52')
        if M==264:assert margin>D('.0029')
        B = F(8,25) if M==264 and num_other_roots==15 else F(3,10)
        tag=(1-worst)*ln(F(99,95))
        conditioned=1-7*S(F(1,2))-remaining*ln(F(2))-num_other_roots*S(B)
        tagged_margin=tag*conditioned-S(F(1,20))-D('1e-52')
        assert tagged_margin>D('.00001'),(M,B,tagged_margin)
        matched=[]; residue=0; modulus=1
        for p in PRIMES:
            z=local_seed_parameter(M,r,s,x,p)
            if z is None:
                z=0
                ref=N(z)
                if not dN(z):z=1;ref=N(z)
            else:
                matched.append(p)
                ref=SEED
            deriv_v,_=factor(dN(z),p)
            # At 2 the normalized map is bijective after dividing the even
            # chord slope by 2. At odd primes the chosen root approximation
            # is precise enough for singular Hensel lifting.
            if p==2 and ref==SEED:
                z=((SEED-N(0))//2)*pow(x,-1,4)%4
                deriv_v=1
            v0=deriv_v+1
            assert (N(z)-ref)%p**(deriv_v+v0)==0,(r,p,z,deriv_v,ref)
            low=1
            while low<=max(2*ref,2*(r*r+M*(SEED-s)),p**(2*deriv_v+1)):low*=p
            original=[factor(ref-j,p)[0] for j in range(19)]
            demand=sum(original)
            precision=low*p**(2*demand+2)
            target=ref+precision-low
            step=p**v0
            while step*p**deriv_v<precision:
                den=step*p**deriv_v
                assert (target-N(z))%den==0
                c=((target-N(z))//den)*pow(dN(z)//p**deriv_v,-1,p)%p
                z+=step*c;step*=p
            assert (N(z)-target)%precision==0
            assert [factor((N(z)-j)%precision,p)[0] for j in range(19)]==original
            k=p; supply=0
            while k<=precision:
                supply+=2*(target%k)>=k;k*=p
            assert supply>=2*demand
            if ref==SEED:assert original==[row.get(p,0) for row in ROWS]
            residue+=modulus*((z-residue)*pow(modulus,-1,step)%step)
            modulus*=step
        if M==264:assert all(p in matched for p in ROWS[18])
        print('M, r, shift, x class',M,r,s,x,'slots',slots,'bad fractions',list(map(str,losses)))
        print('other root labels',num_other_roots,'cutoff exponent',B/2,'tagged lower',format(tagged_margin,'.9f'),
              'matched seed primes',len(matched),'all original primes paid twice',len(PRIMES),
              'exact incoming primes',sum(p in matched for p in ROWS[18]),'CRT bits',modulus.bit_length())


if __name__=='__main__':main()
