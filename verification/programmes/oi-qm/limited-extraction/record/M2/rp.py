import random,itertools,sys
from collections import defaultdict
A=((5,0),(0,5))
sg=lambda x:(x>0)-(x<0)
def half(q,D): return (q+D)//2,(q-D)//2
class W:
    def __init__(s,c=3,D=3): s.c=c;s.D=D;s.z=[];s.r=[];s.l=[];s.h=[];s.f=[];s.b=[];s.k=[];s.g=[];s.mut=0;s.ev=[0,0,0,0]
    def add(s,z,r=(0,0),l=(0,0),h=0):
        for a,v in((s.z,tuple(z)),(s.r,tuple(r)),(s.l,tuple(l)),(s.h,h),(s.f,-1),(s.b,-1),(s.k,-1),(s.g,(0,0))): a.append(v)
        return len(s.z)-1
    def link(s,i,j,t,g=(0,0)): s.f[i]=j;s.b[j]=i;s.k[i]=t;s.g[i]=tuple(g)
    def key(s): return tuple(map(tuple,(s.z,s.r,s.l,s.h,s.f,s.b,s.k,s.g)))
    def E(s): return sum(x*x for v in s.r+s.l for x in v)+sum(s.h)-s.D*sum(f>=0 for f in s.f)
    def P(s): return tuple(sum(v[c] for v in s.r+s.l) for c in(0,1))
    def S(s,i,j,t): return tuple(s.z[j][c]-s.z[i][c]-A[t][c] for c in(0,1))
    def legal(s):
        return all(abs(x)<=s.c for v in s.r+s.l for x in v) and min(s.h)>=0 and all(s.f[i]<0 or all(s.S(i,s.f[i],s.k[i])[c]==s.g[i][c]+s.l[i][c]-s.r[s.f[i]][c] for c in(0,1)) for i in range(len(s.z)))
    def T(s):
        R=range(len(s.z));f,b=s.f,s.b
        s.z=[tuple(s.z[i][c]+s.r[i][c]+s.l[i][c] for c in(0,1)) for i in R]
        s.r,s.l=[s.r[b[i]] if b[i]>=0 else (s.l[i] if f[i]>=0 else s.r[i]) for i in R],[s.l[f[i]] if f[i]>=0 else (s.r[i] if b[i]>=0 else s.l[i]) for i in R]
    def Ti(s):
        R=range(len(s.z));f,b=s.f,s.b
        s.r,s.l=[s.r[f[i]] if f[i]>=0 else (s.l[i] if b[i]>=0 else s.r[i]) for i in R],[s.l[b[i]] if b[i]>=0 else (s.r[i] if f[i]>=0 else s.l[i]) for i in R]
        s.z=[tuple(s.z[i][c]-s.r[i][c]-s.l[i][c] for c in(0,1)) for i in R]
    def occ(s):
        o={}
        for i,z in enumerate(s.z): o.setdefault(z,[]).append(i)
        return o
    def slot(s,i,o):  # (owner lam, owner rho, bonded)
        if s.b[i]>=0: return s.b[i],i,1
        if s.f[i]>=0: return (i,s.f[i],1) if len(o[s.z[s.f[i]]])==1 else None
        return i,i,0
    def C(s,o):
        for v in o.values():
            if len(v)!=2 or s.f[v[0]]==v[1] or s.b[v[0]]==v[1]: continue
            a,b=s.slot(v[0],o),s.slot(v[1],o)
            if not a or not b or (a[2] and b[2] and a[:2]==b[:2]): continue
            for c in(0,1):
                q=[];D=[];G=[];sp=[]
                for y in(a,b):
                    L,R=s.l[y[0]][c],s.r[y[1]][c];q.append(L+R);D.append(L-R)
                    G.append(s.g[y[0]][c] if y[2] else None);sp.append(L-R+G[-1] if y[2] else None)
                if (q[0]-q[1])%2==0: N=D[:];G2=G
                else:
                    if not all((x is None and d in(0,1)) or x in(0,1) for x,d in zip(sp,D)): continue
                    G2=[None if g is None else 1-g for g in G];N=[1-d if x is None else x-g for x,d,g in zip(sp,D,G2)]
                    if s.mut==1:G2=G
                n=[half(q[1],N[0]),half(q[0],N[1])]
                if max(abs(x) for y in n for x in y)>s.c: continue
                for y,m,g in zip((a,b),n,G2):
                    t=list(s.l[y[0]]);t[c]=m[0];s.l[y[0]]=tuple(t);t=list(s.r[y[1]]);t[c]=m[1];s.r[y[1]]=tuple(t)
                    if y[2]:t=list(s.g[y[0]]);t[c]=g;s.g[y[0]]=tuple(t)
    def pair(s,o,rev=False):     # isolated pairs; classes (t,S) one after the other
        if s.mut==3: return
        cls=[(t,x,y) for t in(0,1) for x in(0,1) for y in(0,1)]
        for t,x,y in (cls[::-1] if rev else cls):
            S=(x,y);d=(A[t][0]+x,A[t][1]+y)
            for i in range(len(s.z)):
                z=s.z[i];z2=(z[0]+d[0],z[1]+d[1])
                if len(o[z])!=1 or s.b[i]>=0 or z2 not in o or len(o[z2])!=1 or (z[0]-d[0],z[1]-d[1]) in o or (z2[0]+d[0],z2[1]+d[1]) in o: continue
                j=o[z2][0]
                if s.f[j]>=0: continue
                on=s.f[i]==j and s.k[i]==t
                if not on and (s.f[i]>=0 or s.b[j]>=0): continue
                P=[s.r[i][c]+s.l[i][c]+s.r[j][c]+s.l[j][c] for c in(0,1)]
                c=0 if P[0] else 1;u=P[c]
                if P[1-c] or abs(u)<5: continue
                w1=u//2-1 if u%2==0 else u//2;w2=u-w1
                g=[S[0],S[1]];g[c]=S[c] if u%2==0 else 1-S[c]
                e=lambda x:tuple(x if q==c else 0 for q in(0,1))
                iL,iR=half(u,S[c]-g[c]);cl=(e(0),e(iL),e(iR),e(0))
                (a1,b1),(a2,b2)=half(w1,w1%2),half(w2,w2%2);op=(e(b1),e(a1),e(b2),e(a2))
                Wd=sum(x*x for v in cl for x in v)-sum(x*x for v in op for x in v)-s.D
                if Wd<0 or max(abs(x) for v in cl+op for x in v)>s.c: continue
                now=(s.r[i],s.l[i],s.r[j],s.l[j])
                if on and now==cl and list(s.g[i])==g:
                    s.r[i],s.l[i],s.r[j],s.l[j]=op;s.h[i]+=Wd;s.f[i]=s.b[j]=s.k[i]=-1;s.g[i]=(0,0);s.ev[2]+=1
                elif not on and now==op and s.h[i]>=Wd:
                    s.r[i],s.l[i],s.r[j],s.l[j]=cl;s.h[i]-=Wd;s.link(i,j,t,g);s.ev[3]+=1
    def B(s,o,rev=False):
        n=len(s.z);M=2*s.c+1;cl=[]
        for i in range(n):
            for j in range(n):
                if i==j: continue
                dx=s.z[j][0]-s.z[i][0];dy=s.z[j][1]-s.z[i][1]
                if abs(dx)>M+5 or abs(dy)>M+5: continue
                for t in(0,1):
                    x=dx-A[t][0];y=dy-A[t][1]
                    if abs(x)<=M and abs(y)<=M and max(abs(x),abs(y))>1 and len(o[s.z[i]])==1==len(o[s.z[j]]): cl.append(((t,x,y),i,j))
        cl.sort(key=lambda q:q[0],reverse=rev)
        for (t,*S),i,j in cl:
            on=s.f[i]==j and s.k[i]==t
            if not on and (s.f[i]>=0 or s.b[j]>=0): continue
            q=[s.l[i][c]+s.r[j][c] for c in(0,1)]
            g=[(S[c]-q[c])%2 for c in(0,1)];D=[S[c]-g[c] for c in(0,1)];O=[(sg(S[c]) or 1)*(q[c]%2) for c in(0,1)]
            w=sum(D[c]**2-O[c]**2 for c in(0,1))//2-s.D
            if w<0: continue
            c0=[half(q[c],D[c]) for c in(0,1)];o0=[half(q[c],O[c]) for c in(0,1)]
            if max(abs(x) for y in c0+o0 for x in y)>s.c: continue
            cL,cR=zip(*c0);oL,oR=zip(*o0)
            if on: s.l[i]=oL;s.r[j]=oR;s.h[i]+=w;s.f[i]=s.b[j]=s.k[i]=-1;s.g[i]=(0,0);s.ev[0]+=1
            elif s.l[i]==oL and s.r[j]==oR and s.h[i]>=w: s.l[i]=cL;s.r[j]=cR;s.h[i]-=w;s.link(i,j,t,g);s.ev[1]+=1
    def step(s): o=s.occ();s.C(o);s.pair(o);s.B(o);s.T()
    def back(s): s.Ti();o=s.occ();s.B(o,True);s.pair(o,True);s.C(o)
    def stretch(s): return max([abs(x) for i in range(len(s.z)) if s.f[i]>=0 for x in s.S(i,s.f[i],s.k[i])]+[0])
def body(steps,gs,c,D=3):
    w=W(c,D);z=(0,0);w.add(z)
    for t,g in zip(steps,gs):
        z=(z[0]+A[t][0]+g[0],z[1]+A[t][1]+g[1]);j=w.add(z);w.link(j-1,j,t,g)
    return w
