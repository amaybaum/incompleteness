"""U5 check: numpy only, raw rule from raw.py (integer rule), wrong-cell law from lev.py."""
import numpy as np, itertools, math, raw, lev, vault
rng=np.random.default_rng(0)
def ok(name,c): print(("ok   " if c else "FAIL ")+name); assert c,name
H=lambda p:-(p[p>0]*np.log(p[p>0])).sum()
# 1 stream model: random one-to-one ticks, O=3 states, arrivals of 2 values, T=5
O,I,T=3,2,5; worst=9; ties=[]
for trial in range(40):
    phi=[rng.permutation(O*I) for _ in range(T)]; f=rng.dirichlet(np.ones(O)*.5); u=rng.dirichlet(np.ones(I),T)
    if trial%2: u[:]=1/I
    joint={}; cnt={}; vis={}; p0=[]
    for o0 in range(O):
        for w in itertools.product(range(I),repeat=T):
            o=o0;v=[];path=[o0];p=f[o0]
            for t in range(T): a=phi[t][o*I+w[t]]; p*=u[t][w[t]]; o=a//I; v.append(a%I); path.append(o)
            v=tuple(v); cnt[v]=cnt.get(v,0)+1; joint[(o,v)]=joint.get((o,v),0)+p; vis.setdefault((tuple(path),v),0); vis[(tuple(path),v)]+=p; p0.append(p)
    hv={};hp={}
    for (o,v),p in joint.items(): hv[v]=hv.get(v,0)+p
    for (q,v),p in vis.items(): hp[q]=hp.get(q,0)+p
    h=lambda d:H(np.array(list(d.values())))
    assert set(cnt.values())=={O} and abs(h(joint)-H(np.array(p0)))<1e-9
    worst=min(worst,h(hp)+h(hv)-h(vis)-h(hp)+math.log(O))
    # one tick: order account; harmless iff no trace
    g=np.zeros((O,I)); 
    for o in range(O):
        for i in range(I): a=phi[0][o*I+i]; g[a//I,a%I]+=f[o]*u[0][i]
    J=lambda p:math.log(p.size)-H(p.ravel()); inf=J(g)-J(g.sum(1))-J(g.sum(0)); assert abs(J(f)+J(u[0])-J(g.sum(1))-J(g.sum(0))-inf)<1e-9 and inf>-1e-9
    if trial%2: assert J(g.sum(1))<=J(f)+1e-9
ok("each outgoing record leaves exactly |O| starts; I(own history; out) >= H(history)-ln|O| (smallest slack %.3f)"%worst, worst>-1e-9)
# 2 pass-through: no harm, no trace, although the signal is changed by the observer; with a kept copy of the signal the observer is read
g=np.zeros((2,2)); f=np.array([.9,.1])
for o in(0,1):
    for i in(0,1): g[o,i^o]+=f[o]/2
ok("fair signal, v = u xor o: observer unharmed, v independent of o", abs(g[0,0]-.45)<1e-12 and abs(g[1,0]-.05)<1e-12)
# 3 no vault
J=vault.exact(120); ok("2x2x2 region with fair neighbours: knowledge 16 bits -> %.1e, loss <= 24 bits per tick, monotone"%J[60], J[60]<1e-6 and all(a>=b-1e-9 for a,b in zip(J,J[1:])))
b=vault.block(6,9,1,4); ok("known block, half-size 6, random outside: centre exact for 5 ticks, spoiled after 7", b[1:6].max()==0 and b[8]>.2)
# 4 eternal return: formula of Waste.lean against the raw rule, and control
A=lambda t,z:(0<=z<=t-1 and (t-1-z)%6==0) or (z<=0 and -z<=t-5 and (t-5+z)%6==0) or (z==0 and t>=3 and t%6==3)
B=lambda t,z:(0<=z<=t-4 and (t-4-z)%6==0) or (z<=0 and -z<=t-2 and (t-2+z)%6==0) or (z==0 and t>=6 and t%6==0)
def rawrun(old,new,T,sh,t0):     # start slices t0,t0+1
    o=raw.bg(t0,sh);n=raw.bg(t0+1,sh)
    for p in old:o[p]^=1
    for p in new:n[p]^=1
    out=[o^raw.bg(t0,sh),n^raw.bg(t0+1,sh)]
    for t in range(t0+2,t0+T): o,n=n,raw.step(o,n); out.append(n^raw.bg(t,sh))
    return out
sh=(6,6,140);c=70; R=rawrun([(2,2,c)],[(2,2,c+1),(2,3,c)],60,sh,1); good=True
for k,D in enumerate(R):
    W=np.zeros(sh,int)
    for z in range(-65,66): W[2,2,c+z]=A(k+1,z); W[2,3,c+z]=B(k+1,z)
    good&=(W==D).all()
ok("one signal + one wrong cell beside it: closed formula = raw rule, 60 ticks",good)
R=rawrun([],[(2,3,c)],60,sh,1); ok("control, the wrong cell alone: two signals, slab clean",all(D.sum()==2 for D in R[2:]) and all(D[:,:,c-3:c+4].sum()==0 for D in R[6:]))
# 5 conveyor: spaced emissions prescribed at the plane z=0 leave unchanged; a control that breaks the spacing sends something back
def conveyor(S,T,X=6,Z=60):
    o=np.zeros((X,X,Z),int);n=o.copy();o[:,:,0]=S(0);n[:,:,0]=S(1); good=True
    for t in range(2,T):
        P=np.pad(n,((1,1),(1,1),(0,1))); p=P[1:-1,1:-1,1:].copy(); p[:,:,1:]+=n[:,:,:-1]; a=P[2:,1:-1,:-1]+P[:-2,1:-1,:-1]+P[1:-1,2:,:-1]+P[1:-1,:-2,:-1]
        m=o^((p>a)|(a>=p+3)); m[:,:,0]=S(t); o,n=n,m
        for z in range(0,min(t,Z-1)): good&=(n[:,:,z]==S(t-z)).all()
    return bool(good)
def free(E,T):
    for t in range(-3,T):
        s,m,l=E(t+2),E(t+1),E(t); P=np.pad(m,1); a=P[2:,1:-1]+P[:-2,1:-1]+P[1:-1,2:]+P[1:-1,:-2]; p=s+l
        if (s!=(l^((p>a)|(a>=p+3)))).any(): return False
    return True
agree=[]
for tr in range(60):
    q=[.002,.01,.05][tr%3]; em=(rng.random((40,6,6))<q).astype(int); em[:2]=0; S=lambda t:em[t] if 0<=t<40 else np.zeros((6,6),int)
    agree.append((free(S,40),conveyor(S,48)))
ok("outgoing train unchanged iff the record is free: %d free, %d not"%(sum(a for a,b in agree),sum(not a for a,b in agree)),all(a==b for a,b in agree) and 5<sum(a for a,b in agree)<55)
# 6 finite preparations: three marks around a column end as two packets of constant thickness; mover + three waiting cells: endless
N=[]; th=[]
for t,D in lev.sim([],[(0,1,0),(2,1,0),(1,0,0)],200,(3,3),204):
    z=np.where(D.any((0,1)))[0]-204; up=z[z>0]; N.append(D.sum()); th.append(up.max()-up.min() if len(up) else 0)
ok("three marks at one height: %s wrong cells, packet thickness %d, constant from tick 60"%(sorted(set(int(q) for q in N[60:])),th[-1]),set(N[60:])=={120,128} and set(th[60:])=={50})
M=[(0,5,3,7),(1,4,2,8),(1,3,4,7)]; Q=[0,0]; hit=[0,0]
for i in(0,1):
    old=[(x,y,z) for s,x,y,z in M if s==0]+[(3,3,-1)]*i; new=[(x,y,z) for s,x,y,z in M if s==1]+[(3,3,0)]*i
    L=[(t,int(D.sum()),D[:,:,302:309].any()) for t,D in lev.sim(old,new,300,(7,7),305)]; Q[i]=(L[150][1],L[300][1]); hit[i]=max([t for t,_,h in L if h],default=0)
    sh=(9,9,140); r=raw.run([(x+1,y+1,z+60) for x,y,z in old],[(x+1,y+1,z+60) for x,y,z in new],40,sh)
    for (t,D),(t2,E) in zip(lev.sim(old,new,40,(7,7),60),r): assert (D==E[1:8,1:8,:121]).all() and D.sum()==E.sum()
ok("three waiting cells: alone %s wrong cells at 150/300, last hit of |z|<=3 at %d; after one signal has passed %s, last hit %d"%(Q[0],hit[0],Q[1],hit[1]),max(Q[0])<10 and Q[1][1]>1.8*Q[1][0] and hit[0]<150 and hit[1]>290)
# 7 two groups of columns that do not touch evolve independently
good=True
for tr in range(30):
    a=[(s,0,y,int(z)) for s in(0,1) for y in(0,1) for z in rng.integers(-3,4,2)]; b=[(s,3,y,int(z)) for s in(0,1) for y in(0,1) for z in rng.integers(-3,4,2)]
    r=[list(lev.sim([m[1:] for m in q if m[0]==0],[m[1:] for m in q if m[0]==1],40,(4,2),45)) for q in(set(a),set(b),set(a)|set(b))]
    good&=all(((x[1]|y[1])==z[1]).all() for x,y,z in zip(*r))
ok("separate groups of columns do not influence each other",good)
print("all as expected")
