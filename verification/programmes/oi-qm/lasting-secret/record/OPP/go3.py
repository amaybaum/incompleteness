import numpy as np, itertools
w=np.exp(2j*np.pi/3); R=[np.eye(4)[i]+0j for i in range(4)]
for a in range(3):
    for b in range(3):
        A,B=w**a,w**b; s=3**.5
        R+= [np.array(v)/s for v in((0,1,-A,B),(1,0,-A,-B),(1,-A,0,B),(1,A,B,0))]
R=np.array(R); G=abs(R.conj() @ R.T)**2
print('rays',len(R),'overlaps',sorted(set(np.round(G.ravel(),6))))
ref=[np.eye(4)+(w-1)*np.outer(v,v.conj()) for v in R]
def perm(M):
    g=abs(R.conj() @ (M @ R.T))**2; p=g.argmax(0); return tuple(p) if np.allclose(g.max(0),1) else None
P=[perm(M) for M in ref]; print('every act permutes the 40 rays:',all(p and len(set(p))==40 for p in P))
# plane of two rays with overlap 1/3, and the rays inside it / in the plane opposite
i=0; j=next(k for k in range(40) if abs(G[0,k]-1/3)<1e-6)
Q=np.linalg.qr(np.array([R[i],R[j]]).T)[0]; pr=abs(R @ Q.conj())**2; pr=pr.sum(1)
in1=[k for k in range(40) if pr[k]>1-1e-9]; in0=[k for k in range(40) if pr[k]<1e-9]; print('rays in the two planes',in1,in0)
v=R[in1[0]]; vp=Q @ (np.array([[0,1],[-1,0]]) @ (Q.conj().T @ v).conj())
u=R[in0[0]]; up=np.linalg.svd(np.array([v,vp,u]).conj())[2][3].conj()
S=np.array([v,vp,u,up]); print('shown answers (c,a) form a basis:',np.allclose(S.conj() @ S.T,np.eye(4)))
dec=[k for k in in1]; oth=[k for k in range(40) if k not in in1 and k not in in0]
g0=S[2:]  # c=0 plane untouched by decision acts
print('decision acts leave the c=0 half alone:',all(np.allclose(ref[k] @ g0.T,g0.T) for k in dec),'| two decision acts do not commute:',not np.allclose(ref[in1[0]] @ ref[in1[1]],ref[in1[1]] @ ref[in1[0]]))
# whole group up to phase, chances of all shown answers
gens=[ref[k] for k in (in1[0],in1[1],in0[0],in0[1],oth[0],oth[1])]; pg=[np.array(perm(M)) for M in gens]
e=tuple(range(40)); seen={e:np.eye(4)+0j}; fr=[e]
while fr:
    nx=[]
    for p in fr:
        for M,q in zip(gens,pg):
            r=tuple(q[list(p)])
            if r not in seen: seen[r]=M @ seen[p]; nx.append(r)
    fr=nx
A=np.array(list(seen.values())); ch=abs(np.einsum('si,gij,tj->gst',S.conj(),A,S))**2
print('acts up to phase',len(seen),'chances',sorted(set(np.round(ch.ravel(),5))),'x12 whole:',np.allclose(ch*12,np.round(ch*12)))
cc=ch[:,:2,0].sum(1); print('chance of c=1 from a start with c=1 takes values',sorted(set(np.round(cc,5))),'(so c is really turned)')
# fixed yes/no answers? one yes in every full set of four orthogonal rays
O=G<1e-9; bases=[b for b in  ((a,b,c,d) for a in range(40) for b in range(a+1,40) if G[a,b]<1e-9 for c in range(b+1,40) if G[a,c]<1e-9 and G[b,c]<1e-9 for d in range(c+1,40)) if all(O[x,y] for x,y in itertools.combinations(b,2))]
print('full sets',len(bases))
def solve(yes,no):
    best=None
    for b in bases:
        y=[k for k in b if k in yes]
        if y: continue
        f=[k for k in b if k not in no]
        if not f: return False
        if best is None or len(f)<len(best): best=f
    if best is None: return True
    tried=set()
    for k in best:
        if solve(yes|{k},no|tried|{m for m in range(40) if O[k,m]}): return True
        tried=tried|{k}
    return False
print('fixed answers exist:',solve(set(),set()))
# control: drop full sets until fixed answers exist
B0=bases
for m in(4,8,12,16,20): bases=B0[:m]; print('CONTROL only',m,'full sets: fixed answers exist:',solve(set(),set()))
# layer world for a pair: both sides two cells (c,a); label = 4x4 table T, chance(s,t)=|T[s,t]|^2, 48 points per label
import random,collections
C4=[(1,0),(1,1),(0,0),(0,1)]; N=48; L={}; Mv={}
toS=lambda M:S.conj() @ M @ S.T
acts=[('A',k) for k in range(40)]+[('B',k) for k in range(40)]
def lab(T):
    i=np.argmax(abs(T.ravel())>1e-6); T=T*abs(T.ravel()[i])/T.ravel()[i]; k=(np.round(T*1000)+0).tobytes()
    if k not in L:
        c=abs(T)**2*N; r=np.round(c).astype(int); assert abs(c-r).max()<1e-6 and r.sum()==N
        L[k]=(T,[C4[s]+C4[t] for s in range(4) for t in range(4) for _ in range(r[s,t])])
    return k
RS=[toS(M) for M in ref]
def act(h,o):
    k,i=h
    if (k,o) not in Mv:
        T=L[k][0]; M=RS[o[1]]; q=lab(M @ T if o[0]=='A' else T @ M.T); a,b=L[k][1],L[q][1]; z=0 if o[0]=='A' else 2; f=2-z
        def key(x):
            far=x[f:f+2]
            if o[1] in in1: return far+(x[z],)+((x[z+1],) if x[z]==0 else ())
            if o[1] in in0: return far+(x[z],)+((x[z+1],) if x[z]==1 else ())
            return far
        pool=collections.defaultdict(list)
        for j,x in enumerate(b): pool[key(x)].append(j)
        m=[pool[key(x)].pop(0) for x in a]; assert sorted(m)==list(range(N)); Mv[k,o]=(q,m)
    q,m=Mv[k,o]; return q,m[i]
k0=lab(S.conj() @ np.eye(4) @ S.conj().T/2); rng=random.Random(4); wr=sg=0; T0=L[k0][0]; ent=0
def run(pl):
    C=collections.Counter()
    for i in range(N):
        h=(k0,i)
        for o in pl: h=act(h,o)
        C[L[h[0]][1][h[1]]]+=1
    return C
for _ in range(150):
    pl=[(rng.choice('AB'),rng.choice(in1+in0+list(range(40)))) for _ in range(rng.randint(1,40))]; r=run(pl); T=T0
    for o in pl: T=RS[o[1]] @ T if o[0]=='A' else T @ RS[o[1]].T
    wr+=any(abs(r[C4[s]+C4[t]]/N-abs(T[s,t])**2)>1e-7 for s in range(4) for t in range(4))
    for z in 'AB':
        q=run([o for o in pl if o[0]==z]); f=(lambda x:x[:2]) if z=='A' else (lambda x:x[2:])
        a,b=collections.Counter(),collections.Counter()
        for x,p in r.items(): a[f(x)]+=p
        for x,p in q.items(): b[f(x)]+=p
        sg+=a!=b
print('pair world with decisions that may be reused: 150 plans up to 40 acts, wrong',wr,'signals',sg,'labels met',len(L))
