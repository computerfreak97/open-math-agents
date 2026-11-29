from math import factorial
import sympy as S
from sympy.abc import x
from collections import Counter
D=181440
poly=[0,16293888,-22905396,12465368,-3443769,540561,-50274,2742,-81,1]
P=S.Poly.from_list(list(reversed(poly)),x)
SITES=sorted({int(P(i))//D for i in range(19)})
def run():
    print("used output sites",SITES)
    for j in range(-2,19):
        row=P-j*D
        for i in range(19):
            if P(i)==D*j:row=row.exquo(S.Poly(x-i,x))
        assert row.LC()==1 and row.degree()>=5 and row.is_irreducible
        assert all(P.diff((x,a)).rem(row).degree()>=1 for a in range(1,9))
        modular=next((p for p in S.primerange(2,330) if row.set_modulus(p).is_irreducible),None)
        print(j,row.degree(),modular)
if __name__=='__main__':run()
