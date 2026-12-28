# shared-axis world: cell = (u; n1,n2), n complex, u^2+|n|^2<=1 with |n|^4=|n1|^4+|n2|^4 (m=5, not round)
import numpy as np
rng=np.random.default_rng(3); m=5; k=2
Jn=np.zeros((4,4)); 
for j in range(k): Jn[2*j+1,2*j]=1; Jn[2*j,2*j+1]=-1
def nrm(t): return (sum((t[2*j]**2+t[2*j+1]**2)**2 for j in range(k)))**.25
def gmap(th): # on V x V, V=(1,Z,t)
    c,s=np.cos(th),np.sin(th); d=2+2*k; P=[0,1]; T=range(2,d); G=np.zeros((d,d,d,d))
    J=np.zeros((d,d)); J[2:,2:]=Jn
    for a in P:
        for b in P: G[a,b,a,b]=1
        for t in T:
            G[a,t,a,t]+=c; G[t,a,t,a]+=c
            for q in T: G[1-a,q,a,t]+=s*J[q,t]; G[q,1-a,t,a]+=s*J[q,t]
    for t in T:
        for q in T: G[t,q,t,q]=1
    return G
def rand():
    v=rng.normal(size=2*k); v/=nrm(v); u=rng.uniform(-1,1); return np.r_[1,u,np.sqrt(1-u*u)*v]
def dualread(): # question certain at a random boundary state
    v=rng.normal(size=2*k); v/=nrm(v)
    g=np.array([ (v[2*(i//2)]**2+v[2*(i//2)+1]**2)*v[i] for i in range(2*k)])
    u=rng.uniform(-1,1); return np.r_[1,u,np.sqrt(1-u*u)*g]/2
worst=0;low=1;prod=0
for _ in range(20000):
    z=np.outer(rand(),rand())
    z=np.einsum('abcd,cd->ab',gmap(rng.uniform(0,2*np.pi)),z)
    e=dualread(); w=z @ e; low=min(low,w[0]); 
    if w[0]>1e-6: w=w/w[0]; worst=max(worst,w[1]**2+nrm(w[2:])**2)
print('contact on random products: least chance',round(low,6),' largest size of a conditional state',round(worst,9))
A=gmap(np.pi); r=np.r_[1,0,1,0,0,0]; a=np.r_[1,1,0,0,0,0]; ap=np.r_[1,-1,0,0,0,0]
f=lambda x,y:np.einsum('abcd,cd->ab',A,np.outer(x,y)); L=lambda z:np.round(z,9)
# undo the fixed local turn: at pi the common local factor is -1 on 1xt when Z=... ; check record
print('record: recorder after a, a\':',L(gm:=np.einsum('abcd,cd->ab',gmap(np.pi/2),np.outer(a,r)))[0],L(np.einsum('abcd,cd->ab',gmap(np.pi/2),np.outer(ap,r)))[0])
# control: turn a into r inside the 5-space, then contact: leaves the world
R=np.eye(6); R[1,1]=0;R[2,2]=0;R[1,2]=-1;R[2,1]=1
bad=0
for _ in range(20000):
    z=np.einsum('abcd,cd->ab',gmap(rng.uniform(0,2*np.pi)),np.outer(rand(),rand())); z=R @ z
    z=np.einsum('abcd,cd->ab',gmap(rng.uniform(0,2*np.pi)),z); w=z @ dualread(); 
    if w[0]>1e-6: w=w/w[0]; bad=max(bad,w[1]**2+nrm(w[2:])**2)
print('control, with a law turning the axis: size',round(bad,3))
