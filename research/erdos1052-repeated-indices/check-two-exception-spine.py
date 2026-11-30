"""Exhaustive fixed-width exponent lifting for up to two exceptional internal ternary steps."""
from pathlib import Path
from hashlib import sha256
import json
D=Path(__file__).resolve().parent
def lift_table(width):
    mod=1<<width;mask=mod-1
    assert pow(3,1<<(width-3),mod)==mod//2+1 and pow(3,1<<(width-2),mod)==1
    rows=[]
    for i in range(1,width-2,8):
        n=min(8,width-2-i);w=(1<<n)-1
        lookup=[None]*(w+1)
        for d in range(w+1):
            power=pow(3,d<<i,mod)
            idx=((power-1)>>(i+2))&w
            assert lookup[idx] is None
            lookup[idx]=(d<<i,pow(power,-1,mod))
        rows.append((i+2,w,lookup))
    inv3=pow(3,-1,mod)
    def lift(t):
        if t%8!=3:return None
        a=(t*inv3)&mask;e=1
        for shift,m,tab in rows:
            add,factor=tab[((a-1)>>shift)&m]
            a=(a*factor)&mask;e+=add
        assert a==1 and pow(3,e,mod)==(t&mask)
        return e
    return lift
def run(height,limit,level):
    lift=lift_table(height)
    total=[0]*4;small=[set() for _ in total];min_ok=[1<<height for _ in total];dig=[sha256() for _ in total]
    def check(stage,args,target):
        e=lift(target);total[stage]+=1
        record=[*args,e]
        dig[stage].update((','.join(map(str,record))+'\n').encode())
        if e is None:return
        if e<limit:
            assert 0<e<=400,(height,stage,args,target,e)
            small[stage].add(e)
        else:min_ok[stage]=min(e,min_ok[stage])
    max_i=limit.bit_length()
    for i in range(max_i+1):
        p=i+2;h0=1<<p;c0=2*h0-3
        check(0,(i,),-c0)
        for b in range(2,height-p):
            s=p+b;h1=1<<s;k0=h1-c0
            check(1,(i,b),k0)
            if level<=2:continue
            # b even gives a 2 mod 3 vertex, so it cannot take a pure edge to an ordinary prime.
            max_k=0 if b%2==0 else height-s-1
            for k in range(max_k+1):
                B=s+k;HX=1<<B;c1=2*HX-k0
                check(2,(i,b,k),-c1)
                if level<=3:continue
                y=c1;j=0
                while y%3==0:
                    y//=3;j+=1
                charge=3**j
                for c in range(1 if j else 2,height-B):
                    h2=(1<<(B+c))*charge
                    check(3,(i,b,k,c,j),h2-c1)
    report={'height':height,'limit':limit,'count':total,'small':[sorted(a) for a in small],'minimum_above':[None if n==1<<height else n for n in min_ok],'sha256':[h.hexdigest() for h in dig]}
    print(report,flush=True)
    return report
def split(x):
    b=(x&-x).bit_length()-1;x>>=b;j=0
    while x%3==0:x//=3;j+=1
    return b,j,x
def prime_small(n):
    if n<2:return False
    p=2
    while p*p<=n:
        if n%p==0:return False
        p+=1
    return True
if __name__=='__main__':
    stages=[run(256,10**42,2),run(160,10**20,3),run(80,10**12,4)]
    candidates=[]
    for e in range(1,402):
        _,_,r=split(3**e+1)
        if r<=3:continue
        chain=[r];edges=[]
        while True:
            b,j,y=split(chain[-1]+1)
            if y==1:
                assert max(chain)<10**12
                candidates.append([e,chain,edges,b,j,all(prime_small(x) for x in chain)])
                break
            edges.append((1<<b)*3**j)
            if sum(m!=2 for m in edges)>2:break
            chain.append(y)
    out={'stages':stages,'arithmetic_candidates':candidates}
    (D/'two-exception-spine-data.json').write_text(json.dumps(out,indent=2)+'\n')
    print('finite',candidates,flush=True)
