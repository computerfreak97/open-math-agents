"""Check the actual rational templates behind the modular sieve survivors."""
from fractions import Fraction as F
from itertools import combinations
from math import gcd
from pathlib import Path

known = {(0,4,7,11): (91,330,60), (0,2,11,13):(589,5460,840)}


def canonical(sites):
    a,b,d = [j-sites[0] for j in sites[1:]]
    divisor = gcd(d,gcd(a,b))
    a,b,d = a//divisor,b//divisor,d//divisor
    return min((0,a,b,d),(0,d-b,d-a,d))


def main():
    seen, pairs = set(), 0
    for line in Path(__file__).with_name("atlas.log").read_text().splitlines():
        fields = line.split()
        if fields[0]=="shape":
            shape=tuple(map(int,fields[1:]));seen.add(shape)
        if fields[0]!="survivor":
            continue
        coeff, intercept, stride = known[shape]
        x,u = map(F,fields[1:3])
        t = [u,1-u,1/u,1/(1-u),(u-1)/u,u/(u-1)][int(fields[-1])]
        r,s = -x-(1-x)*t, x*t-1
        B,C = -r-s,r*s
        step = -x*(1-x)*t*(1-t)
        tau = -(2*B**3/27 - B*C/3)/step
        K = 4*((B*B/3-C)/3)**3/step**2
        first_step = shape[1]*stride
        assert tau == F(-intercept, first_step)
        assert K == 4*F(coeff,3)**3/first_step**2
        for j in shape:
            roots = [u for u in range(-50,51) if u**3-coeff*u+intercept==j*stride]
            assert len(roots)==3
        pairs += 1
    assert len(seen)==381 and pairs==12
    fives=0
    for mask in combinations(range(19),5):
        assert any(canonical(four) not in known for four in combinations(mask,4))
        fives+=1
    print("381 patterns, 12 rational survivors, two cubic shapes,",fives,"five-site exclusions")


if __name__=="__main__":
    main()
