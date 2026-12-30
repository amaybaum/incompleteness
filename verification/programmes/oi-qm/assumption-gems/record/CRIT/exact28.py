# exact world, S = 14/5: ONE shared fair sign c. A's answer a, digits x,p; the change depends on c and the two x digits only.
from fractions import Fraction as F
from itertools import product
R=(1,-1); Q={0:{(1,1,-1):F(1,10),(-1,1,1):F(1,10),(-1,-1,-1):F(8,10)},1:{(1,1,1):F(1,10),(-1,1,-1):F(1,10),(-1,-1,1):F(8,10)}}  # (a,x,p) for c=+1; c=-1 turns all three signs
def g(c,x,y): x,y=c*x,c*y; return 1 if x==y==1 else 0 if x==y else -1
S=0; one={}
for c in R:
    for s in (0,1):
        for (a,x,p),w in Q[s].items():
            S+=w/2*(a*x+(-1)**s*a*p)
            for nm,v in (("a",c*a),("x",c*x),("p",c*p)): one[nm,s]=one.get((nm,s),0)+w/2*v
print("S",S,float(S),"single means",{k:str(v) for k,v in one.items()})
for s,t in product((0,1),repeat=2):
    T={}; far=[0,0]; fx=0
    for c in R:
        for (a,x,p),w in Q[s].items():
            for (b,y,q),v in Q[t].items():
                a1,x1,p1,b1,y1,q1=(c*z for z in (a,x,p,b,y,q))
                for k in R:
                    m=w*v/2*F(1+k*g(c,x1,y1),2); n1=x1*y1; n2=p1*q1*k; T[n1,n2]=T.get((n1,n2),0)+m; far[0]+=m*n2*a1*b1; far[1]+=m*p1*q1*a1*b1
    print("A asks",s,t,"notes table",{k:str(v) for k,v in sorted(T.items())},"n2*a*b",far[0],"separate p",far[1])
