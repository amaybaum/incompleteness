import numpy as np, sys
from law import *
# (i) all cases of one run, any p of every cell taking part. g.x=R/E/Z.x as laid out; hold is identity on M (g*0=0).
i=np.arange(4**10,dtype=np.int64); d=[(i//4**j)%4 for j in range(10)]; o=0*i
def onerun(dec=True):
    g=[o+1,d[7]]; M=[o.copy(),d[0]]; idle=lambda:[o.copy(),o.copy()]
    c1=[d[1],d[2]]; c2=[d[3],d[4]]; F1=[o.copy(),d[5]]; F2=[o.copy(),d[6]]
    def ev(R,E,Z,C,F):
        S=dict(g=g,M=M,R=[o+R,d[8]],E=[o+E,d[9]],Z=[o+Z,o.copy()],C=C,F=F); site(S,dec); return S
    ev(1,0,0,c1,idle()); m=M[0].copy(); ev(0,0,0,idle(),[o.copy(),d[9]]); h=M[0].copy()   # record, one idle hold step
    ev(0,1,0,c2,F1); ev(0,0,1,idle(),F2)
    s=d[1]%2; ans=np.where(s==0,d[3],d[4]); one=F1[0]
    return dict(record=(m!=s).sum(),hold=(h!=s).sum(),answer=(one!=ans).sum(),renewedM=(M[0]!=0).sum(),program=(g[0]!=1).sum(),
       read_part_kept=(np.where(s==0,c2[0],c2[1])!=ans).sum(), kicked_other=np.bincount((np.where(s==0,c2[1]-d[4],c2[0]-d[3]))%4))
# (ii) the lattice: K runs in one go, varying hold; ring of L sites long enough that nothing comes back, or short ring
def lattice(L,K,seed,machine2=False):
    r=np.random.default_rng(seed); S={k:[np.zeros(L,int),r.integers(0,4,L)] for k in SL}; S['C'][0]=r.integers(0,4,L)
    S['g'][0][0]=1; t=0; ev=[]; sched=[]
    for k in range(K):
        h=int(r.integers(1,9)); a,b,z=t,t+h,t+h+1; sched.append((a,b,z)); t=z+1+int(r.integers(0,3))
    T=t
    tok={}
    for a,b,z in sched: tok[a]='R';tok[b]='E';tok[z]='Z'
    if T<=L:
        for u,k in tok.items(): S[k][0][-u%L]=1
    err=0; first=None; s=0;kick=0
    for u in range(T):
        if T>L:   # short ring: tokens are put on by hand (only this test); supplies and carriers DO come back
            for k in 'REZ': S[k][0][0]=0
            if u in tok: S[tok[u]][0][0]=1
        c=(int(S['C'][0][0]),int(S['C'][1][0])); k=tok.get(u); f=S['F']; site(S)
        if k=='R': s=c[0]%2
        if k=='E':
            bad= int(S['F'][0][0])!=c[s]; err+=bad; kick+=int(S['C'][1-s][0])!=c[1-s]
            if bad and first is None: first=ev.__len__()
            ev.append(1)
        shift(S)
    return f'L={L} runs={K} steps={T} wrong answers={err} first={first} carriers kicked={kick} used supply={2*K}'
print(lattice(2600,300,3))
for L in (40,200): print('ring with return:',lattice(L,150,4))
