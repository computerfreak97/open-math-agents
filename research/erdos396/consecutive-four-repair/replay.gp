\\ Independent high-precision PARI evaluation using the index floor(2/beta) directly.
\p 80
shell(b)=sum(k=floor(2/b),250,log(max(1,min(b,2/k)*(k+1)/2))/2^(k-1));
s=shell(1/2); v=shell(1/3); h=log(3/2); m=log(4/3);
old=6*s+5*(h+m/2)/6; extra=s+m/4+h/2;
primary=h/3; secondary=(s-v)/2;
marg=1-old-extra+primary*(5*s+h/2+v)+secondary*(5*s+h/2);
print(marg); print(marg-16*shell(1/6)); print(marg-16*shell(1/7));
if(marg<0.0021103 || marg-16*shell(1/6)<0.00094 || marg-16*shell(1/7)<0.00185,error("failed replay"));
quit
