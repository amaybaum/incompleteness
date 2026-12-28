# P2 in d=3: search for U = al*Phi + i n.sigma, |n|^2 = 1-al^2 Phi^2 on simple cubic / bcc steps by least squares; d=2 as control
import numpy as np
rng=np.random.default_rng(0)
def feats(O,k): 
    return np.concatenate([np.cos(k@O.T),np.sin(k@O.T)],1)
def best(O,al,tries=12):
    d=O.shape[1];O2=O[[i for i in range(len(O)) if tuple(O[i])>tuple(-O[i])]]
    k=rng.uniform(-np.pi,np.pi,(200,d));X=feats(O2,k);ph=np.cos(k@O.T).mean(1);b=1e9
    for _ in range(tries):
        A=rng.normal(size=(X.shape[1],3))*.4;lam=1.
        f=lambda A:((X@A)**2).sum(1)-(1-al**2*ph**2)
        r=f(A)
        for _ in range(60):
            n=X@A;J=(2*n[:,None,:]*X[:,:,None]).reshape(len(k),-1)
            dA=np.linalg.solve(J.T@J+lam*np.eye(J.shape[1]),J.T@r).reshape(A.shape);r2=f(A-dA)
            if (r2**2).sum()<(r**2).sum(): A=A-dA;r=r2;lam=max(lam*.3,1e-9)
            else: lam*=4
        b=min(b,np.sqrt((r**2).mean()))
    return b
E3=np.vstack([np.eye(3),-np.eye(3)]);E2=np.vstack([np.eye(2),-np.eye(2)])
B=np.array([[a,b,c] for a in(1,-1) for b in(1,-1) for c in(1,-1)])*1.
FC=np.array([v for v in np.ndindex(3,3,3) if sum(abs(np.array(v)-1))==2])-1.
for nme,O in(('d=2 square',E2),('d=3 simple cubic, 6 steps',E3),('d=3 bcc, 8 steps',B),('d=3 fcc, 12 steps',FC)):
    print(nme,len(O),['al=%.1f: %.1e'%(al,best(O,al)) for al in(1.,.8,0.)],flush=True)
