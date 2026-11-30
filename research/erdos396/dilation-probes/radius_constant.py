"""Enclose the order-(1-alpha)^2 coefficient by nonnegative integer convolutions."""
from decimal import Decimal, localcontext
from fractions import Fraction
from math import factorial
try:
    from gmpy2 import mpz as wide_int
except ImportError:
    wide_int = int


def cell_weights(n, scale):
    lower, upper = [], []
    with localcontext() as ctx:
        ctx.prec = 75
        one = Decimal(1)
        for j in range(n):
            a = max(one, Decimal(n)/Decimal(j+1))
            b = min(Decimal(175), Decimal(n)/j if j else Decimal(175))
            value = Decimal(0)
            if a < b:
                for m in range(int(a), int(b)+1):
                    left, right = max(a, Decimal(m)), min(b, Decimal(m+1))
                    if left < right:
                        value += ((1+Decimal(m)/2)*(right/left).ln()-(right-left)/2)*Decimal(2)**(-m)
            # Adjacent ratio <=2, m<=175; 75 significant digits give absolute
            # error <1e-64 per bin. The omitted integral past 175 is <2^-174.
            error = Decimal('1e-62')
            omitted = Decimal(2)**(-174) if a>=175 or (j and Decimal(n)/j>=175) or j==0 else 0
            lower.append(max(0,int(((value-error)*scale).to_integral_value(rounding='ROUND_FLOOR'))))
            upper.append(int(((value+error+omitted)*scale).to_integral_value(rounding='ROUND_CEILING')))
    return lower, upper


def triangular_survival(m,n):
    if 2*m<=n:
        return n*n-2*m*m
    return 2*max(0,n-m)**2


def integral_weights(base,k,step,n,scale,lower):
    mask = (wide_int(1)<<(step*(n+1)))-1
    conv = wide_int(1)
    for _ in range(k):
        conv = (conv*base) & mask
    byte_count = step//8
    packed = int(conv).to_bytes(byte_count*(n+1),'little')
    total = 0
    for m in range(n+1):
        coeff = int.from_bytes(packed[m*byte_count:(m+1)*byte_count],'little')
        total += coeff*triangular_survival(m+k if lower else m,n)
    return Fraction(total,n*n*scale**k*factorial(k))


def main():
    n, scale, step = 8192, 1<<54, 392
    lo, hi = cell_weights(n, scale)
    assert sum(hi)<scale
    assert (sum(hi))**7<1<<step
    def pack(lst):
        return wide_int(int.from_bytes(b''.join(x.to_bytes(step//8,'little') for x in lst),'little'))
    bases = pack(lo),pack(hi)
    minimum=maximum=Fraction(1)
    for k in range(1,8):
        a=integral_weights(bases[0],k,step,n,scale,True)
        b=integral_weights(bases[1],k,step,n,scale,False)
        if k%2:
            minimum-=b
            if k<7: maximum-=a
        else:
            minimum+=a;maximum+=b
    lower = (minimum*10**8/8).__floor__()
    upper = (maximum*10**8/8).__ceil__()
    print('bins',n,'Bonferroni orders 7 and 6')
    print(f'{lower}/100000000 < C < {upper}/100000000')
    assert Fraction(23,256)<Fraction(lower,10**8)<Fraction(upper,10**8)<Fraction(1,8)

if __name__=='__main__':
    main()
