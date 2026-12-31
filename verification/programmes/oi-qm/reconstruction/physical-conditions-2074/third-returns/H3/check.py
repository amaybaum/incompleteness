from fractions import Fraction as F
from itertools import combinations
def I(P,n): return sum((-1)**(n-r)*P(c) for r in range(n+1) for c in combinations(range(n),r))
# full-beam-only counterexample, s=(a+b)/sqrt2, t=(a-b)/sqrt2 ; use s^2,t^2 rational
def T(a,b):
    s2=F((a+b)**2)/2; t2=F((a-b)**2)/2
    return s2**2+2*t2-t2**2
G=[F(i,10) for i in range(-10,11)]
print("T = a^2+b^2-2ab(1-a^2-b^2):",all(T(a,b)==a*a+b*b-2*a*b*(1-a*a-b*b) for a in G for b in G))
print("full 3-4-5:",T(F(3,5),F(4,5)),"blocked:",T(F(3,5),0),T(0,F(4,5)),"attenuated (1/2,1/2):",T(F(1,2),F(1,2)))
print("I3 of s^4, three sources 1/3:",I(lambda S:F(len(S),3)**4,3))
# integer box: solution space dimension, exact mod a large prime gives an UPPER bound check: rank_p<=rank_Q
p=(1<<61)-1
def dim(N):
    n1=4*N+1; n2=2*N+1; tot=2*n1+2*n2; piv={}
    for a in range(-N,N+1):
        for b in range(-N,N+1):
            r={a+b+2*N:1,n1+a-b+2*N:1,2*n1+a+N:p-1,2*n1+n2+b+N:p-1}
            while r:
                c=min(r)
                if c not in piv:
                    inv=pow(r[c],p-2,p); piv[c]={k:v*inv%p for k,v in r.items()}; break
                f=r[c]
                for k,v in piv[c].items():
                    x=(r.get(k,0)-f*v)%p
                    if x: r[k]=x
                    else: r.pop(k,None)
    return tot-len(piv)
print("solution dimension, N=1..8:",[dim(N) for N in range(1,9)],"(7 = quadratics + parity)")
for N in (1,2,5,10):
    al=F(1,4*N*N); g=lambda n:al*(n*n+n%2); h=lambda n:al*(n*n-n%2)
    R=range(-N,N+1)
    print("N",N,"P in [0,1]:",all(0<=f<=1 for a in R for b in R for f in (g(a+b),h(a-b))),"max total",max(g(a+b)+h(a-b) for a in R for b in R),"I3",g(3)-3*g(2)+3*g(1),"1/N^2",F(1,N*N))
# chain example: ports Z; F0,1=(Z+-X)/sqrt2; x=0 Z eigenvectors, x=1 X eigenvectors; S^2 = 8 exactly: each E = +-1/sqrt2
print("chain example: sqrt2*E =",[ [ (1 if (x,y)!=(1,1) else -1) for y in (0,1)] for x in (0,1)],"-> S=4/sqrt2")
# C2's integer ensembles use different totals
print("C2 totals a^2+b^2:",[a*a+b*b for a,b in [(1,0),(1,-3)]],[a*a+b*b for a,b in [(1,0),(2,1),(1,-3)]])
