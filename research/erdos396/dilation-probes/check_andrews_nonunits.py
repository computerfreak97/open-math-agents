"""Eliminate the square coordinate on Andrews's #379607 Pell orbit."""
import sympy as sp

k,Z=sp.symbols("k Z")
D=13870
A,B=5*6901,293
V=73*k*k-697
H=V*V+120*V-19*120**2
Q=A*A*(Z*Z-1)**2-D*(B*(Z*Z+1)-2*k*Z)**2
total=0
for j in range(19):
    f=H*H-(24*j+1)*120**4
    R=sp.Poly(sp.resultant(f,Q,k),Z,domain=sp.ZZ)
    constant,factors=sp.factor_list(R)
    assert R.degree()==32 and constant and factors
    check=sp.Poly(constant,Z,domain=sp.ZZ)
    data=[]
    for g,e in factors:
        assert g.content()==1 and g.is_irreducible
        assert abs(g.LC())!=1 or abs(g.TC())!=1
        data.append((g.degree(),int(g.LC())))
        total+=1
        check*=g**e
    assert check==R
    print(j,data,flush=True)
print("verified",total,"irreducible factor occurrences")
