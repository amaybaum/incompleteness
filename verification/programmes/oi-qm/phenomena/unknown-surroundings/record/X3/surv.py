"""X3 on R8: wide box, long later word, tolerant reading, arrivals split from returns. raw rule.
usage: surv.py device(turn|endless) k sets margin seed zlo zhi lat"""
import sys, json
from eng import *
from r5 import P
dv=sys.argv[1]; k=int(sys.argv[2]); n=int(sys.argv[3]); M=int(sys.argv[4]); seed=int(sys.argv[5]); zlo,zhi=(int(v) for v in sys.argv[6:8]) if len(sys.argv)>7 else (3,20); lat=int(sys.argv[8]) if len(sys.argv)>8 else 1
rng=np.random.default_rng(seed); NF=24; fut=rng.integers(0,2,NF); words=[np.r_[p,fut] for p in ([0,1,1],[1,0,0])]; K=3+NF
if dv=="turn":
    per,first=12,4; T=per*K+first+30; L=T+12; X0,Y0=4,4
    d=json.load(open(os.path.join(here,'..','W3','turn.json'))) if os.path.exists(os.path.join(here,'..','W3','turn.json')) else json.load(open(os.path.join(here,'turn.json')))
    A=np.zeros((12,4,4,5),np.uint8)
    for t,x,y,z in d['w0']: A[t,x,y,z+2]=1
    con=(2,1); lane=(2,2); par=1       # (x+y+z+s)%2 in device coordinates of the signal's half-world: (2,2,-3) at s=0
else:
    per,first=18,3; T=per*K+first+30; L=T+12; X0,Y0=4,4; con=(1,2); lane=(2,2); par=0
o=M; w=World(2*n+2,X0+2*M,Y0+2*M,2*L+1)
for t in (0,1):
    if dv=="turn":
        for z in range(-L+1,L):
            f=A[(t-max(abs(z)-2,0))%12][:,:,min(max(z,-2),2)+2]
            for x,y in np.argwhere(f): w.flip(t,o+x,o+y,z+L)
        for j in range(K):
            z=t-3-12*j
            if z>-L:
                for i in (0,1):
                    if words[i][j]: r=np.zeros(2*n+2,np.uint8); r[i::2]=1; w.flip(t,o+2,o+2,z+L,r)
    else:
        if t==0: w.flip(0,o,o,L)
        for z in range(-3,4):
            if P(t,z): w.flip(t,o,o+2,L+z)
            if P(t,-z): w.flip(t,o+1,o+1,L+z)
        for j in range(K):
            for i in (0,1):
                z=t-2*(1+j*8+(0 if words[i][j] else 2)); r=np.zeros(2*n+2,np.uint8); r[i::2]=1
                if z>-L: w.flip(t,o+2,o+2,z+L,r)
sites=[(s,x,y,z) for s in (0,1) for x in range(-lat,4+lat) for y in range(-lat,4+lat) for z in range(zlo,zhi+1) if (x+y+z+s)%2==par]
P_=[(p,) for p in sites] if k==1 else [tuple(sites[i] for i in rng.choice(len(sites),k,replace=False)) for _ in range(n)]
P_=P_[:n]; m=len(P_)
for i,p in enumerate(P_):
    for (s,x,y,z) in p: w.one(s,o+x,o+y,z+L,2*i+2); w.one(s,o+x,o+y,z+L,2*i+3)
N=2*n+2; ev=np.uint64(0x5555555555555555); con_t=[]; rin=np.zeros(N//2,bool); rout=rin.copy(); arr=rin.copy(); side=np.zeros(N,bool); start=per*2+first+12
def see(t,W):
    b=W(slice(None),slice(None),slice(L-2,L+3)); con_t.append(bits(b[o+con[0],o+con[1],2],N).copy()); OR=lambda v:bits(np.bitwise_or.reduce(v.reshape(-1,w.W),0),N).astype(bool)
    for v in (b[1],b[-2],b[:,1],b[:,-2]): side[:]|=OR(v)
    if t>=start:
        r=(b^(b>>np.uint64(1)))&ev; box=np.zeros(b.shape[:3],bool); box[o:o+4,o:o+4]=True          # difference between the two pasts
        rin[:]|=OR(r[box])[0::2]; rout[:]|=OR(r[~box])[0::2]
        arr[:]|=OR(b^np.where((b[...,:1]&np.uint64(1))>0,FULL,np.uint64(0)))[0::2]                  # differs from the clean run
w.run(T,see,focus=(L-3,L+3)); C=np.array(con_t); ok=np.zeros(N,bool); tol=ok.copy(); sh=np.zeros(N,int)
bitsl=[np.array(words[i%2])[3:] for i in (0,1)]; tt=np.arange(3,K)*per+first; tgt=(1-fut) if dv=="turn" else fut
ok=(C[tt]==tgt[:,None]).all(0)
for q in range(-6,27):                      # constant shift
    tol|=(C[tt+q]==tgt[:,None]).all(0)
sw=np.zeros(N,bool)                          # reading good again from some bit on, last 14 bits at one constant shift
for q in range(-6,27): sw|=(C[tt[-14:]+q]==tgt[-14:,None]).all(0)
two=lambda v:v[0::2]&v[1::2]; rin,rout,arr=(v[1:m+1] for v in (rin,rout,arr)); O,Tn,S=(two(v)[1:m+1] for v in (ok,tol,sw))
print(f"{dv} k={k} sets={m} margin={M} heights {zlo}..{zhi}: clean reads {bool(two(ok)[0])}; side wall touched near the window in {side[2:2*m+2].mean():.3f}")
ret=rin|rout
for nm,v in (("strict",O),("constant shift allowed",Tn),("last 14 bits, constant shift",S)):
    print(f"  {nm:30s} reads: returns {int((v&ret).sum())} (beside only {int((v&rout&~rin).sum())}), nothing returns {int((v&~ret).sum())} | misreads: returns {int((~v&ret).sum())}, nothing returns {int((~v&~ret).sum())}")
print(f"  something arrives {int(arr.sum())}: of these with past in it {int((arr&ret).sum())}. P(reads strict | arrival with past)={O[arr&ret].mean() if (arr&ret).any() else -1:.3f}, P(reads | arrival without past)={O[arr&~ret].mean() if (arr&~ret).any() else -1:.3f}; tolerant {S[arr&ret].mean() if (arr&ret).any() else -1:.3f}, {S[arr&~ret].mean() if (arr&~ret).any() else -1:.3f}",flush=True)
if os.environ.get("SHOW"):
    for i in np.nonzero(Tn&ret)[0]:
        q=[[q for q in range(-6,27) if (C[tt+q,2*i+2+e]==tgt).all()] for e in (0,1)]; print("   ",P_[i],"shift for past 0, past 1:",q)
