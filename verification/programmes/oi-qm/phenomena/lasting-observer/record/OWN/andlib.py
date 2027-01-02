"""Own check of the endless AND gate: six wrong cells on stripes (or on a rod with zeros outside), two unknown streams; raw rounded rule, q=2, 3-D."""
import numpy as np
K=12;ox,oy=5,4
def run(wa,wb,Q,rod=False,miss=None,six=((0,0,1,0),(0,1,1,-1),(0,1,1,1),(1,1,0,-1),(1,1,1,0),(1,2,1,1))):
    n=len(wa); m0=20; T=m0+Q*n+2*n+10; H=T+m0+Q*n+6; x,y,z=np.indices((K,K,2*H)); X,Y=x-ox,y-oy
    ins=(X>=-3)&(X<=3)&(Y>=-1)&(Y<=3) if rod else np.ones_like(X,bool); bg=lambda t:np.where(ins,(t//2+X+Y)%2,0).astype(np.int8)
    M=[np.zeros((K,K,2*H),np.int8) for _ in range(2)]
    for i,(s,a,b,c) in enumerate(six):
        if i!=miss: M[s][ox+a,oy+b,H+c]=1
    for j in range(n):
        m=m0+Q*j                                   # signal at height 0 on slice m
        for s in(0,1):
            M[s][ox-2,oy+1,H+s-m]=wa[j]; M[s][ox-1,oy+2,H+m-s]=wb[j]
    A,B=bg(0)^M[0],bg(1)^M[1]; f=[]
    for t in range(2,T+1):
        s=np.zeros_like(B)
        for a in range(3): s+=np.roll(B,1,a)+np.roll(B,-1,a)
        A,B=B,(((s+1)//3-A)%2).astype(np.int8)
        if B[ox-1,oy+1,H]^bg(t)[ox-1,oy+1,H]: f.append(t)
    want=[];N=0
    for j in range(n):
        if wa[j]&wb[j]: want.append(m0+Q*j+2*N+1); N+=1
    return f==want,f,want
