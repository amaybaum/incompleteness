exec(open('my/k.py').read().split("go(Z,5")[0].replace("if bin(r).count('1')>n-1: continue","if bin(r).count('1')>2: continue").replace("def go(T,n,known,tm,name):","def go(T,n,known,tm,name,val=None):").replace("    p0,c0=P[:,0]","    if val is not None: (C if known=='c' else P)[:,1:]=val\n    p0,c0=P[:,0]"))
rng=np.random.default_rng(1)
for n,k in((6,4),(7,6)):
    for s in range(k): go(G,n,'cp'[s%2],6,'354 ring%d known values random'%n,rng.integers(0,4,n-1))
# T4 world: random state in the annihilator of K on an 8x8 torus
L=8;n=64
def step(p,c): return c,(sum(np.roll(c,s,a) for a in(0,1) for s in(1,-1))+p)%2
rows=[]
E=np.eye(128,dtype=np.uint8).reshape(128,2,L,L); P=E[:,0].astype(int);C=E[:,1].astype(int)
for t in range(24):
    for X in range(0,L,2):
        for Y in range(0,L,2): rows.append((P[:,X,(Y+1)%L]+P[:,(X+1)%L,Y])%2)
    S=sum(np.roll(C,s,a) for a in(1,2) for s in(1,-1)); P,C=C,(S+P)%2
M=np.array(rows)%2; r=0;piv=[]
for c in range(128):
    k=np.nonzero(M[r:,c])[0]
    if len(k)==0: continue
    k=k[0]+r; M[[r,k]]=M[[k,r]]; o=np.nonzero(M[:,c])[0]; o=o[o!=r]; M[o]^=M[r]; piv.append(c); r+=1
    if r==len(M): break
bad=dif=0;ones=0
for _ in range(20):
    x=rng.integers(0,2,128); x[piv]=0; x[piv]=(M[:r]@x)%2; p,c=x[:64].reshape(L,L),x[64:].reshape(L,L)
    for t in range(200):
        for X in range(0,L,2):
            for Y in range(0,L,2): bad+=c[X,(Y+1)%L]!=c[(X+1)%L,Y]; ones+=c[X,(Y+1)%L]
        p,c=step(p,c)
print('T4 world: rank',r,'partner cells unequal',bad,'of',20*200*16,'; ones among them',ones)
