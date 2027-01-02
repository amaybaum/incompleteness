# W1 rule Q from the text; one-to-one, energy, and: does M1's process (hit on a cold body) exist in Q?
import random
from collections import defaultdict
def T(x,p,H,B,a,w):
    n=len(x);c=[]
    for i in range(n):
        for j in range(n):
            if i==j: continue
            for t in range(len(a)):
                e=[x[j][d]-x[i][d]-a[t][d] for d in(0,1)];f=[e[d]+p[j][d]-p[i][d] for d in(0,1)]
                if (max(map(abs,e))<=w)!=(max(map(abs,f))<=w): c.append((i,j,t,e[0]*f[0]+e[1]*f[1]-w*w))
    cnt=[sum(i in q[:2] for q in c) for i in range(n)];deg=[sum(i in q[:2] for q in B) for i in range(n)]
    B=set(B);H=H[:];ch=0
    for i,j,t,V in c:
        if cnt[i]>1 or cnt[j]>1: continue
        if (i,j,t) in B:
            if H[i]+V>=0: B.remove((i,j,t));H[i]+=V;ch+=1
        elif deg[i]<2 and deg[j]<2 and H[i]-V>=0: B.add((i,j,t));H[i]-=V;ch+=1
    return x,p,H,frozenset(B),ch
def pull(x,B,a):
    F=[[0,0] for _ in x]
    for i,j,t in B:
        for d in(0,1): e=x[j][d]-x[i][d]-a[t][d];F[i][d]+=e;F[j][d]-=e
    return F
def M(x,p,B,a):
    x=[[u[d]+v[d] for d in(0,1)] for u,v in zip(x,p)];F=pull(x,B,a)
    return x,[[p[i][d]+F[i][d] for d in(0,1)] for i in range(len(p))]
def Mi(x,p,B,a):
    F=pull(x,B,a);p=[[p[i][d]-F[i][d] for d in(0,1)] for i in range(len(p))]
    return [[u[d]-v[d] for d in(0,1)] for u,v in zip(x,p)],p
def E(x,p,H,B,a,w):
    s=sum(q*q for u in p for q in u)+sum(H)
    for i,j,t in B: s+=sum((x[j][d]-x[i][d]-a[t][d])*(x[j][d]+p[j][d]-x[i][d]-p[i][d]-a[t][d]) for d in(0,1))-w*w
    return s
rng=random.Random(4);bad=ev=0;a=[(5,0),(0,5)];w=2
for _ in range(8000):
    n=rng.randint(2,5);x=[[rng.randint(-7,7),rng.randint(-7,7)] for _ in range(n)];p=[[rng.randint(-4,4),rng.randint(-4,4)] for _ in range(n)];H=[rng.choice([0,0,4,30]) for _ in range(n)];B=set()
    for _ in range(4):
        i,j=rng.sample(range(n),2);t=rng.randint(0,1)
        if sum(i in q[:2] for q in B)<2 and sum(j in q[:2] for q in B)<2: B.add((i,j,t))
    B=frozenset(B);e=E(x,p,H,B,a,w);x1,p1,H1,B1,c=T(x,p,H,B,a,w);ev+=c;y,q=M(x1,p1,B1,a);bad+=E(y,q,H1,B1,a,w)!=e or [sum(u[d] for u in p) for d in(0,1)]!=[sum(u[d] for u in q) for d in(0,1)] or min(H1)<0
    y,q=Mi(y,q,B1,a);y,q,H2,B2,_=T(y,q,H1,B1,a,w);bad+=(y,q,H2,B2)!=(x,p,H,B)
print("Q random states 8000, bond changes",ev,"faults",bad)
# rest reacts in Q? cold pair a=5 w=2, loose particle speed v, every phase and lane
t=m=0;bd=0
for v in range(1,13):
    for off in range(v):
        for row in range(-8,9):
            for k in(0,1):
                x=[[0,0],[5,0],[-4*v-off-10,row]];p=[[0,0],[0,0],[v,0]];H=[0]*3;B=frozenset([(0,1,0)])
                if k: x[2]=[row,-4*v-off-10];p[2]=[0,v]
                for _ in range(40):
                    x,p,H,B,c=T(x,p,H,B,a,w);x,p=M(x,p,B,a)
                t+=1;m+=x[0]!=[0,0] or x[1]!=[5,0];bd+=(0,1,0) not in B
print("Q: cold pair, loose hits",t,"body moved in",m,"pair bond gone",bd)
