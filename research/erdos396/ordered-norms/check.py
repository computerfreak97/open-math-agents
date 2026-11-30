from math import comb

def multiply(f,g):
    out=[0]*(len(f)+len(g)-1)
    for k,a in enumerate(f):
        for l,b in enumerate(g):
            out[k+l]+=a*b
    return out

total=0
for r in range(3,16):
 for D in (1,3,5):
    M=100000
    base=M**(r+1)
    d=[base-M**(r-i) for i in range(1,r)]+[base+M**(2*r)]
    for i in range(r):
        v=[1]
        for k in range(r):
            if k==i:continue
            a=d[i]-d[k]
            v=multiply(v,[comb(D,l)*a**(D-l) for l in range(D+1)])
        assert all(v)
        if i==r-1:
            assert all(x>0 for x in v)
        else:
            small=(r-i-2)*D
            big=i*D
            signs=[]
            for n,c in enumerate(v):
                K=(r-1)*D-n
                exp=K-big if K>=D+big else D if K>=D else K
                assert (c<0)==(exp%2!=0)
                signs.append(c<0)
                assert 2*sum(signs)>=len(signs)-1
                total+=1
print('signed Taylor coefficients and prefix bounds',total)
