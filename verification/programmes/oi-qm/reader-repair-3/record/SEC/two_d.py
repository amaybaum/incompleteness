# two neighbouring columns x=0,1 ; the other three side neighbours give a free count k in 0..3 (period 4), never changed (relaxation). Lazy flips.
# two_d.py h K r twist seconds ; twist: '' | Ct | P (x,z)->(1-x,h-1-z), h even | PC | Pt | PCt
import sys,time,random;sys.path.insert(0,'py')
from pysat.solvers import Cadical153
h,K,r=map(int,sys.argv[1:4]);tw=sys.argv[4].strip('-');TL=float(sys.argv[5]);random.seed(int(sys.argv[6]) if len(sys.argv)>6 else 1)
F=(0,0,1,1,1,0,0);n=0;cl=[]
def nv():
    global n;n+=1;return n
def xor(a,b):
    z=nv();cl.extend([[-z,a,b],[-z,-a,-b],[z,-a,b],[z,a,-b]]);return z
def eq(x,y): cl.extend([[-x,y],[x,-y]])
def Fz(k,a,b,c):
    f=nv()
    for i in range(4):
        for m in range(8):
            x=[m&1,m>>1&1,m>>2]; cl.append([-k[i]]+[-v if u else v for u,v in zip(x,(a,b,c))]+[f if F[i+sum(x)] else -f])
    return f
W=K+2;rng=range(-W,h+W+1)
A={(x,z,t):nv() for x in (0,1) for z in rng for t in range(4) if (x+z+t)%2==0}
kv={}
for x in (0,1):
    for z in rng[1:-1]:
        for t in range(4):
            if (x+z+t)%2:
                o=[nv() for _ in range(4)];kv[x,z,t]=o;cl.append(list(o));cl.extend([[-o[i],-o[j]] for i in range(4) for j in range(i)])
B=dict(A)
for (x,z,t) in A:
    if 0<=z<h: B[x,z,t]=nv()
def G(S,x,z,t): return S[x,z,t%4]
for (x,z,t),o in kv.items():
    for S in ((A,B) if -1<=z<=h else (A,)): eq(G(S,x,z,t+1),xor(G(S,x,z,t-1),Fz(o,G(S,x,z-1,t),G(S,x,z+1,t),G(S,1-x,z,t))))
if tw:
    sg=-1 if 'C' in tw else 1
    im=lambda x,z,t:((1-x,h-1-z) if 'P' in tw else (x,z))+((t+2)%4 if 't' in tw else t,)
    for p,x in B.items():
        if im(*p) in A: eq(x,sg*A[im(*p)])
    for p,o in list(kv.items()):
        if im(*p) in kv:
            for j in range(4): eq(o[j],kv[im(*p)][3-j if sg<0 else j])
D={p:xor(A[p],B[p]) for p in A if 0<=p[1]<h};cl.append(list(D.values()))
def case(S,x0,z0,tf):
    g=D[x0,z0,tf];T=nv();cl.append([T]);d={(x0,z0,tf):T}
    for u in range(K):
        t=tf+u
        for x in (0,1):
            for z in range(z0-u-1,z0+u+2):
                if (x+z+t)%2==0: continue
                nb=[(x,z-1),(x,z+1),(1-x,z)];hit=[p for p in nb if (*p,t) in d]
                if not hit: continue
                xs=[xor(G(S,*p,t),d[(*p,t)]) if (*p,t) in d else G(S,*p,t) for p in nb]
                c=xor(Fz(kv[x,z,t%4],*xs),xor(G(S,x,z,t+1),G(S,x,z,t-1)));o=d.get((x,z,t-1))
                d[x,z,t+1]=c if o is None else xor(c,o)
    for (x,z,t),v in d.items():
        if t>=tf+K-1 and -r<=z<h+r: cl.append([-g,-v])
def bad(m,S,x0,z0,tf):
    if D[x0,z0,tf] not in m: return False
    k={p:next(i for i in range(4) if o[i] in m) for p,o in kv.items() if 1}
    d={(x0,z0,tf)}
    for u in range(K):
        t=tf+u
        for x in (0,1):
            for z in range(z0-u-1,z0+u+2):
                if (x+z+t)%2==0: continue
                nb=[(x,z-1),(x,z+1),(1-x,z)];a=b=k[x,z,t%4]
                for p in nb: v=G(S,*p,t) in m;a+=v;b+=v^((*p,t) in d)
                if (F[a]^F[b])^((x,z,t-1) in d): d.add((x,z,t+1))
    return any(t>=tf+K-1 and -r<=z<h+r for x,z,t in d)
P=[(i,)+p for i in ((0,) if tw else (0,1)) for p in D];t0=time.process_time();used=[];done=0
with Cadical153() as so:
    while 1:
        for c in cl[done:]: so.add_clause(c)
        done=len(cl)
        if not so.solve(): print(sys.argv[1:],'UNSAT flips used',len(used),'of',len(P),round(time.process_time()-t0,1));break
        m=set(x for x in so.get_model() if x>0);bd=[p for p in P if p not in used and bad(m,(A,B)[p[0]],*p[1:])]
        if not bd:
            print(sys.argv[1:],'FOUND flips used',len(used),'of',len(P))
            for t in range(4):
                for x in (0,1): print(f' t{t} x{x} A',''.join('.' if (x+z+t)%2 else str(int(A[x,z,t] in m)) for z in range(-8,h+8)),'B',''.join('.' if (x+z+t)%2 else str(int(B[x,z,t] in m)) for z in range(-8,h+8)),'k',''.join('.' if (x+z+t)%2==0 else str(next(i for i in range(4) if kv[x,z,t][i] in m)) for z in range(-8,h+8)))
            break
        if time.process_time()-t0>TL: print(sys.argv[1:],'no answer, flips used',len(used),'bad left',len(bd));break
        q=random.choice(bd);used.append(q);case((A,B)[q[0]],*q[1:])
