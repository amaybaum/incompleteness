# how well can B find a1 with the menu X,P,XX,PP,XP,PX, A's question x+p given; other halves: answers known (1) or unknown (0)
import numpy as np, itertools as I, sys
X=np.diag([1.,-1]);P=np.array([[0,1.],[1,0]]);E=np.eye(2);r=2**-.5
def op(w):
    m=np.ones((1,1))
    for c in w: m=np.kron(m,{'X':X,'P':P,'I':E}[c])
    return m
for n,dep in((3,int(sys.argv[1])),):
  M=[op(w) for w in I.product('IXP',repeat=n) if 1<=sum(c!='I' for c in w)<=2]; N=2**n
  Q=[[(np.eye(N)+z*m)/2 for z in(1,-1)] for m in M]
  for known in (1,):
    D=(X+P)*r/2
    for i in range(n-1): D=np.kron(D,(E+known*(X+P)*r)/2)
    memo={}
    def V(D,d):
        b=abs(np.trace(D))
        if d==0 or abs(D).max()<1e-12: return b
        s=abs(D).max(); k=(d,tuple(np.round((D/s).ravel(),7)+0.))
        if k not in memo: memo[k]=max(sum(V(q @ D@q,d-1) for q in qq) for qq in Q)/s
        return memo[k]*s
    print('halves',n,'others known',known,[round(V(D,d),6) for d in range(1,dep+1)],flush=True)
G=(X+P)*r; print('direct quantum question (X+P)/sqrt2 on one half: fit',np.trace(G @ (G/2)))
