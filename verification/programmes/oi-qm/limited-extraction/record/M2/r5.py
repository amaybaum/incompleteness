import r4,random,sys
from r4 import *
from collections import defaultdict
exec(open('r2.py').read().split("B0=W.B")[0].split("from r import *")[1].replace("for t in(0,1)","for t in range(len(A))"))
W.B=B
rng=random.Random(11);bad=defaultdict(int);st=0;lo=0
for run in range(150):
    c=rng.choice((2,3));w=crowd(rng,rng.randint(4,20),c,3,rng.choice((8,20)));assert w.legal()
    for i in range(w.n()):
        j=w.f[i];k=0
        while j>=0 and j!=i and k<30:j=w.f[j];k+=1
        lo+= j==i
    for q in range(12):
        k0,e,p=w.key(),w.E(),w.P();w.step();st+=1
        bad['E']+=w.E()!=e;bad['P']+=w.P()!=p;bad['legal']+=not w.legal();w.back();bad['inv']+=w.key()!=k0;w.back();w.step();bad['inv2']+=w.key()!=k0;w.step()
print("rule R with 4 rest vectors: steps",st,"particles in loops at start",lo,"faults",dict(bad))
def loop(m,c=5):
    w=W(c,3);path=[(i,0) for i in range(m)]+[(m,i) for i in range(m)]+[(m-i,m) for i in range(m)]+[(0,m-i) for i in range(m)]
    for x,y in path:w.add((5*x,5*y))
    n=len(path)
    for i in range(n):
        d=(path[(i+1)%n][0]-path[i][0],path[(i+1)%n][1]-path[i][1]);w.link(i,(i+1)%n,[(1,0),(0,1),(-1,0),(0,-1)].index(d))
    return w
for m in(1,2,3):
    for p in(1,2,3,4):
        tot=tk=br=mx=0
        for j in range(4*m):
            for v in((p,0),(0,p),(-p,0),(0,-p)):
                w=loop(m);z=w.z[j];n=4*m;a=w.add((z[0]-2*v[0],z[1]-2*v[1]),v,v);hit=False;tot+=1
                for q in range(60 if m<3 else 40):
                    w.step();hit|= w.r[a]==(0,0)==w.l[a];mx=max(mx,w.stretch())
                assert w.legal();tk+=hit;br+=sum(f>=0 for f in w.f[:n])<n
        print("closed square of",4*m,"p",p,"hits",tot,"taken up",tk,"bond opened",br,"max stretch",mx)
# ring picture of M1's chain
exec(open('m1x.py').read().split("rng=random")[0])
A=((5,0),(0,5));f=0
for t in range(200):
    N=rng.randint(1,9);w=M()
    for i in range(N):
        w.add((5*i+rng.randint(-3,3),0),(rng.randint(-4,4),0))
        if i:w.link(i-1,i,0)
    def ring(w):
        L=[w.z[i+1][0]-w.y[i][0]-5 for i in range(N-1)];Mi=[w.z[i][0]+5-w.y[i+1][0] for i in range(N-1)]
        return [w.w(N-1,0)]+L[::-1]+[w.w(0,0)]+Mi
    a=ring(w);e=w.E4();w.H();b=ring(w);f+= b!=[a[-1]]+a[:-1] or e!=sum(x*x for x in a)-9*(N-1) or sum(a)!=2*w.P()[0]
print("M1 chain is a rotating ring of 2N numbers: faults",f,"of 200")
