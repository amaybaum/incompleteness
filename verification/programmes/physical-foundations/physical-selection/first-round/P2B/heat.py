import numpy as np
from rules import *
def step_reflect(X,P):           # exact energy: reflect about the neighbour mean when that is a whole number, else stay
    S=sum(nb(X)); return np.where(S%3==0,S//3-P,P)
def energy(X,P): return sum(((X-Y)**2).sum() for Y in nb(P))/X.size
def pairs(rule,L,lam,B,A,T,rng,warm=20):
    X=rng.integers(-A,A+1,(L,)*3);P=rng.integers(-A,A+1,(L,)*3); q=10**7
    f={'sum':lambda X,P:step_sum(X,P,0,False),'reflect':step_reflect,'link':lambda X,P:2*X-P+sum(phi(Y-X) for Y in nb(X))}[rule]
    for _ in range(warm): X,P=f(X,P),X
    x=np.arange(L);k=2*np.pi/lam;w=np.arccos((np.cos(k)+2)/3)
    U,V=X.copy(),P.copy()
    U=U+np.rint(B*np.cos(k*x)).astype(int)[:,None,None];V=V+np.rint(B*np.cos(k*x+w)).astype(int)[:,None,None]
    e=np.exp(-1j*k*x)[:,None,None]; out=[]
    for t in range(T+1):
        if t%(T//8)==0:
            a=((U-X)*e).mean()*2;b=((V-P)*e).mean()*2
            z=(b-a*np.exp(-1j*w))/(np.exp(1j*w)-np.exp(-1j*w)); z2=a-z     # two travelling parts
            out.append((t,round(max(abs(z),abs(z2))/B,2),round(float(X.var()),2),round(energy(X,P),2)))
        X,P=f(X,P),X;U,V=f(U,V),U
    return out
if __name__=='__main__':
    rng=np.random.default_rng(5)
    for r in('sum','link','reflect'):
        print(r,'tick, wave amplitude left, variance of background, energy per cell');print('  ',pairs(r,32,16,3,1,320,rng))
