import numpy as np
from collections import defaultdict
NB=[(1,0,0),(-1,0,0),(0,1,0),(0,-1,0),(0,0,1),(0,0,-1)]
def step(a,b):  # a now, b before -> next
    S=defaultdict(int)
    for (x,y,z),v in a.items():
        for d in NB: S[x+d[0],y+d[1],z+d[2]]+=v
    n={}
    for p in set(S)|set(b):
        v=(S.get(p,0)+1)//3-b.get(p,0)
        if v:n[p]=v
    return n,a
def load(f):
    L=open('../B2/pat/'+f+'.txt').read().split('\n'); h=list(map(int,L[0].split())); s=({},{})
    for l in L[1:]:
        r=l.split()
        if len(r)==5: s[int(r[0])][tuple(map(int,r[1:4]))]=int(r[4])
    return h,s[1],s[0]
def E(a,b):
    return sum(v*v for v in a.values())+sum(v*v for v in b.values())-sum(v*b.get((p[0]+d[0],p[1]+d[1],p[2]+d[2]),0) for p,v in a.items() for d in NB)/3
mv=lambda a,d,s=1:{(p[0]+d[0],p[1]+d[1],p[2]+d[2]):s*v for p,v in a.items()}
diag=({(0,0,0):-2},{(1,0,0):-1,(0,1,0):-1,(0,0,1):-1})
a,b=diag;m=0;Es=[]
for t in range(5): Es.append(round(E(a,b),2));print(" t",t+1,sorted(a.items()));a,b=step(a,b);m=max(m,*map(abs,a.values()))
print("diag after 5: shifted by -1,-1,-1 with other sign:",(a,b)==(mv(diag[0],(-1,-1,-1),-1),mv(diag[1],(-1,-1,-1),-1)),"energy",Es)
B={'diag':((10,-2,-2,-2,1),*diag)}
for f in('h0_1','h0_2','cube','ring' if False else 'bs3','bs8','w15','h0_3','h1_1','flip'):
    try:h,a,b=load(f)
    except Exception as e: print(f,e);continue
    B[f]=(h,a,b); T,dx,dy,dz,sg=h[:5]
    x,y=a,b;mx=0;act=0;ps=0
    for t in range(1,37):
        S=defaultdict(int)
        for p,v in x.items():
            for d in NB:S[p[0]+d[0],p[1]+d[1],p[2]+d[2]]+=v
        act+=sum(abs(v)>1 for v in S.values())
        x,y=step(x,y); mx=max([mx]+[abs(v) for v in x.values()])
        if t==T: rep=(x,y)==(mv(a,(dx,dy,dz),sg),mv(b,(dx,dy,dz),sg))
        if not ps and x and len(x)==len(a) and sorted(x.values()) in(sorted(a.values()),):
            o=[min(x)[i]-min(a)[i] for i in range(3)]
            if (x,y)==(mv(a,o),mv(b,o)): ps=(t,o)
    ci=[{(sum(p)+s)%2 for p in q} for s,q in((1,a),(0,b))]
    print(f,"header",h,"repeats as stated",rep,"true period/shift",ps,"max|u|",mx,"E %.1f"%E(a,b),"colours",ci[0]|ci[1],"forced cells per 36 ticks",act)
# real modular runs, whole box, wrap
def modrun(a,b,c,q,T,N=16):
    x=np.full((N,)*3,c);y=x.copy()
    for A,X in((a,x),(b,y)):
        for p,v in A.items(): X[tuple((np.array(p)+8)%N)]=(c+v)%q
    for _ in range(T):
        S=sum(np.roll(x,s,i) for i in range(3) for s in(1,-1)); x,y=((S+1)//3-y)%q,x
    return x,y
for f in('diag','h0_1','h0_2','w15'):
    h,a,b=B[f];T,d,sg=h[0],h[1:4],h[4]; ok={}
    for q in range(3,13):
        ok[q]=[]
        for c in range(q):
            x,y=modrun(a,b,c,q,4*T); X,Y=modrun(mv(a,[4*i for i in d]),mv(b,[4*i for i in d]),c,q,0)
            if (x==X).all() and (y==Y).all(): ok[q].append(c)
    print(f,"backgrounds c that work, by q:",ok)
# diagonal sheets through bodies, unbounded values
g=np.random.default_rng(3);N=24;I=np.indices((N,)*3)
def den(a): 
    x=np.zeros((N,)*3,int)
    for p,v in a.items(): x[tuple((np.array(p)+12)%N)]+=v
    return x
def rn(x,y,t):
    for _ in range(t): x,y=(sum(np.roll(x,s,i) for i in range(3) for s in(1,-1))+1)//3-y,x
    return x,y
for f in('diag','h0_1','cube','bs8'):
    h,a,b=B[f]; F=g.integers(-50,51,(8,N)); s=[(1,1,1),(1,1,-1),(1,-1,1),(-1,1,1)]
    W=lambda t:sum(F[2*i+j][(np.tensordot(s[i],I,1)+(2*j-1)*t)%N] for i in range(4) for j in(0,1))
    x,y=rn(den(a)+W(0),den(b)+W(-1),200);X,Y=rn(den(a),den(b),200)
    print(f,"200 ticks inside eight random sheets families of strength 50: body unharmed",(x-W(200)==X).all() and (y-W(199)==Y).all())
