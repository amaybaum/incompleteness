"""Own checks for the review of four Codex programs.  Written from the rule only: X(t+1,v) = X(t-1,v) xor f(six neighbours), f(k) = floor((k+1)/3) mod 2.
Needs Python 3 and numpy.  About 40 s.  Nothing is imported from the reviewed files."""
import random
from collections import Counter
from itertools import product
import numpy as np
bad=[]
def say(name,ok,info=''):
    print(('ok   ' if ok else 'FAIL ')+name,info)
    if not ok: bad.append(name)
f=lambda s:((s+1)//3)&1
# ---------- raw rule on a box, stripes in a rod, zeros outside
class Rod:
    def __init__(s,lo,hi,W,marks):
        x,y=np.ogrid[lo-1:hi+2,lo-1:hi+2];ins=(x>=lo)&(x<=hi)&(y>=lo)&(y<=hi)
        s.o=1-lo;s.W=W;s.t=1
        a=[np.repeat((((t//2+x+y)%2)*ins)[:,:,None],2*W+1,2).astype(np.int8) for t in(0,1)]
        for t,X,Y,Z in marks:
            if abs(Z)<=W:a[t][X+s.o,Y+s.o,Z+W]^=1
        s.p,s.c=a
    def step(s):
        c=s.c;q=np.zeros_like(c)
        q[1:]+=c[:-1];q[:-1]+=c[1:];q[:,1:]+=c[:,:-1];q[:,:-1]+=c[:,1:];q[:,:,1:]+=c[:,:,:-1];q[:,:,:-1]+=c[:,:,1:]
        s.p,s.c=c,s.p^f(q);s.t+=1
    def raw(s,x,y,z):return int(s.c[x+s.o,y+s.o,z+s.W])
    def mark(s,x,y,z):return s.raw(x,y,z)^((s.t//2+x+y)%2)
READER=[(0,0,0,0),(1,0,2,-1),(1,1,1,1)]
# ---------- reduced law: lane A with contact 1 at 0; contact 2 at -H joins lanes A and B.  One integer bit = one experiment
def reduced(A0,A1,B0,B1,T,H=None,first=True):
    P=[A0,B0];C=[A1,B1];f1=g1=f2=g2=0;t1={1:0};t2={1:0}
    for t in range(1,T):
        N=[{},{}]
        for i in(0,1):
            c,p=C[i],P[i]
            for z in set(p)|{w+d for w in c for d in(-1,1)}:
                a,b=c.get(z-1,0),c.get(z+1,0);G=(g1 if z==0 and i==0 else 0)|(g2 if H is not None and z==-H else 0)
                v=p.get(z,0)^((a|b)&~G|(a&b))
                if v:N[i][z]=v
        e=t%2==0
        f1,g1=g1,f1^(C[0].get(0,0) if e and first else 0)
        if H is not None:f2,g2=g2,f2^(C[0].get(-H,0)&C[1].get(-H,0) if e else 0)
        t1[t+1]=g1;t2[t+1]=g2;P,C=C,N
    return t1,t2
def lay(I,t):
    r={}
    for z,s,v in I:
        if v:r[z+s*t]=r.get(z+s*t,0)|v
    return r
def every(n,k):
    N=1<<(k*n);one=(1<<N)-1
    return [[(one//((1<<(1<<(k*j+i)))+1))<<(1<<(k*j+i)) for j in range(n)] for i in range(k)],one
# ---------- 1. Codex's repeated AND / OR: code x at 0 or 8, y at 4 or 16
def works(Q,n,st=22):
    (X,Y),one=every(n,2);I=[]
    for j in range(n):I+=[(-st-Q*j,1,one^X[j]),(-st-Q*j-8,1,X[j]),(st+Q*j+4,-1,one^Y[j]),(st+Q*j+16,-1,Y[j])]
    for t,v in reduced(lay(I,0),lay(I,1),{},{},st+n*(Q+4)+4)[0].items():
        j,k=divmod(t-st,Q+4);e=0
        if 0<=j<n:x,y=X[j],Y[j];e={1:one^x,5:x&~y,7:one&~(x|y),9:x&y,11:x&~y,19:y}.get(k,0)
        if v!=e:return False
    return True
say('1a contact trace of the timed AND/OR, all words: Q=96 n=6, Q=24 n=7',works(96,6) and works(24,7))
r={Q:works(Q,6) for Q in(16,18,20,22,28)};say('1b smallest even spacing in this code is 20 (words of 6 pairs)',r=={16:False,18:False,20:True,22:True,28:True},r)
g=random.Random(11)
def rawand(Q,n):
    X=[g.randint(0,1) for _ in range(n)];Y=[g.randint(0,1) for _ in range(n)];T=22+n*(Q+4)+2
    w=Rod(-1,3,T+3,READER+[(t,2,2,s*(22+Q*j+o)+(t if s<0 else -t)) for j in range(n) for t in(0,1) for s,o in((-1,8*X[j]),(1,4+12*Y[j]))]);ok=True
    while w.t<T:
        w.step();j,k=divmod(w.t-22,Q+4)
        if 0<=j<n and k in(7,9):ok&=w.raw(1,2,0)==(X[j]|Y[j] if k==7 else X[j]&Y[j])
    return ok
say('1c raw rule, own random words, spacings 20, 24, 96 (20, 20, 10 rounds)',rawand(20,20) and rawand(24,20) and rawand(96,10))
# ---------- 1d-f. the timed output of the reader's contact feeds a second gate in the same rod
XX=((0,),(12,));YY=((4,8),(20,24));ZZ=((6,22),(2,14,18))
def chain(n,Q,H,V,one,first=True,st=22):
    X,Y,Z=V;A=[];B=[];P=Q+8
    for j in range(n):
        for b in(0,1):
            s=lambda v:v if b else one^v
            A+=[(-st-Q*j-a,1,s(X[j])) for a in XX[b]]+[(st+Q*j+a,-1,s(Y[j])) for a in YY[b]];B+=[(-2*H-st-(Q+6)*j-a,1,s(Z[j])) for a in ZZ[b]]
    t2=reduced(lay(A,0),lay(A,1),lay(B,0),lay(B,1),st+n*P+H+30,H,first)[1]
    return all(t2[st+P*j+H+15]==X[j]&Y[j]&Z[j] for j in range(n))
V,one=every(4,3)
say('1d chain of two gates: x AND y AND c at the second contact, all 4096 words of 4 rounds, (Q,H)=(56,16),(100,24)',chain(4,56,16,V,one) and chain(4,100,24,V,one))
R=[[g.getrandbits(64) for _ in range(40)] for _ in range(3)]
say('1e the same, 64 random words of 40 rounds; fails without the first contact',chain(40,56,16,R,2**64-1) and not chain(4,56,16,V,one,False))
def rawchain(X,Y,Z,Q=56,H=16,drop=None):
    n=len(X);P=Q+8;T=22+n*P+H+10;m=READER+[(0,4,2,-H),(0,5,2,1-H),(0,5,2,-1-H),(1,5,2,-H),(1,5,1,-1-H),(1,6,2,1-H)]
    if drop is not None:m.pop(drop)
    for j in range(n):
        for t in(0,1):m+=[(t,2,2,-22-Q*j-a+t) for a in XX[X[j]]]+[(t,2,2,22+Q*j+a-t) for a in YY[Y[j]]]+[(t,3,3,-2*H-22-(Q+6)*j-a+t) for a in ZZ[Z[j]]]
    w=Rod(-1,8,T+H+5,m);o=[]
    while w.t<T:
        w.step()
        if w.mark(3,2,-H):o.append(divmod(w.t-22-H,P))
    return len(o)==n and [int((j,15) in o) for j in range(n)]==[a&b&c for a,b,c in zip(X,Y,Z)]
ok=all(rawchain(*[[a]+[g.randint(0,1) for _ in range(7)] for a in w]) for w in product((0,1),repeat=3))
say('1f raw rule: 8 worlds of 8 rounds, one firing per round, right slot; controls with one missing source mark fail',ok and not any(rawchain([1,1,0],[1,1,1],[1,1,1],drop=d) for d in range(9)))
# ---------- 2. forgetting
def runl(word,p,q,T,R):
    pr={-2*(p+q*j) for j,b in enumerate(word) if b};c={z+1 for z in pr};a=b_=0;out={}
    for t in range(1,T+1):
        out[t]=(b_,frozenset(z for z in c if -R<=z<=R));n=set(pr)
        for z in {w+d for w in c for d in(-1,1)}:
            if (z-1 in c)+(z+1 in c)>(b_ if z==0 else 0):n^={z}
        a,b_=b_,a^(t%2==0 and 0 in c);pr,c=c,n
    return out
def last(p,q,N,R):
    best=-99
    for suf in([1]*30,[1,0]*15,[0,0]+[1]*28):
        for w in range(1,N):
            pre=[x for x in product((0,1),repeat=N) if sum(x)==w];E=2*(p+q*N+w);T=E+3*R+2*q+8
            o=[runl(x+tuple(suf),p,q,T,R) for x in pre];best=max(best,max(t for t in range(1,T+1) if any(a[t]!=o[0][t] for a in o))-E)
    return best
ok=True;tab={}
for p,q,N in((1,2,3),(1,3,3),(2,4,3),(3,6,3),(1,2,4)):
    for R_ in range(1,9):
        l=last(p,q,N,R_);ok&=l==R_+2*((R_-1)//(q-1))-2*q and l<=R_+2*(R_//(q-1))-2*q
say('2a last slice with a difference = 2E + R + 2*floor((R-1)/(q-1)) - 2q in every case; the Lean bound holds and is at most 2 larger',ok)
ok=True
for p,q in product((1,2,5),(2,3,5,8)):
    J=14;a=runl((1,0)+(1,)*J,p,q,2*p+(q+1)*J,q*J);b=runl((0,1)+(1,)*J,p,q,2*p+(q+1)*J,q*J)
    ok&=all((-(q-1)*j in a[2*p+(q+1)*j-2][1]) and not(-(q-1)*j in b[2*p+(q+1)*j-2][1]) for j in range(2,J))
say('2b the receding difference on the ray of speed (q-1)/(q+1)',ok)
# ---------- 3. certified return, raw rule on a box of outside cells, vectorised
rng=np.random.default_rng(77);h=8;x,y,z=np.ogrid[-h:h+1,-h:h+1,-h:h+1];O=(x>=-5)&(x<=0)&(abs(y)<=5)&(abs(z)<=5);B3=O&(abs(x)+abs(y)+abs(z)<=3)
c=lambda i,j,k=0:(slice(None),h+i,h+j,h+k)
def nx(p,q):
    s=np.zeros_like(q)
    for ax in(1,2,3):s+=np.roll(q,1,ax)+np.roll(q,-1,ax)
    return p^f(s).astype(np.uint8)
A,Pp,M,L,Rr=c(0,0),c(0,1),c(0,-1),c(0,0,1),c(0,0,-1);n=[0,0];hit=[0,0];hit3=[0,0];ok=pair=True
for _ in range(110):
    s0,s1=rng.integers(0,2,(2,400,17,17,17),dtype=np.uint8);b=rng.integers(0,2,400,dtype=np.uint8);s0[:,O]=0;s1[:,O]=0;s0[A]=b;s1[Pp]=1
    s2=nx(s0,s1);s3=nx(s1,s2);s4=nx(s2,s3)
    G=(s3[M]==1)&(s3[:,B3].sum(1)==1)&(s4[c(0,2)]+s4[c(0,1,1)]+s4[c(0,1,-1)]==0)
    G3=(s3[M]==1)&(s3[Pp]+s3[L]+s3[Rr]+s3[A]==0)
    ok&=bool((s4[A][G]==1-b[G]).all() and (s4[A][G3]==1-b[G3]).all())
    t1=s1.copy();t1[c(1,0)]^=1;t0=nx(s2,t1);t2=nx(t0,t1);t3=nx(t1,t2)
    pair&=bool((t2[:,O]==s2[:,O]).all() and (t3[:,O]==s3[:,O]).all() and (t0[A]==1-b).all() and (t0[:,O].sum(1)==1-b).all())
    for i in(0,1):n[i]+=int((b==i).sum());hit[i]+=int(G[b==i].sum());hit3[i]+=int(G3[b==i].sum())
say('3a no wrong certificate; partner starts give the same observer on slices 2 and 3',ok and pair)
q1=[256*a/m for a,m in zip(hit,n)];q3=[256*a/m for a,m in zip(hit3,n)]
say('3b chance times 256: Codex certificate near 1, shorter certificate near 3',all(.7<v<1.3 for v in q1) and all(2.4<v<3.6 for v in q3),[round(v,2) for v in q1+q3])
cnt=[0,0];c3=[0,0]
for b,e1,c1,c2,c3_,p,m,l,r,far,eA in product((0,1),repeat=11):
    a=b^e1;X3=(1^f(a+c1+c2+c3_+p),f(a+m),f(a+c2+l),f(a+c3_+r));xa=f(eA);out=a^f(sum(X3)+(e1^f(a+p+m+l+r+far)))
    if X3==(0,1,0,0) and a==1 and c1+c2+c3_==0:cnt[b]+=1;ok&=out==1-b
    if X3==(0,1,0,0) and xa==0:c3[b]+=1;ok&=out==1-b
say('3c exact counts over 1024 equally likely cases per bit',ok and cnt==[4,4] and c3==[12,12],(cnt,c3))
# ---------- 4. transport
def st(p,c):
    k=Counter((x+a,y+b,z+d) for x,y,z in c for a,b,d in((1,0,0),(-1,0,0),(0,1,0),(0,-1,0),(0,0,1),(0,0,-1)));return c,p^{v for v,m in k.items() if 2<=m<=4}
def reach(S,target,T):
    a=(frozenset(),frozenset(S));b=(frozenset(),frozenset(S)|{(0,0,0)})
    for t in range(2,T):
        a=st(*a);b=st(*b)
        if (target in a[1])!=(target in b[1]):return t
ok=all(reach([(i,i,0) for i in range(1,m+1)],(m,m,0),4*m+20) for m in range(1,21) if m!=2)
s=(0,0,0);S=[]
for i in range(14):s=tuple(u+v for u,v in zip(s,((1,1,0),(0,1,1),(1,0,1))[i%3]));S.append(s);ok&=reach(S,s,300) is not None
say('4a off the axis D = 2(N-1) is reached: diagonal rows to D=40, winding rows to D=28',ok)
bnd=lambda N:2*(N-1);ok=True
for _ in range(4000):
    N=g.randint(2,5);S=[tuple(g.randint(-2,2) for _ in range(3)) for _ in range(N-1)];S=[v for v in set(S) if v!=(0,0,0)];pq=[frozenset(v for v in S if g.random()<.7) for _ in(0,1)];S=pq[0]|pq[1]
    a=tuple(pq);b=(pq[0]|({(0,0,0)} if g.random()<.5 else set()),pq[1]|{(0,0,0)})
    for t in range(30):
        a=st(*a);b=st(*b);d=a[1]^b[1]
        if len(a[1])+len(b[1])>600:break
        ok&=all(sum(map(abs,v))<=bnd(len(S)+1) for v in d)
say('4b no violation of D <= 2(N-1) in 4000 random sparse starts',ok)
say('4c volume step of the sparse corollary: true from L=3, false for L=2',all((3+2*L)**3<=27*L**3 for L in range(3,3000)) and 7**3>27*8)
print('all as expected' if not bad else 'UNEXPECTED: '+', '.join(bad))
