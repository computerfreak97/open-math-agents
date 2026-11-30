"""Outward enclosures of the distribution of a single row's large deficits."""
from fractions import Fraction
from math import comb, factorial
from pathlib import Path
from runpy import run_path

here=Path(__file__).resolve().parent
b=run_path(str(here/'check.py'))
Q=2**40

def factorial_bounds(cut,grid=12000):
    """Discrete convolution by Kronecker substitution, with no carries."""
    cut=Fraction(cut)
    start=int(grid*cut)
    assert start==grid*cut
    order=1//cut
    out=[(Fraction(1),Fraction(1))]
    one_site=[]
    for upper in (False,True):
        weights=[]
        for m in range(start,grid):
            if upper:
                rank=grid//(m+1)
                denom=m*2**(rank-1)
                weights.append((Q+denom-1)//denom)
            else:
                rank=(grid-1)//m
                denom=(m+1)*2**(rank-1)
                weights.append(Q//denom)
        assert sum(weights)<2*Q
        # Coefficients of the j-th convolution sum to at most (2Q)^j.
        digits=(order*42+7)//8
        base=int.from_bytes(b''.join(w.to_bytes(digits,'little') for w in weights),'little')
        acc=1;mom=[]
        for j in range(1,order+1):
            top=grid-j*start-(0 if upper else j)
            if top<0:
                mom.append(Fraction())
                break
            size=(top+1)*digits
            mask=(1<<(size*8))-1
            acc=(acc*(base&mask))&mask
            data=acc.to_bytes(size,'little')
            total=sum(int.from_bytes(data[m:m+digits],'little') for m in range(0,size,digits))
            mom.append(Fraction(total,Q**j*factorial(j)))
        mom += [Fraction()]*(order-len(mom))
        one_site.append(mom)
    return out+list(zip(*one_site))

def chance(mom,k):
    lo=hi=Fraction()
    for j in range(k,len(mom)):
        a,b=mom[j]; w=comb(j,k)*(-1)**(j-k)
        lo+=w*(a if w>=0 else b);hi+=w*(b if w>=0 else a)
    return lo,hi

def lower_small(cut):
    lam=19*b['hi_t'](cut)
    # Each moment of total exponent <1 is available; equality only on a face.
    odd=int(1//cut)
    if odd%2==0:odd-=1
    return sum((-lam)**j/factorial(j) for j in range(odd+1))

def calc(cut):
    cut=Fraction(cut)
    moments=factorial_bounds(cut)
    p2=chance(moments,2)[1]
    p3=sum(chance(moments,k)[1] for k in range(3,len(moments)))
    clean=lower_small(cut)
    return [clean-19*(p3+p2/(k+1)) for k in range(1,9)], p2,p3,clean

if __name__=='__main__':
    published={'.10':(2,'.1574'),'.15':(2,'.0956'),'.18':(2,'.0088'),'.20':(3,'.1281'),
               '.22':(3,'.0292'),'.24':(4,'.0476'),'.25':(4,'.0123'),'.26':(5,'.00076'),'.27':(8,'.0150')}
    for s in ('.10','.125','.15','.16','.17','.175','.18','.185','.19','.20','.205','.21','.22','.23','.24','.25','.26','.27'):
        rows,p2,p3,clean=calc(s)
        if s in published:
            k,proportion=published[s]
            assert rows[k-1]>Fraction(proportion)
        print(s,*(round(float(x),7) for x in (clean,p2,p3,*rows)),flush=True)
