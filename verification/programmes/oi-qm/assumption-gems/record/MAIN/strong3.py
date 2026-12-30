# few shared causes, each also with all signs turned; note 1 true. Maximise S by an augmented Lagrangian (L-BFGS-B) with exact gradients.
# mode weak: E n2*a*b as with separate questions. mode strong: also E n2 (with turned signs the parts odd in a or b vanish).
import sys,time,numpy as np
from itertools import product
from scipy.optimize import minimize
mode,K,sec,seed=sys.argv[1],int(sys.argv[2]),float(sys.argv[3]),int(sys.argv[4]); rng=np.random.default_rng(seed)
U=np.array(list(product((1,-1),repeat=3)),float); a,x,p=U.T; dig=((x<0)*2+(p<0)).astype(int); H=np.eye(16)[4*dig[:,None]+dig[None,:]]
o=np.outer; f=(a*x+a*p,a*x-a*p); ST=[(0,0),(0,1),(1,0),(1,1)]
# constraint list: (list of (question pair, sign, matrix with change, matrix without))
Z=np.zeros((8,8)); C=[]
for k in range(4):
    C.append([(k,o(a*p,a*p),-o(a*p,a*p))])
    if mode=="strong": C.append([(k,o(p,p),-o(p,p))])
for k in (1,2,3):
    C.append([(k,Z,o(x,x)),(0,Z,-o(x,x))]); C.append([(k,o(x*p,x*p),Z),(0,-o(x*p,x*p),Z)]); C.append([(k,o(p,p),Z),(0,-o(p,p),Z)])
m=len(C); GA=np.zeros((m,4,8,8,16)); D=np.zeros((m,4,8,8))
for c,L in enumerate(C):
    for k,A,B in L: GA[c,k]+=A[:,:,None]*H; D[c,k]+=B
S0=np.array([k[0] for k in ST]);S1=np.array([k[1] for k in ST])
def un(v): v=v.reshape(K,33); return v[:,0],v[:,1:17].reshape(K,2,8),v[:,17:]
def con(v):
    w,Q,g=un(v); T=np.einsum('cktug,lg->clktu',GA,g,optimize=True)+D[:,None]
    return np.concatenate([np.einsum('l,lkt,lku,clktu->c',w,Q[:,S0],Q[:,S1],T,optimize=True),(Q.sum(2)-1).ravel(),[w.sum()-1]])
def jac(v):
    w,Q,g=un(v); T=np.einsum('cktug,lg->clktu',GA,g,optimize=True)+D[:,None]; A,B=Q[:,S0],Q[:,S1]; J=np.zeros((m+2*K+1,K,33))
    r=np.einsum('lku,clktu->clkt',B,T); l_=np.einsum('lkt,clktu->clku',A,T); J[:m,:,0]=np.einsum('clkt,lkt->cl',r,A)
    for k in range(4): J[:m,:,1+8*S0[k]:9+8*S0[k]]+=w[None,:,None]*r[:,:,k]; J[:m,:,1+8*S1[k]:9+8*S1[k]]+=w[None,:,None]*l_[:,:,k]
    J[:m,:,17:]=np.einsum('l,lkt,lku,cktug->clg',w,A,B,GA,optimize=True)
    for l in range(K):
        for s in (0,1): J[m+2*l+s,l,1+8*s:9+8*s]=1
    J[-1,:,0]=1; return J.reshape(m+2*K+1,-1)
def obj(v):
    w,Q,g=un(v); e=Q[:,0]@f[0]+Q[:,1]@f[1]; G=np.zeros((K,33)); G[:,0]=e; G[:,1:9]=w[:,None]*f[0]; G[:,9:17]=w[:,None]*f[1]; return -w@e,-G.ravel()
bd=([(0,1)]*17+[(-1,1)]*16)*K; best=0; t0=time.process_time(); n=0
def solve(v):
    y=np.zeros(m+2*K+1); r=4.
    for it in range(14):
        def F(v):
            e,g=obj(v); c=con(v); q=y+r*c; return e+y@c+r/2*c@c,g+q@jac(v)
        v=minimize(F,v,jac=True,bounds=bd,method='L-BFGS-B',options=dict(maxiter=250,maxfun=300)).x; c=con(v); y+=r*c; r=min(r*1.7,3e3)
        if it==5 and -obj(v)[0]<best-.05: return v
    return v
# start from the world of reach.py (answers fair, S = 2.70711), add empty or copied causes, disturb, climb
h2=2**-.5; r0=(1-h2)/2
def fair(d): return np.array([d.get((int(i*j<0),int(i*k<0)),0)/2 for i,j,k in U])
def chg(k): return np.array([k[(int(X*P<0),int(Y*R<0))] for X,P,Y,R in product((1,-1),repeat=4)],float)
B=[(.5,{(0,0):1-r0,(1,0):r0},{(0,1):1-r0,(1,1):r0},{(0,0):1,(0,1):1,(1,0):1,(1,1):1}),(.25,{(0,0):.5,(1,1):.5},{(0,1):1},{(0,0):-1,(0,1):-1,(1,0):-1,(1,1):1}),(.25,{(0,0):1},{(0,1):.5,(1,0):.5},{(0,0):1,(0,1):-1,(1,0):-1,(1,1):-1})]
V=[np.r_[w,fair(a_),fair(b_),chg(k)] for w,a_,b_,k in B]
def world():
    R=[z.copy() for z in V]
    while len(R)<K: j=rng.integers(3); R[j][0]/=2; R.append(R[j].copy())
    return np.concatenate(R)
v=world(); print("start world: S",-obj(v)[0],"error",abs(con(v)).max()); best=-obj(v)[0]; bx=v; lo=[b[0] for b in bd]; hi=[b[1] for b in bd]; near=[]
while time.process_time()-t0<sec:
    base=world() if n%2==0 else bx; v=solve(np.clip(base+rng.normal(size=base.size)*rng.choice([.03,.1,.3,.6]),lo,hi)); n+=1; e=abs(con(v)).max(); S=-obj(v)[0]; 
    if S>2.8 and e<2e-4 and mode=="strong":
        y=np.zeros(m+2*K+1); r=300.
        for it in range(25):
            def F(v):
                e_,g_=obj(v); c=con(v); q=y+r*c; return e_+y@c+r/2*c@c,g_+q@jac(v)
            v=minimize(F,v,jac=True,bounds=bd,method='L-BFGS-B',options=dict(maxiter=1500,maxfun=2000,ftol=1e-15,gtol=1e-9)).x; c=con(v); y+=r*c
            if abs(c).max()<1e-9: break
        e=abs(con(v)).max(); S=-obj(v)[0]; print("refined",S,e,f"{time.process_time()-t0:.0f}s",flush=True)
        np.save(f"MAIN/ref_{K}_{seed}_{n}.npy",v)
    near.append((round(S,4),float(f"{e:.0e}")))
    if e<3e-6 and S>best+2e-5: best=S; bx=v; np.save(f"MAIN/strong_{mode}_{K}_{seed}.npy",v); print(mode,K,"start",n,"S",round(best,6),"error",f"{e:.0e}",f"{time.process_time()-t0:.0f}s",flush=True)
print("END",mode,K,seed,"starts",n,"best",best,"| highest ends",sorted(near)[-6:])
