from fractions import Fraction as Q
from math import factorial,prod
from sympy import factorint
from collections import defaultdict
D=181440
P=[0,16293888,-22905396,12465368,-3443769,540561,-50274,2742,-81,1]
def f(n):return sum(c*n**h for h,c in enumerate(P))//D
def wp(i):return (-1)**(18-i)*factorial(i)*factorial(18-i)
def val(n,p):
 t=0
 while n%p==0:n//=p;t+=1
 return t
