"""Own check of the eternal reader: raw rounded rule, q=2, 3-D; three wrong cells on stripes, random unknown lane; also rod with zeros outside."""
import numpy as np
rng=np.random.default_rng(3); K=12; o=3; T=300; H=T+20; Z=2*H
x,y,z=np.indices((K,K,Z)); X=x-o; Y=y-o; ZZ=z-H
def bg(t): return ((t//2+X+Y)%2).astype(np.int8)
def step(P,C):
    s=sum(np.roll(C,d,a) for a in range(3) for d in(1,-1)); return C,(((s+1)//3-P)%2).astype(np.int8)
def go(rod,seed,lane=True,miss=None):
    r=np.random.default_rng(seed); w=[np.zeros((K,K,Z),np.int8) for _ in range(2)]
    marks=[(0,0,0,0),(1,0,2,-1),(1,1,1,1)]
    for i,(s,a,b,c) in enumerate(marks):
        if i!=miss: w[s][a+o,b+o,c+H]=1
    if lane:
        for s in(0,1): w[s][2+o,2+o]=r.integers(0,2,Z)
    ins=(X>=-1)&(X<=3)&(Y>=-1)&(Y<=3) if rod else np.ones_like(X,bool)
    P=np.where(ins,bg(0)^w[0],0).astype(np.int8); C=np.where(ins,bg(1)^w[1],0).astype(np.int8)
    B=lambda t:np.where(ins,bg(t),0); hist=[]
    m=(P^B(0),C^B(1)); hist=[m[0][:,:,H-4:H+5].copy(),m[1][:,:,H-4:H+5].copy()]
    ok=True; read=0
    for t in range(2,T):
        P,C=step(P,C); e=(C^B(t))[:,:,H-4:H+5]; hist.append(e.copy())
        # contact cell (1,2,0): F(n+1)=F(n-1) xor L(n), n even >=2 ; unchanged for n odd
        n=t-1; exp=hist[n-1][1+o,2+o,4]^(hist[n][2+o,2+o,4] if n%2==0 and n>=2 else 0)
        ok&=bool(hist[t][1+o,2+o,4]==exp); read+=int(n%2==0 and hist[n][2+o,2+o,4])
    h=np.array(hist); h[:,1+o,2+o]=0; h[:,2+o,2+o]=0
    return ok,read,h
for rod in(False,True):
    a=[go(rod,s) for s in range(3)]; e=go(rod,0,lane=False)
    print('rod' if rod else 'stripes','reads right at every tick:',all(u[0] for u in a),'; ones read',[u[1] for u in a],'; everything near it independent of the lane:',all((u[2]==e[2]).all() for u in a),'; period 4 from tick 8:',bool((e[2][8:-4]==e[2][12:]).all()))
print('control, one of the three cells missing: still reads right?',[go(False,1,miss=i)[0] for i in range(3)])
