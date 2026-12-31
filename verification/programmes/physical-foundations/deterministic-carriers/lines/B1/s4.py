# four parties A,D first; then B~C mutually out of cone. Projection on ABD and ACD marginals.
import numpy as np, itertools, sys, pickle
from scipy.optimize import linprog
import scipy.sparse as sp
pts=list(itertools.product((1,-1),repeat=6)) # a,d,b0,b1,c0,c1
P=np.array(pts); n=64; XW=list(itertools.product((0,1),repeat=2)); N=4*n
def row(s,v): r=np.zeros(N); i=XW.index(s); r[i*n:(i+1)*n]=v; return r
a,d=P[:,0],P[:,1]; b=P[:,2:4]; c=P[:,4:6]
one=np.ones(n)
BC=[one]+[b[:,0],b[:,1],c[:,0],c[:,1]]+[b[:,y]*c[:,z] for y in(0,1) for z in (0,1)]
def build(strong):
    Aeq=[];beq=[]
    for s in XW: Aeq.append(row(s,one)); beq.append(1.)
    for f in BC[1:]:
        for s in XW[1:]: Aeq.append(row(s,f)-row((0,0),f)); beq.append(0.)
    for f in (BC if strong else BC[:0]):
        for x in(0,1): Aeq.append(row((x,0),a*f)-row((x,1),a*f)); beq.append(0.)
        for w in(0,1): Aeq.append(row((0,w),d*f)-row((1,w),d*f)); beq.append(0.)
    co=[];R=[]
    # coordinate: (x or None, w or None, 'B'/'C' or None, setting)
    for x in (None,0,1):
        for w in (None,0,1):
            for t in [(None,0),('B',0),('B',1),('C',0),('C',1)]:
                if x is None and w is None and t[0] is None: continue
                f=one if t[0] is None else (b if t[0]=='B' else c)[:,t[1]]
                f=f*(a if x is not None else 1)*(d if w is not None else 1)
                co.append((x,w)+t); R.append(row((x or 0,w or 0),f))
    return np.array(Aeq),np.array(beq),np.array(R),co
def vis(M,E):
    Aeq,beq,R,co=M; k,_=R.shape
    A=np.vstack([np.hstack([Aeq,np.zeros((len(Aeq),1))]),np.hstack([R,-E[:,None]])])
    r=linprog(np.r_[np.zeros(N),-1.],A_eq=sp.csr_matrix(A),b_eq=np.r_[beq,np.zeros(k)],bounds=[(0,None)]*N+[(None,None)],method='highs')
    if r.x is None: return None,None
    return r.x[-1], r.eqlin.marginals[len(Aeq):]
def lmax(M,w):
    Aeq,beq,R,co=M
    r=linprog(-(w@R),A_eq=sp.csr_matrix(Aeq),b_eq=beq,bounds=(0,None),method='highs'); return -r.fun
X=np.array([[0,1],[1,0.]]);Z=np.diag([1.,-1]);I=np.eye(2)
def obs(t): return np.cos(t)*Z+np.sin(t)*X
def k4(p): return np.kron(np.kron(np.kron(p[0],p[1]),p[2]),p[3])  # order A,D,B,C
def term(cc,O):
    x,w,t,s=cc; p=[I,I,I,I]
    if x is not None:p[0]=O[0][x]
    if w is not None:p[1]=O[1][w]
    if t=='B':p[2]=O[2][s]
    if t=='C':p[3]=O[3][s]
    return p
def qop(co,w,O): return sum(ww*k4(term(cc,O)) for cc,ww in zip(co,w) if abs(ww)>1e-12)
def corr(co,psi,O): return np.array([psi@k4(term(cc,O))@psi for cc in co])
def seesaw(co,w,O,it=20):
    O=[list(o) for o in O]; act=[(cc,ww) for cc,ww in zip(co,w) if abs(ww)>1e-12]
    for _ in range(it):
        e,v=np.linalg.eigh(qop(co,w,O)); psi=v[:,-1]
        for p in range(4):
            for s in(0,1):
                m={'z':0,'x':0,'i':0}
                for cc,ww in act:
                    use=(p==0 and cc[0]==s)or(p==1 and cc[1]==s)or(p==2 and cc[2]=='B' and cc[3]==s)or(p==3 and cc[2]=='C' and cc[3]==s)
                    if not use: continue
                    q=term(cc,O)
                    for nme,mm in(('z',Z),('x',X),('i',I)): q[p]=mm; m[nme]+=ww*(psi@k4(q)@psi)
                r=np.hypot(m['z'],m['x'])
                if r<1e-12: continue
                O[p][s]=(m['z']*Z+m['x']*X)/r if r>=abs(m['i']) else np.sign(m['i'])*I
    e,v=np.linalg.eigh(qop(co,w,O)); return e[-1],v[:,-1],O
def show(co,w):
    out=[]
    for cc,ww in zip(co,w):
        if abs(ww)>1e-6: out.append(f"{ww:+.4g}<{'A%d'%cc[0] if cc[0] is not None else ''}{'D%d'%cc[1] if cc[1] is not None else ''}{cc[2]+str(cc[3]) if cc[2] else ''}>")
    return ' '.join(out)
def search(M,T,seed,tlim=50):
    import time; t0=time.time()
    rng=np.random.default_rng(seed); co=M[3]; best=1+1e-7; res=None
    for t in range(T):
        if time.time()-t0>tlim: break
        O=[[obs(rng.uniform(0,2*np.pi)) for _ in(0,1)] for _ in range(4)]
        psi=rng.normal(size=16); psi/=np.linalg.norm(psi); last=0
        for it in range(15):
            E=corr(co,psi,O); v,w=vis(M,E)
            if v is None or v<1e-9 or v>1e3: break
            w=w/np.abs(w).max(); q,psi,O=seesaw(co,w,O,6); L=lmax(M,w); r=q/L
            if abs(r-last)<1e-7: break
            last=r
        if last>best+1e-6: best=last; res=(w,O,psi,L,q); print(t,f"Q/L {best:.6f} L {L:.4f} Q {q:.4f}",flush=True)
    return best,res
if __name__=="__main__":
    M=build(sys.argv[1]=='strong'); b_,res=search(M,10**6,int(sys.argv[2]),float(sys.argv[3]))
    if res: print(show(M[3],res[0])); pickle.dump(res,open(f"res_{sys.argv[1]}_{sys.argv[2]}.pkl","wb"))
