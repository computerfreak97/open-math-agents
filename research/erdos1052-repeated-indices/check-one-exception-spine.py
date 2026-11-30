"""A complete 160-bit lifting table and two integer checks for one exceptional unary edge."""
from pathlib import Path
from hashlib import sha256
import json
D=Path(__file__).resolve().parent
height=160
mod=2**height
limit=10**24
period=2**(height-2)
inverse=[pow(3,-(2**i),mod) for i in range(height-2)]
assert pow(3,period,mod)==1 and pow(3,period//2,mod)==mod//2+1
def logarithm(target):
    a=target%mod
    if a%8 not in (1,3):return None
    e=int(a%8==3)
    if e:a=a*inverse[0]%mod
    for i in range(1,height-2):
        if (a>>(i+2))&1:
            a=a*inverse[i]%mod;e+=2**i
    assert a==1 and pow(3,e,mod)==target%mod
    return e
def prime(x):
    if x<2:return False
    if x%2==0:return x==2
    q=3
    while q*q<=x:
        if x%q==0:return False
        q+=2
    return True
def split(x):
    a=(x&-x).bit_length()-1;x>>=a;j=0
    while x%3==0:
        x//=3;j+=1
    return a,j,x
offsets=[];exceptions=[];small=[]
for k in range(81):
    h0=2**(k+2);c0=2*h0-3
    E=logarithm(-c0)
    assert E is not None and E>=limit
    offsets.append([k,-c0,E])
    for b in range(2,height-k-2):
        x=2**(k+2+b)-c0
        log=logarithm(x)
        assert log is not None
        if log<limit:
            assert 0<log<height and 3**log==x
            small.append([k,b,log])
        exceptions.append([k,b,log])
rows=[];forward=[]
for e in range(1,201):
    v,zero,r=split(3**e+1)
    assert zero==0
    if r<=3:continue
    chain=[r];stages=[]
    while True:
        a,j,y=split(chain[-1]+1)
        if y==1:
            if sum(x!=2 for x in stages)<=1:
                assert max(chain)<10**12
                forward.append([e,chain,stages,a,j,all(map(prime,chain))])
            break
        stages.append(2**a*3**j);chain.append(y)
        if sum(x!=2 for x in stages)>1:break
    # Independent: enumerate all places for the optional exceptional edge, using
    # closed forms on the two neighboring halving segments and an exact shift test.
    for i in range(10):
        if (r-1)%2**i:continue
        x=1+(r-1)//2**i
        if x<=3 or x%2==0:continue
        b,j,u=split(x+1);m=2**b*3**j
        if u==1:
            chain=[1+2**t*(x-1) for t in reversed(range(i+1))]
            if max(chain)<10**12:rows.append([e,chain,[2]*i,b,j,all(map(prime,chain))])
            else:raise ValueError('large arithmetic survivor')
        if u<=3 or m==2:continue
        for k in range(height):
            if (u-1)%2**k:continue
            z=1+(u-1)//2**k
            if z<=3 or z%2==0:continue
            a,j,rest=split(z+1)
            if rest!=1:continue
            chain=[1+2**t*(x-1) for t in reversed(range(i+1))]
            chain.extend(1+2**t*(z-1) for t in reversed(range(k+1)))
            assert max(chain)<10**12
            rows.append([e,chain,[2]*i+[m]+[2]*k,a,j,all(map(prime,chain))])
assert sorted(x for x in rows if x[-1])==sorted(x for x in forward if x[-1])
assert all(x in rows for x in forward)
out={'height':height,'exponent_cutoff':limit,'first_residues':offsets,'second_residues':exceptions,'exact_zero_cases':small,'algebraic_candidates':rows,'full_factor_candidates':forward}
p=D/'one-exception-spine-residues.json';p.write_text(json.dumps(out,separators=(',',':'))+'\n')
print('first',len(offsets),'second',len(exceptions),'under cutoff',small)
print('arithmetic',rows)
print('sha256',sha256(p.read_bytes()).hexdigest())
