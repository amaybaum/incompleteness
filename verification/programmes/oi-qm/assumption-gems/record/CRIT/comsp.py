# claim 2, change NOT depending on the cause, A's answer may be biased by the cause
import numpy as np,sys,time
from itertools import product
from scipy.optimize import minimize
K=int(sys.argv[1]); rng=np.random.default_rng(int(sys.argv[2])); o=np.array(list(product((1,-1),repeat=3)),float); a,x,p=o.T
dig=((x<0)*2+(p<0)).astype(int); idx=4*dig[:,None]+dig[None,:]; ix=(x<0).astype(int); ap=((a<0)*2+(p<0)).astype(int); O=np.outer; F=O(a*p,a*p);N2=O(p,p);NN=O(x*p,x*p); ST=[(0,0),(0,1),(1,0),(1,1)]
nq=K*18; n=K+nq+16
def parts(v):
    w=v[:K]; z=v[K:K+nq].reshape(K,18); h=z[:,:2]; r=z[:,2:].reshape(K,2,2,4); return w,z,h,r,v[-16:]
def Qs(h,r): return h[:,None,ix]*r[:,:,ix,ap]
def evalall(v):
    w,z,h,r,g=parts(v); Q=Qs(h,r); G=g[idx]; Ms=[F*(G-1),N2*G,NN*G]; Cs=[F,N2,NN]
    val=np.zeros((3,4)); J=np.zeros((3,4,n)); fs=[a*x+a*p,a*x-a*p]
    dQ=np.zeros((3,4,K,2,8))
    for c in range(3):
        for k,(s,t) in enumerate(ST):
            A1=Q[:,t]@Ms[c].T; B1=Q[:,s]@Ms[c]; m=(Q[:,s]*A1).sum(1); val[c,k]=w@m; J[c,k,:K]=m
            dQ[c,k,:,s]+=w[:,None]*A1; dQ[c,k,:,t]+=w[:,None]*B1
            J[c,k,-16:]=np.bincount(idx.ravel(),(Cs[c]*np.einsum('l,li,lj->ij',w,Q[:,s],Q[:,t])).ravel(),16)
    S=0; gS=np.zeros(n); dS=np.zeros((K,2,8))
    for s in (0,1): e=Q[:,s]@fs[s]; S+=w@e; gS[:K]+=e; dS[:,s]=w[:,None]*fs[s]
    def back(D):
        out=np.zeros((K,18)); R=np.zeros((K,2,2,4))
        for i in range(8):
            for s in (0,1): out[:,ix[i]]+=D[:,s,i]*r[:,s,ix[i],ap[i]]; R[:,s,ix[i],ap[i]]+=D[:,s,i]*h[:,ix[i]]
        out[:,2:]=R.reshape(K,16); return out.ravel()
    gS[K:K+nq]=back(dS)
    for c in range(3):
        for k in range(4): J[c,k,K:K+nq]=back(dQ[c,k])
    return S,gS,val,J
norm=[np.r_[np.ones(K),np.zeros(nq+16)]]
for l in range(K):
    for rg in [(0,2)]+[(2+4*q,6+4*q) for q in range(4)]: e=np.zeros(n); e[K+18*l+rg[0]:K+18*l+rg[1]]=1; norm.append(e)
norm=np.array(norm); T=[(0,0),(0,1),(0,2),(0,3)]
def con(v): _,_,val,_=evalall(v); return np.r_[norm@v-1,val[0],val[1,1:]-val[1,0],val[2,1:]-val[2,0],sp(v)[0]]
def jac(v): _,_,_,J=evalall(v); return np.vstack([norm,J[0],J[1,1:]-J[1,0],J[2,1:]-J[2,0],sp(v)[1][None]])
def sp(v):
    w,z,h,r,g=parts(v); Q=Qs(h,r); e=(Q[:,0]-Q[:,1])@p; J=np.zeros(n); J[:K]=e; H_=np.zeros((K,18)); R_=np.zeros((K,2,2,4))
    for i in range(8):
        for s,sgn in ((0,1),(1,-1)): H_[:,ix[i]]+=sgn*w*p[i]*r[:,s,ix[i],ap[i]]; R_[:,s,ix[i],ap[i]]+=sgn*w*p[i]*h[:,ix[i]]
    H_[:,2:]=R_.reshape(K,16); J[K:K+nq]=H_.ravel(); return w@e,J
t0=time.process_time(); H=[]; best=(0,None)
while time.process_time()-t0<float(sys.argv[3]):
    v=np.concatenate([rng.dirichlet(np.ones(K))]+[np.concatenate([rng.dirichlet(np.ones(2)*.5)]+[rng.dirichlet(np.ones(4)*.4) for _ in range(4)]) for l in range(K)]+[rng.uniform(-1,1,16)])
    z=minimize(lambda v:(lambda e:(-e[0],-e[1]))(evalall(v)),v,jac=True,constraints={'type':'eq','fun':con,'jac':jac},bounds=[(0,1)]*(n-16)+[(-1,1)]*16,method='SLSQP',options={'maxiter':200,'ftol':1e-9})
    if abs(con(z.x)).max()<1e-6:
        H.append(-z.fun)
        if -z.fun>best[0]: best=(-z.fun,z.x)
print("common change, single p silent, A's answer may be biased: K",K,"good runs",len(H),"best",best[0],np.round(sorted(H)[-6:],4))
if best[1] is not None:
    w,_,h,r,g=parts(best[1]); Q=Qs(h,r); np.save("comsp%d.npy"%K,np.array([np.r_[w[l],Q[l,0],Q[l,1],g] for l in range(K)]))
