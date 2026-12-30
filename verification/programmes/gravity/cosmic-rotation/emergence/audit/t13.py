from core import *
import itertools
# --- handedness: 832/820 and determinant sum; own code
Cc=np.array([1,0,-1,0]); g=np.arange(4); a_,b_,c_=np.meshgrid(g,g,g,indexing='ij')
F=(-1)**b_*((a_+b_)%2==1)*Cc[c_]+(-1)**c_*((b_+c_)%4==1)*Cc[a_]+(-1)**a_*((c_+a_)%4==3)*Cc[b_]
nb=lambda X:sum(np.roll(X,d,ax) for ax in range(3) for d in(1,-1))
assert (nb(F)==0).all()
def frames():
    for p in itertools.permutations(range(3)):
        for s in itertools.product((1,-1),repeat=3):
            M=np.zeros((3,3),int)
            for i in range(3): M[i,p[i]]=s[i]
            yield M,round(np.linalg.det(M))
def count(F,phase,add=(-1,-2,-4),q=8,rule=R,wrap=True):
    s=(1,1,-1,-1); X=2+s[phase]*F; Xp=2+s[phase-1]*F
    if q!=8: X=X+q//2-2;Xp=Xp+q//2-2
    from collections import Counter
    res={1:Counter(),-1:Counter()}
    for M,h in frames():
        S=nb(X).copy()
        for k in range(3):
            e=M[k]; v=np.roll(X,-e,axis=(0,1,2)); S+= (v+add[k])%q - v
        out=(rule(S)-Xp)%q
        for v in out.ravel(): res[h][int(v)]+=1
    return res
for nm,G in(('F',F),('mirror',F[:,(-g)%4,:])):
    r=[count(G,ph) for ph in range(4)]; print(nm,[(x[1][2],x[-1][2]) for x in r],'sum det analog; additive rule',[(lambda x:(x[1][2],x[-1][2]))(count(G,0,rule=lambda m:m))])
print('no wrap, adds +1,+2,+3:',(lambda x:x[1]==x[-1])(count(F,0,add=(1,2,3))),' q=64 same probe:',(lambda x:x[1]==x[-1])(count(F,0,q=64)))
# --- spatial analyser: own implementation
def analyser(D,q,b,p,r,mask,off,flip=None,Lz=64,Nt=8,p_rand=0,seed=0,pat=None,T=None):
    x=np.arange(Nt);C=lambda k:Cc[np.asarray(k)%4]
    U=C(x-1)[:,None]*C(x)[None,:];V=C(x)[:,None]*C(x-1)[None,:]; Pp=p*U+r*V
    M=np.zeros((Nt,Nt),int)
    if mask:
        A,B=mask
        for (i,j),v in ([((0,2) if A=='U' else (2,0),1)]+[(q_,-1) for q_ in (((1,1),(3,3)) if B>0 else ((1,3),(3,1)))]): M[i::4,j::4]=v
    s=np.array([1,1,-1,-1]); X=np.full((2,Nt,Nt,Lz),b)
    if pat is not None:
        for i,t in((0,-1),(1,0)): X[i]+=s[t%4]*np.tile(pat,(Nt//4,Nt//4,Lz//4))
    z0=16
    for i,t in((0,-1),(1,0)): X[i][:,:,z0+D]+=s[(t-off)%4]*M
    X[1][:,:,z0]+=-3*Pp; X[1][:,:,z0+2]+=2*Pp
    if flip: i,xx,yy,zz,dl=flip; X[i][xx%Nt,yy%Nt,z0+zz]=(X[i][xx%Nt,yy%Nt,z0+zz]+dl)%q
    if p_rand:
        g_=np.random.default_rng(seed); m=g_.random(X.shape)<p_rand; X[m]=(X[m]+g_.choice([-1,1],m.sum()))%q
    S=Sim(q,X[0],X[1],0); S.to(3*D-2); h=int(S.b[0,0,z0+D+1]); S.to(3*D-1); k=int(S.b[2,2,z0+D]); return h,k
want={('U',1):(1,0,1,0),('U',-1):(1,0,0,1),('V',1):(0,1,1,0),('V',-1):(0,1,0,1)}
for D_ in(12,13,15):
  for off in range(4):
    for m,(u,v,e,o) in want.items():
        for p,r in itertools.product((-1,0,1),repeat=2):
            h,k=analyser(D_,8,3,p,r,m,off)
            H=int(h%2==0);K=int(k%2==0); n=abs(p)+abs(r)
            t=0 if n==0 else (u if r==0 else v if p==0 else (e if p==r else o))
            assert (H,K)==(t,int(n>0)-t),(D_,off,m,p,r,H,K,t)
    assert all(analyser(D_,8,3,p,r,None,off)==(3,3) for p in(1,-1) for r in(1,-1))
print('analyser table ok')
rng=np.random.default_rng(4)
def score(**kw):
    return sum((analyser(12,8,3,p,r,('U',1),0,**kw)[0]%2==0)==(p==r) for p in(1,-1) for r in(1,-1))
ok=[]
for k in range(200):
    fl=(int(rng.integers(2)),int(rng.integers(-3,4)),int(rng.integers(-3,4)),int(rng.integers(-2,14)),int(rng.choice([-1,1])))
    ok.append(score(flip=fl,Nt=16)==4)
print('one-level single error in the 7x7x16 box around the path: all four corners right in',np.mean(ok))
for p in(1e-4,1e-3,1e-2): print('density',p,'corner answers right',np.mean([score(p_rand=p,seed=s,Nt=16)/4 for s in range(25)]))
