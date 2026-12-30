# P3 within four acts: does a world WITHOUT links between B's halves exist? Digits after the first comparison 12 (root, 16 cases) and after a second
# comparison 23 or 13 (64 cases per note) must give all separate products, and x,p of the untouched half must stay what they were.
import sys; exec(open('NEED/plan5.py').read().split("if __name__")[0]); import time
cs=list(I.product((None,0,1),repeat=3)); O=[op({i:(X,P)[k] for i,k in enumerate(c) if k is not None}) for c in cs]
a6=np.array(list(I.product((1,-1),repeat=6)),float); a4=np.array(list(I.product((1,-1),repeat=4)),float)
M6=np.array([np.prod([a6[:,2*i+k] for i,k in enumerate(c) if k is not None],axis=0)*np.ones(64) for c in cs])
c4=[c for c in cs if c[2] is None]; M4=np.array([np.prod([a4[:,2*i+k] for i,k in enumerate(c) if k is not None],axis=0)*np.ones(16) for c in c4])
import pickle; sol={}
for first in('XX12','PP12','XP12','PX12'):
    for z in(1,-1):
        x,q=after((first,),(z,)); val=lambda y,Q: float(y @ Q@y/q)
        nodes=[(g+h,n) for h in('23','13') for g in('XX','PP','XP','PX') for n in(1,-1)]
        nv=16+64*len(nodes); R=[];b=[]
        for r,c in zip(M4,c4): v=np.zeros(nv); v[:16]=r; R.append(v); b.append(val(x,O[cs.index(c)]))
        for j,(g,n) in enumerate(nodes):
            y=(x+n*(acts[g][1] @ x))/2
            for r,Q in zip(M6,O): v=np.zeros(nv); v[16+64*j:80+64*j]=r; R.append(v); b.append(val(y,Q))
        for j in range(0,len(nodes),2):
            h=0 if nodes[j][0][2:]=='23' else 1; v=np.zeros(nv); v[:16]=-a4[:,2*h]*a4[:,2*h+1]
            for t in(j,j+1): v[16+64*t:80+64*t]=a6[:,2*h]*a6[:,2*h+1]
            R.append(v); b.append(0.)
        A=np.array(R); b=np.array(b); t=time.process_time()
        # Lawson-Hanson, keep solution
        n=nv; w_=np.zeros(n); Pn=np.zeros(n,bool); w=A.T @ b
        for it in range(4000):
            if not (~Pn).any() or w[~Pn].max()<1e-9: break
            j=np.argmax(np.where(Pn,-9,w)); Pn[j]=True
            while True:
                s=np.zeros(n); s[Pn]=np.linalg.lstsq(A[:,Pn],b,rcond=None)[0]
                if s[Pn].min()>1e-13: break
                k=Pn&(s<=1e-13); al=(w_[k]/(w_[k]-s[k]+1e-300)).min(); w_=w_+al*(s-w_); Pn&=w_>1e-13
            w_=s; w=A.T @ (b-A @ w_)
        d=np.linalg.norm(A @ w_-b); sol[first,z]=(nodes,w_)
        print(first,z,'chance %.3f'%q,'distance %.2e'%d,'E[x1p1] %.4f E[x2p2] %.4f'%(w_[:16] @ (a4[:,0]*a4[:,1]),w_[:16] @ (a4[:,2]*a4[:,3])),'%.1fs'%(time.process_time()-t),flush=True)
pickle.dump(sol,open('NEED/lp4.pkl','wb'))
