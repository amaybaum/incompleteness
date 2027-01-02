import sys;sys.argv=["x","none","LIN"]
exec(open("small3.py").read())
# P18
for k in ("LIN","NLF","TOF","CA2","RAND"):
    N=10;P=make(k,N);p=np.full(2**N,2.0**-N);H=[]
    for t in range(200):
        p=p.reshape(-1,2);p[:,0]+=p[:,1];p[:,1]=0;p=p.reshape(-1);q=np.zeros_like(p);q[P]=p;p=q
        if t in (0,1,4,19,199): H.append(round(float(ent(p)),2))
    print("always clean, N=10, digits left after 1,2,5,20,200 ticks",k,H)
# cycles, fixed points
for N in (6,8,10,12,14,16):
    P=make("CA2",N);seen=np.zeros(2**N,bool);L=[]
    PL=P.tolist();se=bytearray(2**N)
    for s in range(2**N):
        if not se[s]:
            n=0;x=s
            while not se[x]: se[x]=1;x=PL[x];n+=1
            L.append(n)
    L=np.array(L);print("CA2 N",N,"cycles",len(L),"longest",L.max(),"mean length seen from a random state %.0f"%((L.astype(float)**2).sum()/2**N),"share of states in cycles <= N:",round(L[L<=N].sum()/2**N,4))
# echo: flip the digit put in, chance that output t flips; correlation with output t; big sizes sampled
r=np.random.default_rng(3)
def sim(n,T,M=20000):
    a=r.integers(0,2,(M,n),dtype=np.int8);b=r.integers(0,2,(M,n),dtype=np.int8);a2=a.copy();b2=b.copy();a2[:,0]^=1
    f=lambda b:np.roll(b,1,1)^(b|np.roll(b,-1,1));w0=a[:,0].copy();fl=[];co=[]
    for t in range(T):
        a,b=b,a^f(b);a2,b2=b2,a2^f(b2);fl.append(round(float((a[:,0]!=a2[:,0]).mean()),2));co.append(round(abs(1-2*float((a[:,0]!=w0).mean())),2))
    return fl,co
for n in (4,8,32): 
    fl,co=sim(n,24);print("echo, row length",n,"flip chance of output 1..24",fl);print("   correlation of put-in digit with output",co)
