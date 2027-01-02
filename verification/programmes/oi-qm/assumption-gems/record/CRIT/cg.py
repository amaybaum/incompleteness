# claim 2, own method: linear program over hidden causes (columns), new causes found by random search on the dual. mode even: A's answer fair in every cause (as in Lean). free: not demanded.
import sys,numpy as np,time
from itertools import product
from scipy.optimize import linprog
mode,tmax,seed=sys.argv[1],float(sys.argv[2]),int(sys.argv[3]); rng=np.random.default_rng(seed)
U=np.array(list(product((1,-1),repeat=3)),float); a,x,p=U.T
dig=((x<0)*2+(p<0)).astype(int); idx=4*dig[:,None]+dig[None,:]; OH=np.eye(16)[idx]   # 8,8,16
o=np.outer; Cf=o(a*p,a*p); C1=o(x,x); C2=o(p,p); C3=o(x*p,x*p); f=[a*x+a*p,a*x-a*p]; ST=[(0,0),(0,1),(1,0),(1,1)]
def feats(Q0,Q1):
    Q=(Q0,Q1); B=len(Q0); W=[np.einsum('bi,bj->bij',Q[s],Q[t]) for s,t in ST]
    lin=[np.einsum('bij,ij,ijk->bk',w,C,OH) for C in (Cf,C2,C3) for w in W]     # coefficient of g: far, n2, n1n2
    tr=[np.einsum('bij,ij->b',w,Cf) for w in W]; n1=[np.einsum('bij,ij->b',w,C1) for w in W]
    return Q0@f[0]+Q1@f[1],np.array(lin),np.array(tr),np.array(n1)
def rows(Q0,Q1,g):
    S,lin,tr,n1=feats(Q0,Q1); v=np.einsum('cbk,bk->cb',lin,g)
    return S,np.vstack([v[0:4]-tr,v[5:8]-v[4],v[9:12]-v[8],n1[1:]-n1[0]])
def price(y,B,it=250):
    # maximise S - y.rows ; g chosen best at each step
    yf=y[:4]; y2=np.array([-y[4:7].sum(),*y[4:7]]); y3=np.array([-y[7:10].sum(),*y[7:10]]); y1=np.array([-y[10:13].sum(),*y[10:13]])
    if mode=='even': th=[np.log(rng.dirichlet(np.ones(4)*.3,B)+1e-9) for _ in range(2)]
    else: th=[np.log(rng.dirichlet(np.ones(2)*.3,B)+1e-9)]+[np.log(rng.dirichlet(np.ones(4)*.3,(B,2))+1e-9) for _ in range(2)]
    sm=lambda t: (lambda e:e/e.sum(-1,keepdims=True))(np.exp(t-t.max(-1,keepdims=True)))
    L=np.zeros((8,4)); 
    for i in range(8): L[i,int((a[i]*x[i]<0)*2+(a[i]*p[i]<0))]=.5
    ix=(x<0).astype(int); ap=((a<0)*2+(p<0)).astype(int)
    best=None
    for k in range(it):
        z=[sm(t) for t in th]
        Q=[q@L.T for q in z] if mode=='even' else [z[0][:,ix]*r[:,ix,ap] for r in z[1:]]
        S,lin,tr,n1=feats(*Q)
        co=-np.einsum('c,cbk->bk',np.concatenate([yf,y2,y3]),lin); g=np.where(co>=0,1.,-1.)
        val=S+np.abs(co).sum(1)+yf@tr-y1@n1
        G=g[:,idx]
        dQ=[np.tile(f[0],(B,1)),np.tile(f[1],(B,1))]
        for c,(s,t) in enumerate(ST):
            M=-(yf[c]*Cf*(G-1)+y2[c]*C2*G+y3[c]*C3*G+y1[c]*C1)
            dQ[s]=dQ[s]+np.einsum('bij,bj->bi',M,Q[t]); dQ[t]=dQ[t]+np.einsum('bij,bi->bj',M,Q[s])
        eta=.6 if k<it*.6 else 2.
        if k==it-1: break
        if mode=='even': 
            for s in (0,1): th[s]=th[s]+eta*(dQ[s]@L)
        else:
            dh=np.zeros((B,2)); 
            for s in (0,1):
                dr=np.zeros((B,2,4)); 
                for i in range(8): dr[:,ix[i],ap[i]]+=dQ[s][:,i]; dh[:,ix[i]]+=dQ[s][:,i]*z[1+s][:,ix[i],ap[i]]
                th[1+s]=th[1+s]+eta*dr
            th[0]=th[0]+eta*dh
    return Q,g,val
RW=[0,1,2,3,7,8,9] if mode=='even' else list(range(13))
t0=time.process_time(); cols=[];Ss=[];keep=[]
def add(Q,g):
    S,r=rows(Q[0],Q[1],g)
    for b in range(len(S)): cols.append(r[:,b]);Ss.append(S[b]);keep.append((Q[0][b],Q[1][b],g[b]))
Q,g,v=price(np.zeros(13),60,30); add(Q,g); gg=np.where(rng.random((60,16))<.5,1.,-1.); add(Q,gg)
Q,g,v=price(rng.normal(size=13),100,30); add(Q,g); add(Q,np.ones_like(g))
add([Q[0],Q[0]],np.ones_like(g)); ub=9; n=0
while time.process_time()-t0<tmax:
    A=np.array(cols).T; m=A.shape[1]
    z=linprog(-np.array(Ss),A_eq=np.vstack([A[RW],np.ones(m)]),b_eq=np.r_[np.zeros(len(RW)),1],bounds=(0,None),method='highs')
    if z.eqlin is None or z.eqlin.marginals is None or z.x is None: print(z.message); raise SystemExit
    y=np.zeros(14); y[RW]=-z.eqlin.marginals[:-1]; Q,g,v=price(y[:13]+rng.normal(size=13)*.02*(n%2),150); n+=1
    ub=min(ub,v.max()) if n%2 else ub
    k=np.argsort(-v)[:25]; add([Q[0][k],Q[1][k]],g[k])
    if n%8==1: print(n,"S reached",-z.fun,"best new column value",v.max(),flush=True)
A=np.array(cols).T
z=linprog(-np.array(Ss),A_eq=np.vstack([A[RW],np.ones(A.shape[1])]),b_eq=np.r_[np.zeros(len(RW)),1],bounds=(0,None),method='highs')
print(mode,"FINAL S",-z.fun,"residual",abs(A@z.x).max())
np.set_printoptions(precision=3,suppress=True,linewidth=170)
for j in np.argsort(-z.x)[:12]:
    if z.x[j]>1e-6: print("w %.4f S %.3f"%(z.x[j],Ss[j]),"Q0",keep[j][0],"Q1",keep[j][1],"g",keep[j][2].astype(int))
np.save("sol_%s.npy"%mode,np.array([np.r_[z.x[j],keep[j][0],keep[j][1],keep[j][2]] for j in range(len(z.x)) if z.x[j]>1e-9]))
