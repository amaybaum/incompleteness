# tube.py w Lz H k [z] : inside a w x w tube (endless in z) of the column crystal: medium A (T=4, period Lz in z) and content B = A + finite difference
# within height H, difference at tick 0 >=1 cell; everything outside the tube is and stays the column crystal
import sys,itertools,time;sys.path.insert(0,'py');sys.path.insert(0,'SEC')
from pysat.solvers import Cadical153
from leave import N6
w,Lz,H=map(int,sys.argv[1:4]); C4=[(p,q) for p in itertools.combinations(range(6),2) for q in itertools.combinations([i for i in range(6) if i not in p],2)]
n=1;cl=[[1]]
def nv():
    global n;n+=1;return n
h=(0,0,1,1)
def perf(c,t): # value held at tick t (now or before)
    u=t if (sum(c)+t)%2==0 else t-1
    return 1 if (c[0]+c[1]+h[u%4])%2 else -1
tube=lambda c:0<=c[0]<w and 0<=c[1]<w
def Fz(xs):
    f=nv()
    for i in range(6):
        o=[xs[j] for j in range(6) if j!=i];cl.append([-f]+o);cl.append([-f]+[-x for x in o])
    for a,b in C4: cl.append([f,-xs[a[0]],-xs[a[1]],xs[b[0]],xs[b[1]]])
    return f
def xor(a,b):
    z=nv();cl.extend([[-z,a,b],[-z,-a,-b],[z,-a,b],[z,a,-b]]);return z
def run(s0,val,zs,look):
    s=dict(s0)
    for t in range(4):
        new=dict(s)
        g=lambda c:look(s,c,t)
        for x in range(-1,w+1):
            for y in range(-1,w+1):
                if (x in(-1,w)) and (y in(-1,w)): continue
                for z in zs:
                    c=(x,y,z)
                    if (x+y+z+t)%2==0: continue
                    f=Fz([g(tuple(c[i]+e[i] for i in range(3))) for e in N6])
                    if tube(c): new[c]=xor(s[c],f)
                    else: cl.append([f])   # column crystal flips every time
        s=new;val.append(dict(s))
    for c in s0: cl.extend([[-s0[c],s[c]],[s0[c],-s[c]]])
A0={(x,y,z):nv() for x in range(w) for y in range(w) for z in range(Lz)};Av=[dict(A0)]
run(A0,Av,range(Lz),lambda s,c,t:s[c[0],c[1],c[2]%Lz] if tube(c) else perf(c,t))
B0={(x,y,z):nv() for x in range(w) for y in range(w) for z in range(H)};Bv=[dict(B0)]
run(B0,Bv,range(-1,H+1),lambda s,c,t:(s[c] if 0<=c[2]<H else Av[t][c[0],c[1],c[2]%Lz]) if tube(c) else perf(c,t)) if 0 else None
def runB():
    s=dict(B0)
    for t in range(4):
        new=dict(s)
        def g(c): return (s[c] if 0<=c[2]<H else Av[t][c[0],c[1],c[2]%Lz]) if tube(c) else perf(c,t)
        for x in range(-1,w+1):
            for y in range(-1,w+1):
                if (x in(-1,w)) and (y in(-1,w)): continue
                for z in range(-1,H+1):
                    c=(x,y,z)
                    if (x+y+z+t)%2==0: continue
                    f=Fz([g(tuple(c[i]+e[i] for i in range(3))) for e in N6])
                    if not tube(c): cl.append([f]);continue
                    if 0<=z<H: new[c]=xor(s[c],f)
                    else: r=xor(Av[t][x,y,z%Lz],f);q=Av[t+1][x,y,z%Lz];cl.extend([[-r,q],[r,-q]])
        s=new;Bv.append(s)
    for c in B0: cl.extend([[-B0[c],s[c]],[B0[c],-s[c]]])
runB()
D=[xor(B0[c],A0[c[0],c[1],c[2]%Lz]) for c in B0];cl.append(D)

K=int(sys.argv[4]);r0=int(sys.argv[5]);conts=sys.argv[6] if len(sys.argv)>6 else 'AB'
import json
def bg(k,c,t):
    t%=4
    if not tube(c): return perf(c,t)
    if k and 0<=c[2]<H: return Bv[t][c]
    return Av[t][c[0],c[1],c[2]%Lz]
def case(k,q,tf):
    now={q:1};old={}
    for u in range(K):
        t=tf+u;y={}
        for c,x in now.items():
            b=bg(k,c,t); y[c]=-b if x==1 else (b if x==-1 else xor(b,x))
        new=dict(old)
        for p in {tuple(c[i]+e[i] for i in range(3)) for c in now for e in N6}:
            nb=[tuple(p[i]+e[i] for i in range(3)) for e in N6]
            f1=Fz([y.get(b) or bg(k,b,t) for b in nb])
            f0=xor(bg(k,p,t+1),bg(k,p,t))   # undisturbed flip
            z=xor(f1,f0);new[p]=xor(z,old[p]) if p in old else z
        old,now=now,new
        if u>=K-2:
            for c,x in now.items():
                if -r0<=c[2]<H+r0: cl.append([-x])
def check(m,k,q,tf): # simulate, near damage at K-1,K ?
    bv=lambda c,t:(bg(k,c,t) in m) if bg(k,c,t)>0 else (-bg(k,c,t) not in m)
    now={q};old=set()
    for u in range(K):
        t=tf+u;cnt={}
        for c in now:
            for e in N6: cnt.setdefault(tuple(c[i]+e[i] for i in range(3)),0)
        new=set(old)
        for p in cnt:
            n0=n1=0
            for e in N6:
                b=tuple(p[i]+e[i] for i in range(3));v=bv(b,t);n0+=v;n1+=v^(b in now)
            if (2<=n0<=4)!=(2<=n1<=4): new^={p}
        old,now=now,new
        if u>=K-2 and any(-r0<=c[2]<H+r0 for c in now): return False
    return True
X0,Y0,Z0,sx,sy,sz=map(int,sys.argv[7].split(','))
SB=[(x,y,z) for x in range(X0,X0+sx) for y in range(Y0,Y0+sy) for z in range(Z0,Z0+sz)]
for c,x in zip(B0,D):
    if c not in SB: cl.append([-x])
P=[(k,c,t) for k in range(2) if 'AB'[k] in conts for c in SB for t in range(4) if (sum(c)+t)%2==0]
import random;random.seed(5);TL=time.time()+float(sys.argv[8])
done=0;use=[]
with Cadical153() as so:
    while 1:
        for c in cl[done:]: so.add_clause(c)
        done=len(cl)
        if time.time()>TL: print(sys.argv[1:],'no answer; flips used',len(use),'still bad',len(bad));break
        if not so.solve(): print(sys.argv[1:],'UNSAT with',len(use),'of',len(P),'flips',use);break
        m=set(x for x in so.get_model() if x>0);bad=[p for p in P if not check(m,*p)]
        if not bad:
            print(sys.argv[1:],'FOUND using',len(use));L=w+4+(w%2)
            one=[(x,y,z) for x in range(L) for y in range(L) for z in range(Lz) if ((A0[x,y,z] in m) if tube((x,y,z)) else perf((x,y,z),0)>0)]
            L2=Lz*(-(-H//Lz)); cell=[(x,y,z+j*Lz) for x,y,z in one for j in range(L2//Lz)]
            A=[c for c in B0 if (A0[c[0],c[1],c[2]%Lz] in m)];B=[c for c in B0 if B0[c] in m]
            json.dump(dict(a=[w,w,H],store=SB,T=4,o=0,CR=[L,L,L2],CELL=cell,A=A,B=B),open('SEC/tl_%s.json'%'_'.join(sys.argv[1:]),'w'));print(' A',A,'B',B);break
        b=random.choice(bad);use.append(b);case(*b);print(len(bad),end=' ',flush=True)
