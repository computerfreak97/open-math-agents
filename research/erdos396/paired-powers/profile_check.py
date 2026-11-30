"""Run the directed one-spectrum CDF and lower-bound the two-spectrum integrals."""
import subprocess
import tempfile
from pathlib import Path
from fractions import Fraction as F
from eighth import local_mass


def directed_table(exe, n, depth):
    return list(map(int,subprocess.check_output([exe,str(n),str(depth)]).split()))


def check_slow(exe):
    n, depth, scale = 100, 5, 10**10
    unit = 2**(depth-1)
    rows = [[scale]*(unit+1)]
    for m in range(1,n+1):
        values=[]
        for k in range(unit+1):
            if m <= n//(depth+1):
                values.append(scale)
                continue
            total=0
            for h in range(2,m+1):
                d=n//h
                cost=0 if d>depth else 2**(depth-d)
                if cost<=k:
                    total+=rows[m+1-h][k-cost]
            values.append(total//(m-1))
        rows.append(values)
    assert directed_table(exe,n,depth)==rows[-1]


if __name__ == '__main__':
    src = Path(__file__).with_name('profile_bound.cpp')
    with tempfile.TemporaryDirectory() as tmp:
        exe = str(Path(tmp)/'table')
        subprocess.run(['c++','-std=c++17','-O2',str(src),'-o',exe],check=True)
        check_slow(exe)
        depth, n = 12, 8192
        cdf = directed_table(exe,n,depth)
    assert cdf==sorted(cdf) and 0<=cdf[0]<=cdf[-1]<=10**10
    unit = 2**(depth-1)
    delta = F(depth+2, 2**depth)
    targets = [(None,".0001667"),(10,".0001570"),(8,".0001240"),
               (7,".00008573"),(6,".00003408"),(5,".000002513"),(4,"2.546e-12")]
    for cut, claimed in targets:
        base = 1 - 17*local_mass(cut,1)[0] if cut else 1
        budget = int((base-2*delta)*unit)
        bound=F(sum(cdf[k]*cdf[budget-1-k] for k in range(budget)),unit*10**20)
        assert bound > F(claimed)
        print("cutoff", "none" if cut is None else "1/"+str(cut),
              "directed lower", f"{float(bound):.12g}")
