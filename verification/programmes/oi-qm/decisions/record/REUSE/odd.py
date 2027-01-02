import numpy as np,sys
sys.path.insert(0,'REUSE')
from life import torus,ring
def life(M,par,q,T):
    n=len(M);F=M.astype(float);U0=np.zeros((n,n));U1=np.eye(n);out=[];k=par==0
    for t in range(1,T+1):
        U0,U1=U1,(F@U1-U0)%q;a=U1;b=-U0%q
        r=np.zeros(n,bool);r[0]=True
        ok=(a[:,~k]==0).all(1)&(b[:,k&~r]==0).all(1)&(b[:,0]==0)&(a[:,0]!=0)
        out.append(int(ok.sum()))
    return out
for d,L in((3,5),(3,7),(3,9),(3,6),(2,9),(2,13),(1,11),(1,15)):
    M,I=torus(L,d);c=lambda x:min(x,L-x) if L%2 else x
    par=np.array([sum(c(x) for x in v)%2 for v in I])
    print('odd/even torus',L,'^',d,'q 5 cells per tick:',life(M,par,5,9),flush=True)
