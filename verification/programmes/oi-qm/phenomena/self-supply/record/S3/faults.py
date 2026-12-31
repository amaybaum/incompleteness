"""Class (e): one unknown wrong slot anywhere (box of side 7 plus a margin of 2 quiet cells all round), or none. Random fixed contents of the 7^3 box, source in the centre.
Do the two outer parts (x<=2 and x>=4 of the box, margin included) still determine the complete source state? raw rule, dense."""
import numpy as np, sys
rng=np.random.default_rng(3); L=7;g=2;m=3;N=L+2*(g+m);o=N//2
lo=m;hi=N-m
base=[np.zeros((N,)*3,np.int8) for _ in(0,1)]
for b in base: b[m+g:m+g+L,m+g:m+g+L,m+g:m+g+L]=rng.integers(0,2,(L,)*3)
faults=[None]+[(s,x,y,z) for s in(0,1) for x in range(lo,hi) for y in range(lo,hi) for z in range(lo,hi) if (x,y,z)!=(o,o,o)]
n=len(faults)
def step(P,C):
    s=np.zeros_like(C)
    s[:,1:]+=C[:,:-1];s[:,:-1]+=C[:,1:];s[:,:,1:]+=C[:,:,:-1];s[:,:,:-1]+=C[:,:,1:];s[...,1:]+=C[...,:-1];s[...,:-1]+=C[...,1:]
    return C,((s>=2)&(s<=4)).astype(np.int8)^P
W={}
for w in range(4):
    P=np.repeat(base[0][None],n,0);C=np.repeat(base[1][None],n,0);P[:,o,o,o]=w>>1;C[:,o,o,o]=w&1
    for i,f in enumerate(faults):
        if f: (C if f[0] else P)[(i,)+f[1:]]^=1
    W[w]=(P,C)
print('faults',n)
for t in range(1,41):
    for w in W: W[w]=step(*W[w])
    if t in(1,2,4,8,12,16,20,24,28,32,40):
        res=[]
        for part in(slice(0,o),slice(o+1,N)):
            S=[]
            for w in range(4):
                B=np.packbits(np.concatenate([X[:,part].reshape(n,-1) for X in W[w]],1),axis=1);S.append(set(map(bytes,B)))
            res.append(sum(len(S[a]&S[b]) for a in range(4) for b in range(a)))
        rim=sum(int(X[:,[0,1,-1,-2]].sum()+X[:,:,[0,1,-1,-2]].sum()+X[...,[0,1,-1,-2]].sum()) for w in W for X in W[w])
        print(f'tick {t}: confused views left {res[0]} right {res[1]}; excitations near the border {rim}',flush=True)
