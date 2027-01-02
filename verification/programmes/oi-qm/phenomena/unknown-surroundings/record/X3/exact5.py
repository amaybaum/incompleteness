"""exact law for T = 5, one column: all 2^18 patterns of the 18 cells that can matter; raw rule, wide box; then the information for any rho (exact polynomial weights)"""
from eng import *
from math import log2, comb
def table(T=5):
    cells=[(s,x,y,z) for s in (0,1) for x in range(-5,6) for y in range(-5,6) for z in range(1,7) if (x+y+z+s)%2==0 and abs(x)+abs(y)+z<=T-1-(s==0) and (s,x,y,z)!=(1,0,0,1)]
    m=len(cells); 
    if T==5: assert m==18
    n=2**m; O=8; idx=np.arange(n,dtype=np.uint32); H=[]
    for b in (0,1):
        w=World(n,2*O+1,2*O+1,2*O+1)
        if b: w.flip(0,O,O,O); w.flip(1,O,O,O+1)
        for i,(s,x,y,z) in enumerate(cells): w.flip(s,O+x,O+y,O+z,(idx>>i)&1)
        key=np.zeros(n,np.int64)
        def see(t,W):
            if t>=2: key[:]|=bits(W(O,O,O if t%2==0 else O-1),n).astype(np.int64)<<(t-2)
        w.run(T,see); H.append(key)
    wt=np.zeros(n,int)
    for i in range(m): wt+=(idx>>i)&1
    return H,wt,m
def info(H,wt,m,r):
    p=r**wt*(1-r)**(m-wt); P=[np.bincount(h,p,16) for h in H]
    return float(p[H[0]!=H[1]].sum()), sum(P[w][k]/2*log2(2*P[w][k]/(P[0][k]+P[1][k])) for w in (0,1) for k in range(16) if P[w][k]>0)
if __name__=="__main__":
    H=table()
    for r in (.003,.03,.1,.3,.5): print("exact T 5 rho",r,"known %.5f unknown %.5f"%info(*H,r))
