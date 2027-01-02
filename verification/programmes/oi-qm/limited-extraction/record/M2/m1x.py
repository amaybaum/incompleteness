# M1's rule written anew from its text (own code)
import random
from collections import defaultdict
A=((5,0),(0,5))
class M:
    def __init__(s,D4=9): s.y=[];s.z=[];s.h=[];s.f=[];s.b=[];s.k=[];s.D4=D4;s.op=s.cl=0
    def add(s,z,v=(0,0),h=0):
        s.z.append(tuple(z));s.y.append((z[0]-v[0],z[1]-v[1]));s.h.append(h);s.f.append(-1);s.b.append(-1);s.k.append(-1);return len(s.z)-1
    def link(s,i,j,t): s.f[i]=j;s.b[j]=i;s.k[i]=t
    def st(s,p,i,j,t,c): return p[j][c]-p[i][c]-A[t][c]
    def F(s,i,c):
        r=0
        if s.f[i]>=0:r+=s.st(s.z,i,s.f[i],s.k[i],c)
        if s.b[i]>=0:r-=s.st(s.z,s.b[i],i,s.k[s.b[i]],c)
        return r
    def w(s,i,c): return s.z[i][c]-s.y[i][c]
    def E4(s):
        e=sum(s.h)
        for i in range(len(s.z)):
            e+=2*sum(s.w(i,c)**2 for c in(0,1))
            if s.f[i]>=0:e+=2*sum(s.st(s.z,i,s.f[i],s.k[i],c)*s.st(s.y,i,s.f[i],s.k[i],c) for c in(0,1))-s.D4
        return e
    def P(s): return tuple(sum(s.w(i,c) for i in range(len(s.z))) for c in(0,1))
    def key(s): return tuple(map(tuple,(s.y,s.z,s.h,s.f,s.b,s.k)))
    def shift(s,i,c,e): v=list(s.y[i]);v[c]+=e;s.y[i]=tuple(v)
    def occ(s):
        o=defaultdict(list)
        for i,z in enumerate(s.z):o[z].append(i)
        return o
    def C(s):
        for v in s.occ().values():
            if len(v)!=2: continue
            i,j=v
            if s.f[i]==j or s.f[j]==i: continue
            for c in(0,1):
                q=2*(s.w(i,c)-s.w(j,c))+s.F(i,c)-s.F(j,c)
                if q%2==0: s.shift(i,c,q//2);s.shift(j,c,-q//2)
    def B(s,rev=False):
        o=s.occ();L=[]
        for a,v in o.items():
            if len(v)>1: continue
            for b,u in o.items():
                if a==b or len(u)>1: continue
                d=(b[0]-a[0],b[1]-a[1])
                if (a[0]-d[0],a[1]-d[1]) in o or (b[0]+d[0],b[1]+d[1]) in o: continue
                for t in(0,1):
                    S=(d[0]-A[t][0],d[1]-A[t][1])
                    if S==(0,0) or max(abs(S[0]),abs(S[1]))>12 or S[t]<0: continue
                    L.append(((t,)+S,v[0],u[0]))
        L.sort(key=lambda q:q[0],reverse=rev)
        for (t,*S),i,j in L:
            on=s.f[i]==j and s.k[i]==t
            if (s.f[i]>=0 and not on) or (s.b[j]>=0 and not on) or s.f[j]==i: continue
            c=t if S[t]>=abs(S[1-t]) else 1-t; sg=1 if S[c]>0 else -1
            sv=(s.f[i],s.b[j],s.k[i]); s.f[i]=s.b[j]=s.k[i]=-1
            q=2*(s.w(i,c)-s.w(j,c))+s.F(i,c)-s.F(j,c); s.f[i],s.b[j],s.k[i]=sv
            sy=[s.st(s.y,i,j,t,e) for e in(0,1)]
            U=lambda ds:2*sum((sy[e]+(ds if e==c else 0))*S[e] for e in(0,1))-s.D4   # closed value if y-stretch shifted by ds
            part=lambda x:sg*x<0
            plC=lambda x,u:part(x) and u>=0            # closed state has a plain partner
            plO=lambda x,u,h:part(x) and u>=0 and h>=u
            if on:
                u=U(0);h=s.h[i]
                if plC(q,u): s.h[i]=h+u;s.f[i]=s.b[j]=s.k[i]=-1;s.op+=1
                else:
                    W=u-2*sg*q-4;q2=q+4*sg
                    if part(q2) and W>=0 and not plO(q2,U(2*sg),h+W): 
                        s.h[i]=h+W;s.f[i]=s.b[j]=s.k[i]=-1;s.shift(i,c,-sg);s.shift(j,c,sg);s.op+=1
            else:
                u=U(0);h=s.h[i]
                if plO(q,u,h): s.h[i]=h-u;s.link(i,j,t);s.cl+=1
                else:
                    q1=q-4*sg;u1=U(-2*sg);W=u1-2*sg*q1-4
                    if part(q) and W>=0 and h>=W and not plC(q1,u1): s.h[i]=h-W;s.link(i,j,t);s.shift(i,c,sg);s.shift(j,c,-sg);s.cl+=1
    def H(s):
        g=[tuple(2*s.z[i][c]-s.y[i][c]+s.F(i,c) for c in(0,1)) for i in range(len(s.z))];s.y,s.z=s.z,g
    def Hi(s):
        z=s.z;s.z=s.y      # y is the frozen place of that step
        g=[tuple(2*s.z[i][c]-z[i][c]+s.F(i,c) for c in(0,1)) for i in range(len(z))];s.y=g
    def step(s): s.C();s.B();s.H()
    def back(s): s.Hi();s.B(True);s.C()
rng=random.Random(3);bad=defaultdict(int);n=op=cl=0
for run in range(150):
    w=M();k=0;r=lambda a:rng.randint(-a,a)
    while len(w.z)<rng.randint(6,18):
        m=rng.randint(1,5);p=None;ids=[]
        for q in range(m):
            if p is None: z=(r(10),r(10))
            else: t=rng.randint(0,1);z=(w.z[p][0]+A[t][0]+r(3),w.z[p][1]+A[t][1]+r(3))
            i=w.add(z,(r(3),r(3)),rng.randint(0,40))
            if p is not None:w.link(p,i,t)
            p=i;ids.append(i)
        if m>=3 and rng.random()<.5:w.link(ids[-1],ids[0],rng.randint(0,1))   # loop
    for q in range(8):
        k0,e,p=w.key(),w.E4(),w.P();w.step();n+=1;bad['E']+=w.E4()!=e;bad['P']+=w.P()!=p
        op,cl=op+w.op,cl+w.cl;w.op=w.cl=0
        k1=w.key();w.back();bad['back(step)']+=w.key()!=k0;w.back();w.step();bad['step(back)']+=w.key()!=k0;w.step();w.op=w.cl=0
print("M1 crowds, loops, double sites: steps",n,"faults",dict(bad),"opened",op,"closed",cl)
def chain(N): 
    w=M();[w.add((5*i,0)) for i in range(N)];[w.link(i,i+1,0) for i in range(N-1)];return w
for N in(1,2,3,4):
    o=[]
    for v in(1,2,3,4,6):
        t=0
        for ph in range(v):
            w=chain(N);a=w.add((-3*v-ph,0),(v,0))
            for q in range(5*N+12): w.step()
            t+= w.w(a,0)==0
        o.append((v,t,v))
    print("N",N,"speed, phases taken up, all phases",o)
for N in(4,8):
    w=chain(N);mx=0;first=None;K=60
    ids=[w.add((-7*(m+1)*3,0),(2,0)) for m in range(K)]
    for q in range(1500):
        w.step();b=sum(w.f[i]>=0 for i in range(N))
        for i in range(N):
            if w.f[i]>=0: mx=max(mx,abs(w.st(w.z,i,w.f[i],w.k[i],0)))
        if first is None and b<N-1:first=q
    print("N",N,"60 weak pushes of speed 2: max stretch",mx,"first bond opened at step",first,"stopped pushers",sum(w.w(a,0)==0 for a in ids))
