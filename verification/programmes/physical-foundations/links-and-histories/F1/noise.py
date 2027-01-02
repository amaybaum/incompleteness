"""Other kinds of loss between contact and tests. Floating point; tie = S - [E(0,Z)+E(120,Z)+1.5(2p-1)-a0/2-a120]. F = body back at yes AND pointer blank."""
from math import sqrt,cos,sin,pi
r=sqrt(3); E2=[[1,0],[0,1]]; X=[[0,1],[1,0]]; Z=[[1,0],[0,-1]]; Y=[[0,-1j],[1j,0]]
def mul(A,B): return [[sum(a*b for a,b in zip(p,q)) for q in zip(*B)] for p in A]
def kr(A,B): return [[a*b for a in p for b in q] for p in A for q in B]
def lin(*t): n=len(t[0][1]); return [[sum(c*M[i][j] for c,M in t) for j in range(n)] for i in range(n)]
def dag(A): return [[complex(x).conjugate() for x in c] for c in zip(*A)]
def tr(A): return sum(A[i][i] for i in range(len(A))).real
P=lambda t:[[cos(t/2)**2,sin(t/2)*cos(t/2)],[sin(t/2)*cos(t/2),sin(t/2)**2]]; Q=lambda t:lin((2,P(t)),(-1,E2)); d=pi/180
P6=P(60*d); N6=lin((1,E2),(-1,P6)); C=lin((1,kr(P6,E2)),(1,kr(N6,X)))
def stats(rho):
    H=lin((.25,E2),(.75,X)); e=lambda A,B:tr(mul(rho,kr(A,B)))
    a,b,c,f=e(Q(0),Z),e(Q(120*d),Z),e(Q(0),H),e(Q(120*d),H); S=a+b+c-f
    w=mul(mul(C,rho),C); p=(1+tr(mul(w,kr(Q(0),E2))))/2; full=tr(mul(w,kr(P(0),P(0))))
    T=[[e(A,B) for B in (X,Y,Z)] for A in (X,Y,Z)]; M=mul(T,[list(c) for c in zip(*T)])
    # two largest eigenvalues of T T^t: trace minus the smallest (power iteration on shifted matrix)
    t=sum(M[i][i] for i in range(3)); sh=lin((-1,M),(t,[[1,0,0],[0,1,0],[0,0,1]])); v=[1,.7,.3]
    for _ in range(200):
        v=[sum(x*y for x,y in zip(R,v)) for R in sh]; n=sqrt(sum(x*x for x in v)) or 1; v=[x/n for x in v]
    small=t-n if t>0 else 0
    tie=S-(a+b+1.5*(2*p-1)-.5*e(Q(0),E2)-e(Q(120*d),E2))
    return S,p,full,2*sqrt(max(0,t-small)),tie
psi=mul(mul(C,kr(P(0),P(0))),C)
def chan(rho,Ks): return lin(*[(1,mul(mul(k,rho),dag(k))) for k in Ks])
on=lambda A:kr(E2,A); onb=lambda A:kr(A,E2); s=lambda c,A:[[c*x for x in p] for p in A]
kinds={
 "pointer copied, v":lambda q:[s(sqrt((1+q)/2),on(E2)),s(sqrt((1-q)/2),on(Z))],
 "pointer flipped by chance, 1-2e":lambda q:[s(sqrt((1+q)/2),on(E2)),s(sqrt((1-q)/2),on(X))],
 "device blurred, share kept":lambda q:[s(sqrt((1+3*q)/4),on(E2))]+[s(sqrt((1-q)/4),on(M)) for M in (X,Y,Z)],
 "pointer falls back to blank, 1-g":lambda q:[on([[1,0],[0,sqrt(q)]]),on([[0,sqrt(1-q)],[0,0]])],
 "body: copied along 60":lambda q:[s(sqrt((1+q)/2),onb(E2)),s(sqrt((1-q)/2),onb(Q(60*d)))],
 "body: copied along 0":lambda q:[s(sqrt((1+q)/2),onb(E2)),s(sqrt((1-q)/2),onb(Q(0)))],
 "body: blurred":lambda q:[s(sqrt((1+3*q)/4),onb(E2))]+[s(sqrt((1-q)/4),onb(M)) for M in (X,Y,Z)],
 "phase, cos":lambda q:[on([[1,0],[0,complex(q,sqrt(1-q*q))]])]}
def cross(f,j):   # value q above which f(q)[j] > 2
    lo,hi=0.,1.
    if f(0.)[j]>2+1e-9: return 0.
    for _ in range(50):
        m=(lo+hi)/2
        if f(m)[j]>2+1e-12: hi=m
        else: lo=m
    return hi
if __name__=="__main__":
    print("kind (q = 1: no loss) | S and p at q=1/2 | F | best S | tie | fixed settings above 2 for q > ... (then p) | best settings above 2 for q >")
    for n,k in kinds.items():
        f=lambda q:stats(chan(psi,k(q))); a=f(.5); c=cross(f,0); b=cross(f,3)
        print(f"{n:33s}| {a[0]:.4f} {a[1]:.4f} | {a[2]:.4f} | {a[3]:.4f} | {max(abs(f(x/7)[4]) for x in range(8)):.1e} | {c:.4f} ({f(c)[1]:.4f}) | {b:.4f}")
    print("contact of strength g (no: pointer turns by g; g=180 is the full contact), no loss, H as before, full-strength reverse of the same g:")
    for g in (180,150,120,90,60,30):
        R=[[cos(g*d/2),-sin(g*d/2)],[sin(g*d/2),cos(g*d/2)]]; V=lin((1,kr(P6,E2)),(1,kr(N6,R))); rho=mul(mul(V,kr(P(0),P(0))),dag(V)); x=stats(rho); print(g,"S fixed settings",round(x[0],4),"best settings",round(x[3],4))
    import itertools
    print("S from p for v: best settings 2*sqrt(1+(8p-5)^2/12):",[(p,round(2*sqrt(1+(8*p-5)**2/12),4)) for p in (.625,.75,7/8,23/24,1)])
