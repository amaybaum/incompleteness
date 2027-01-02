import random,itertools,sys
from collections import defaultdict
A=((5,0),(0,5),(-5,0),(0,-5))
class W:
    def __init__(s,c=3,D=3): s.c=c;s.D=D;s.z=[];s.r=[];s.l=[];s.h=[];s.f=[];s.b=[];s.k=[];s.mut=0
    def add(s,z,r=(0,0),l=(0,0),h=0):
        s.z.append(tuple(z));s.r.append(tuple(r));s.l.append(tuple(l));s.h.append(h);s.f.append(-1);s.b.append(-1);s.k.append(-1);return len(s.z)-1
    def link(s,i,j,t): s.f[i]=j;s.b[j]=i;s.k[i]=t
    def key(s): return tuple(map(tuple,(s.z,s.r,s.l,s.h,s.f,s.b,s.k)))
    def n(s): return len(s.z)
    def E(s): return sum(x*x for v in s.r+s.l for x in v)+sum(s.h)-s.D*sum(f>=0 for f in s.f)
    def P(s): return tuple(sum(v[c] for v in s.r+s.l) for c in(0,1))
    def legal(s):
        return all(abs(x)<=s.c for v in s.r+s.l for x in v) and min(s.h)>=0 and all(s.f[i]<0 or all(s.z[s.f[i]][c]-s.z[i][c]==A[s.k[i]][c]+s.l[i][c]-s.r[s.f[i]][c] for c in(0,1)) for i in range(s.n()))
    def T(s):
        n=s.n();z=[tuple(s.z[i][c]+s.r[i][c]+s.l[i][c] for c in(0,1)) for i in range(n)]
        r=[s.r[s.b[i]] if s.b[i]>=0 else s.l[i] for i in range(n)]
        l=[s.l[s.f[i]] if s.f[i]>=0 else s.r[i] for i in range(n)]
        s.z,s.r,s.l=z,r,l
    def Ti(s):
        n=s.n()
        r=[s.r[s.f[i]] if s.f[i]>=0 else s.l[i] for i in range(n)]
        l=[s.l[s.b[i]] if s.b[i]>=0 else s.r[i] for i in range(n)]
        s.r,s.l=r,l; s.z=[tuple(s.z[i][c]-r[i][c]-l[i][c] for c in(0,1)) for i in range(n)]
    def occ(s):
        o=defaultdict(list)
        for i,z in enumerate(s.z): o[z].append(i)
        return o
    def slot(s,i,o):   # (owner of rho, owner of lam)
        if s.b[i]>=0: return i,s.b[i]
        if s.f[i]>=0: return (s.f[i],i) if len(o[s.z[s.f[i]]])==1 else None
        return i,i
    def C(s):
        o=s.occ();todo=[]
        for v in o.values():
            if len(v)==2 and s.f[v[0]]!=v[1] and s.b[v[0]]!=v[1]:
                a,b=s.slot(v[0],o),s.slot(v[1],o)
                if a and b and not({a[0]}&{b[0]}) and not({a[1]}&{b[1]}): todo.append((a,b))
        for a,b in todo:
            ra,la,rb,lb=list(s.r[a[0]]),list(s.l[a[1]]),list(s.r[b[0]]),list(s.l[b[1]])
            for c in(0,1):
                p,q=ra[c]+la[c],rb[c]+lb[c]
                if (p-q)%2: continue
                e=(q-p)//2; n=(ra[c]+e,la[c]+e,rb[c]-e,lb[c]-e)
                if s.mut==1: n=(ra[c]+2*e,la[c],rb[c]-2*e,lb[c])
                if max(map(abs,n))<=s.c: ra[c],la[c],rb[c],lb[c]=n
            s.r[a[0]],s.l[a[1]],s.r[b[0]],s.l[b[1]]=map(tuple,(ra,la,rb,lb))
    def B(s,rev=False):
        o=s.occ();one={z:v[0] for z,v in o.items() if len(v)==1};R=2*s.c;cl=[]
        for z,i in one.items():
            for t in range(len(A)):
                for x in range(-R,R+1):
                    for y in range(-R,R+1):
                        w=(x*x-x%2+y*y-y%2)//2-s.D
                        if w<0: continue
                        j=one.get((z[0]+A[t][0]+x,z[1]+A[t][1]+y))
                        if j is not None and j!=i: cl.append(((t,x,y),i,j,w))
        cl.sort(key=lambda q:q[0],reverse=rev)
        for (t,x,y),i,j,w in cl:
            on=s.f[i]==j and s.k[i]==t; S=(x,y)
            if not on and (s.f[i]>=0 or s.b[j]>=0): continue
            p=[s.l[i][c]+s.r[j][c] for c in(0,1)]
            g=[(S[c]>0)-(S[c]<0) if S[c]%2 else 0 for c in(0,1)]      # difference when open
            if any((p[c]-S[c])%2 for c in(0,1)): continue
            cL=[(p[c]+S[c])//2 for c in(0,1)];cR=[(p[c]-S[c])//2 for c in(0,1)]
            oL=[(p[c]+g[c])//2 for c in(0,1)];oR=[(p[c]-g[c])//2 for c in(0,1)]
            if max(map(abs,cL+cR))>s.c: continue
            if on: s.l[i]=tuple(oL);s.r[j]=tuple(oR);s.h[i]+=w if s.mut!=2 else 0;s.f[i]=s.b[j]=s.k[i]=-1;s.ev[0]+=1
            elif list(s.l[i])==oL and list(s.r[j])==oR and s.h[i]>=w:
                s.l[i]=tuple(cL);s.r[j]=tuple(cR);s.h[i]-=w;s.link(i,j,t);s.ev[1]+=1
    ev=[0,0]
    def step(s): s.C();s.B();s.T()
    def back(s): s.Ti();s.B(True);s.C()
    def stretch(s): return max([abs(s.z[s.f[i]][c]-s.z[i][c]-A[s.k[i]][c]) for i in range(s.n()) if s.f[i]>=0 for c in(0,1)]+[0])
def stair(N,bits,c=3,D=3):
    w=W(c,D);z=(0,0);w.add(z)
    for m in range(N-1):
        t=bits>>m&1;z=(z[0]+A[t][0],z[1]+A[t][1]);j=w.add(z);w.link(j-1,j,t)
    return w
def crowd(rng,n,c,D,L):
    w=W(c,D);v=lambda:tuple(rng.randint(-c,c) for _ in(0,1))
    while w.n()<n:
        k=rng.randint(1,6);prev=None
        for m in range(k):
            r,l=v(),v()
            if prev is None: z=(rng.randint(0,L),rng.randint(0,L));i=w.add(z,r,l,rng.randint(0,8))
            else:
                t=rng.randint(0,3);z=tuple(w.z[prev][q]+A[t][q]+w.l[prev][q]-r[q] for q in(0,1));i=w.add(z,r,l,rng.randint(0,8));w.link(prev,i,t)
            prev=i
        if k==4 and rng.random()<.5 : # close a loop if the condition can be met
            i=prev;j=i-3
            for t in range(len(A)):
                d=[w.z[j][q]-w.z[i][q]-A[t][q] for q in(0,1)]
                L_=[w.r[j][q]+d[q] for q in(0,1)]
                if max(map(abs,L_))<=c: w.l[i]=tuple(L_);w.link(i,j,t);break
    return w
if __name__=="__main__":
    rng=random.Random(5);bad=defaultdict(int);st=0;loops=0;ms=0;W.ev[:]=[0,0]
    for run in range(60):
        c=rng.choice((2,3));w=crowd(rng,rng.randint(4,24),c,3,rng.choice((8,20,40)));assert w.legal()
        for q in range(25):
            k0,e,p=w.key(),w.E(),w.P();w.step();st+=1
            bad['energy']+=w.E()!=e;bad['mom']+=w.P()!=p;bad['legal']+=not w.legal()
            ms=max(ms,w.stretch()-2*c)
            k1=w.key();w.back();bad['back(step)']+=w.key()!=k0;w.back();w.step();bad['step(back)']+=w.key()!=k0;w.step();bad['rep']+=w.key()!=k1
    print("crowds: steps",st,"faults",dict(bad),"opened/closed (incl. inverse runs)",W.ev,"max stretch-2c",ms)
    for mut in(1,2):
        n=m=0
        for run in range(12):
            w=crowd(rng,16,3,3,12);w.mut=mut
            for q in range(10):
                e=w.E();w.step();n+=not w.legal();m+=w.E()!=e
                if not w.legal(): break
        print("control",mut,"illegal",n,"energy wrong",m)
    # exhaustive one-to-one: line, 2 particles, c=2
    from itertools import product
    im=set();cnt=0;c=2;V=range(-c,c+1)
    for d in range(-9,10):
        for r1,l1,r2,l2 in product(V,repeat=4):
            for h1,h2 in product(range(3),range(2)):
                for bo in(0,1,2):
                    if bo==1 and d!=5+l1-r2: continue
                    if bo==2 and -d!=5+l2-r1: continue
                    w=W(c,3);w.add((0,0),(r1,0),(l1,0),h1);w.add((d,0),(r2,0),(l2,0),h2)
                    if bo==1:w.link(0,1,0)
                    if bo==2:w.link(1,0,0)
                    w.step();cnt+=1;im.add(w.key())
    print("ALL states of 2 on a line |d|<=9, c=2:",cnt,"images",len(im))
    # hits
    c=5;res=defaultdict(lambda:[0,0,0,0])
    for D in(3,0):
      for N in range(2,7):
        for bits in range(1<<(N-1)):
          for j in range(N):
            for dr in((1,0),(-1,0),(0,1),(0,-1)):
              for p in range(1,c+1):
                if D==0 and (p>2 or N>4): continue
                w=stair(N,bits,c,D);z=w.z[j];v=tuple(p*x for x in dr)
                a=w.add((z[0]-2*v[0],z[1]-2*v[1]),v,v)
                hit=None
                for q in range(4*N+6):
                    w.step()
                    if hit is None and w.P()==tuple(2*x for x in v) and w.r[a]==(0,0)==w.l[a]: hit=q
                nb=sum(f>=0 for f in w.f[:N]);R=res[D,N if N<3 else 3,p];R[0]+=1;R[1]+=hit is not None;R[2]+=nb<N-1
    for k in sorted(res): print("D,N(3=3..6),p",k,"hits, taken up, broken",res[k][:3])
    for N,p in((2,1),(5,2),(8,1),(30,2)):
        w=stair(N,0b1011001110101,5,3);z=w.z[N//2];a=w.add((z[0]-4*p,z[1]),(p,0),(p,0));c0=None;er=0;mx=0;nb=N-1
        for q in range(10000 if N<30 else 3000):
            w.step();mx=max(mx,w.stretch())
            if w.r[a]==(0,0): 
                X=sum(z[0] for z in w.z[:N])
                if c0 is None:c0=(q,X)
                er=max(er,abs(X-c0[1]-2*p*(q-c0[0])))
        print("N",N,"p",p,"error of centre*N",er,"max stretch",mx,"bonds",sum(f>=0 for f in w.f[:N]),"X moved",X/N)
