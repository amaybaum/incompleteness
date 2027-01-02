import numpy as np, sys
var=int(sys.argv[1]); T=int(sys.argv[2]); start=sys.argv[3]; L=64
C=[(1,0,0),(-1,0,0),(0,1,0),(0,-1,0),(0,0,1),(0,0,-1),(0,0,0)]; vel=np.array(C+C)   # bits 0-6 kind A, 7-13 kind B
S=1<<14; bits=((np.arange(S)[:,None]>>np.arange(14))&1); N=bits.sum(1); P=bits@vel; NA=bits[:,:7].sum(1)
rng=np.random.default_rng(11); tab=np.arange(S)
if var:
    key={}
    for s in range(S): key.setdefault((N[s],*P[s])+((NA[s],) if var==2 else ()),[]).append(s)
    for v in key.values(): v=np.array(v); tab[v]=v[rng.permutation(len(v))]
assert len(set(tab))==S and (N[tab]==N).all() and (P[tab]==P).all()
inv=np.argsort(tab)
print("var",var,"one-to-one; additive on-site kept functions:",14-np.linalg.matrix_rank((bits[tab]-bits).astype(float)) if var else 14)
def stream(s,d=1):
    o=s&((1<<6)|(1<<13))
    for i in range(14):
        if i%7<6: a=(i%7)//2; o=o|np.roll(s&(1<<i),d*vel[i][a],axis=a)
    return o
rng=np.random.default_rng(int(sys.argv[4]) if len(sys.argv)>4 else 5)
ks=[(1,0,0),(0,2,0),(0,0,3),(0,0,4),(1,1,0),(0,2,2),(1,1,1),(2,2,2)]
g=np.arange(L); X=np.stack(np.meshgrid(g,g,g,indexing='ij'))
E=[np.exp(-2j*np.pi/L*np.tensordot(k,X,1)) for k in ks]
f0=0.3; w=sum(np.cos(-np.angle(e)) for e in E)*0.04
fa=np.full((L,)*3,f0); fb=fa.copy()
if start in("both",): fa=f0*(1+w); fb=fa
if start.startswith("one"): h=float(start[3:]); w=h*sum(np.cos(-np.angle(E[i])) for i in (1,6)); fa=f0*(1+w); fb=fa
if start=="A": fa=f0*(1+2*w)
if start=="B": fb=f0*(1+2*w)
if start=="uneq": fa=0.45*(1+w); fb=0.15*(1+w)
s=np.zeros((L,)*3,np.int64)
for i in range(14): s|=(rng.random((L,)*3)<(fa if i<7 else fb)).astype(np.int64)<<i
s0=s.copy(); N0=N[s].sum();P0=P[s].reshape(-1,3).sum(0)
F=f0*(1-f0); rec=[];na=[]
for t in range(T+1):
    n=N[s];p=P[s];na.append((NA[s].sum()/L**3,(n.sum()-NA[s].sum())/L**3))
    rec.append([[ (n*e).sum(), (p@(np.array(k)/np.linalg.norm(k))*e).sum(), ((2*NA[s]-n)*e).sum()] for k,e in zip(ks,E)])
    if t<T: s=stream(tab[s])
print("E kept",N[s].sum()==N0,"P kept",(P[s].reshape(-1,3).sum(0)==P0).all(),"N_A,N_B per cell start/end",np.round(na[0],3),np.round(na[-1],3))
if T<=100:
    q=s
    for t in range(T): q=inv[stream(q,-1)]
    print("run back exactly:",(q==s0).all())
rec=np.array(rec); np.save(f"g{var}{start}.npy",rec)
c=np.sqrt(2/7)
for j,k in enumerate(ks):
    a=rec[:,j,0]/np.sqrt(14)+rec[:,j,1]/np.sqrt(4)   # right-moving
    K=2*np.pi/L*np.linalg.norm(k); th=min(T,int(1.2/(0.25*K*K)) ) ; th=max(th,30)
    amp=abs(a[:th+1]);noise=np.sqrt(L**3*F*2); m=amp>5*noise; e=len(m) if m.all() else np.argmin(m); tt=np.arange(e)
    if e<8: print(k,"lost at once",e); continue
    ph=np.unwrap(np.angle(a[:e])); W=-np.polyfit(tt,ph,1)[0]; G=-np.polyfit(tt,np.log(amp[:e]),1)[0]
    print(k,"wavelength %.1f"%(2*np.pi/K),"ticks used",e,"speed %.4f"%(W/K),"ratio to sqrt(2/7) %.3f"%(W/K/c),"fading/tick %.5f"%G,"fading/k^2 %.3f"%(G/K/K),"periods to 1/e %.1f"%(W/G/2/np.pi))
