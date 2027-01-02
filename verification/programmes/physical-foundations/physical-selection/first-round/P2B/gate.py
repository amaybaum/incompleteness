import numpy as np,sys
from rules import *
def run(rule,q,A,warm,B,rng,L=48,lam=16,p=.275,h=.45,follow=0):
    st=STEP[rule]; c=q//2; X=rng.integers(-A,A+1,(L,)*3)+c; P=rng.integers(-A,A+1,(L,)*3)+c
    for _ in range(warm): X,P=st(X%q,P%q,q),X
    if B:
        x=np.arange(L); k=2*np.pi/lam; w=np.arccos((np.cos(k)+2)/3)
        X=X+np.rint(B*np.cos(k*x))[:,None,None].astype(int); P=P+np.rint(B*np.cos(k*x+w))[:,None,None].astype(int)
    X%=q;P%=q
    sites=[(i,j,k) for i in range(6,L,12) for j in range(6,L,12) for k in range(6,L,12)]
    ab=rng.integers(0,2,(len(sites),2))
    Hs=int(round(h*q)); Pp=int(round(p*q))
    X0,P0=X.copy(),P.copy()
    for (i,j,k),(a,b) in zip(sites,ab):
        X[i-1,j,k]=(X[i-1,j,k]+a*Hs)%q; X[i+1,j,k]=(X[i+1,j,k]+b*Hs)%q; P[i,j,k]=(P[i,j,k]-Pp)%q
    for _ in range(2): X,P=st(X,P,q),X
    d=dev(X,q,c)
    out=np.array([[d[i,j+s,k] for s in(1,-1)]+[d[i,j,k+s] for s in (1,-1)] for i,j,k in sites])/q
    return ab,out,sites
if __name__=='__main__':
    rng=np.random.default_rng(1)
    for rule in ('sum','link'):
        ab,out,_=run(rule,4095 if rule=='link' else 4096,0,0,0,rng)
        for s in ((0,0),(0,1),(1,0),(1,1)): print(rule,s,out[(ab==s).all(1)][0].round(3))
