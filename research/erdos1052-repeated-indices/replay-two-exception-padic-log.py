"""Independent residue replay by the 2-adic logarithm series and the modulus order."""
import json
from hashlib import sha256
from pathlib import Path
D=Path(__file__).resolve().parent
target=json.loads((D/'two-exception-spine-data.json').read_text())
def log_function(w):
    mod=1<<w;den=1<<(w-3);mask=den-1;inv3=pow(3,-1,mod);coeffs=[]
    for n in range(1,w+2):
        v=(n&-n).bit_length()-1
        exp=3*(n-1)-v
        if exp>=w-3:c=0
        else:c=((1 if n%2 else -1)*2**exp*pow(n>>v,-1,den))&mask
        coeffs.append(c)
    while coeffs[-1]==0:coeffs.pop()
    coeffs.reverse()
    invlog=pow(sum(coeffs)&mask,-1,den)
    def log3(t):
        t%=mod
        if t%8!=3:return None
        x=((t*inv3)%mod-1)//8
        val=0
        for c in coeffs:val=(val*x+c)&mask
        return 2*(x*val*invlog&mask)+1
    return log3
def run(t):
    w=t['height'];lim=t['limit'];mod=1<<w;getlog=log_function(w)
    levels=sum(n>0 for n in t['count'])
    count=[0]*4;digest=[sha256() for _ in count];keep=[set() for _ in count]
    def chk(s,*record):
        *args,num=record
        rep=getlog(num)
        if rep is not None:assert pow(3,rep,mod)==num%mod
        count[s]+=1;digest[s].update((','.join(map(str,[*args,rep]))+'\n').encode())
        if rep is not None and rep<lim:keep[s].add(rep)
    for i in range(lim.bit_length()+1):
        start=1<<(i+2);A=2*start-3
        chk(0,i,-A);b=2
        while start*2**b<mod:
            H=start*2**b;diff=H-A
            chk(1,i,b,diff)
            if levels>=3:
                Hk=H;k=0
                while Hk<mod and (b%2 or k==0):
                    C=2*Hk-diff
                    chk(2,i,b,k,-C)
                    if levels==4:
                        v=0;rest=C
                        while rest%3==0:rest//=3;v+=1
                        c=1 if v else 2
                        while Hk*2**c<mod:
                            chk(3,i,b,k,c,v,Hk*2**c*3**v-C)
                            c+=1
                    k+=1;Hk*=2
            b+=1
    assert count==t['count']
    assert [h.hexdigest() for h in digest]==t['sha256']
    assert [sorted(s) for s in keep]==t['small']
    print(w,count,'all four independent hashes match',flush=True)
for t in target['stages']:run(t)
