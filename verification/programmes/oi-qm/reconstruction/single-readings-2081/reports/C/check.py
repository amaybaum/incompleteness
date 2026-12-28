from fractions import Fraction as F
import itertools, random
P=2**31-1
random.seed(1)
def rank(M):
    M=[r[:] for r in M]; r=0
    for c in range(len(M[0])):
        p=next((i for i in range(r,len(M)) if M[i][c]%P),None)
        if p is None: continue
        M[r],M[p]=M[p],M[r]; iv=pow(M[r][c],P-2,P); M[r]=[x*iv%P for x in M[r]]
        for i in range(len(M)):
            if i!=r and M[i][c]%P:
                f=M[i][c]; M[i]=[(x-f*y)%P for x,y in zip(M[i],M[r])]
        r+=1
    return r
def tens(L):
    o=[1]
    for v in L: o=[a*b for a in o for b in v]
    return o
def unit(D):  # rational unit vector (stereographic)
    t=[F(random.randint(-5,5),random.randint(1,5)) for _ in range(D-1)]; s=sum(x*x for x in t)
    return [2*x/(1+s) for x in t]+[(s-1)/(1+s)]
md=lambda x:x.numerator*pow(x.denominator,P-2,P)%P
# T: numbers of a pair, local part, and an alike fully known, perfectly separable couple
def pair(n1,n2,n12): return [1]+tens([n1,n12])+tens([n2,n12])+tens([n1,n2])
def loc(n1,n2,n12):
    z=n12[-1]; return [1]+[x*z for x in n1]+[x*z for x in n2]+tens([n1,n2])
for D in (2,3):
    S=[[unit(D) for _ in range(3)] for _ in range(60)]
    f=lambda G:rank([[md(F(x)) for x in G(*s)] for s in S])
    print("T D",D,"pair numbers",f(pair),"local",f(loc))
    u=[F(1)]+[F(0)]*(D-1); m=[-x for x in u]
    A,B=pair(u,u,u),pair(u,u,m); q=lambda s:(1+s[1])/2
    print(" alike",loc(u,u,u)==loc(u,u,m),"different",A!=B,"reading",q(A),q(B),"range ok",all(0<=q(pair(*s))<=1 for s in S))
# real bits: numbers for n cells; pure states' squares determine psi up to sign: control on random integer psi
for n in (1,2,3):
    V=[[random.randint(1,P-1) for _ in range(2**n)] for _ in range(4**n)]
    print("real n",n,"numbers",rank([[a*b%P for a in v for b in v] for v in V]),"local",3**n)
# half turns about perpendicular axes: action on cell and the hidden sign
for d in range(2,8):
    pr=[1]*d
    for i in range(d): pr=[x*(1 if j==i else -1) for j,x in enumerate(pr)]
    print("d",d,"cell",pr[0],"hidden",(-1)**d)
