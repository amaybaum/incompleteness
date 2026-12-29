import sys
from r import *
def B(s,rev=False):
    n=s.n();o=None;R=2*s.c;cl=[]
    for i in range(n):
        zi=s.z[i]
        for j in range(n):
            if i==j: continue
            dx=s.z[j][0]-zi[0];dy=s.z[j][1]-zi[1]
            for t in(0,1):
                x=dx-A[t][0];y=dy-A[t][1]
                if abs(x)>R or abs(y)>R: continue
                w=(x*x-x%2+y*y-y%2)//2-s.D
                if w<0: continue
                if o is None:o=s.occ()
                if len(o[zi])==1==len(o[s.z[j]]): cl.append(((t,x,y),i,j,w))
    cl.sort(key=lambda q:q[0],reverse=rev)
    for (t,x,y),i,j,w in cl:
        on=s.f[i]==j and s.k[i]==t; S=(x,y)
        if not on and (s.f[i]>=0 or s.b[j]>=0): continue
        p=[s.l[i][c]+s.r[j][c] for c in(0,1)]
        g=[(S[c]>0)-(S[c]<0) if S[c]%2 else 0 for c in(0,1)]
        if any((p[c]-S[c])%2 for c in(0,1)): continue
        cL=[(p[c]+S[c])//2 for c in(0,1)];cR=[(p[c]-S[c])//2 for c in(0,1)]
        oL=[(p[c]+g[c])//2 for c in(0,1)];oR=[(p[c]-g[c])//2 for c in(0,1)]
        if max(map(abs,cL+cR))>s.c: continue
        if on: s.l[i]=tuple(oL);s.r[j]=tuple(oR);s.h[i]+=w;s.f[i]=s.b[j]=s.k[i]=-1
        elif list(s.l[i])==oL and list(s.r[j])==oR and s.h[i]>=w:
            s.l[i]=tuple(cL);s.r[j]=tuple(cR);s.h[i]-=w;s.link(i,j,t)
B0=W.B
# same result as the first version?
rng=random.Random(9);df=0
for run in range(6):
    w=crowd(rng,14,2,3,14)
    for q in range(8):
        v=W(2,3)
        for nme in 'zrlhfbk': setattr(v,nme,list(getattr(w,nme)))
        B0(w);B(v);df+=w.key()!=v.key();w.T()
print("two versions differ:",df)
W.B=B
c=5
for D,Ns,ps in((3,(2,3,4,5),range(1,6)),(0,(2,3),(1,2))):
  res=defaultdict(lambda:[0,0,0])
  for N in Ns:
    for bits in range(1<<(N-1)):
      for j in range(N):
        for dr in((1,0),(-1,0),(0,1),(0,-1)):
          for p in ps:
            w=stair(N,bits,c,D);z=w.z[j];v=tuple(p*x for x in dr)
            a=w.add((z[0]-2*v[0],z[1]-2*v[1]),v,v);hit=False
            for q in range(3*N+5):
                w.step()
                if w.r[a]==(0,0)==w.l[a]: hit=True
            R=res[N,p];R[0]+=1;R[1]+=hit;R[2]+=sum(f>=0 for f in w.f[:N])<N-1
  for k in sorted(res): print("D",D,"N,p",k,"hits, taken up, broken",res[k])
sys.stdout.flush()
for N,p,T in((2,1,10000),(5,2,10000),(8,1,10000),(30,2,1000)):
    w=stair(N,0b1011001110101,5,3);z=w.z[N//2];a=w.add((z[0]-4*p,z[1]),(p,0),(p,0));c0=None;er=0;mx=0
    # after the hit only T acts as long as |stretch| gives no flip; check bonds each step
    for q in range(T):
        w.step();mx=max(mx,w.stretch())
        if w.r[a]==(0,0)==w.l[a]:
            X=sum(z[0] for z in w.z[:N])
            if c0 is None:c0=(q,X)
            er=max(er,abs(X-c0[1]-2*p*(q-c0[0])))
    print("N",N,"p",p,"steps",T,"error of N*centre",er,"max stretch",mx,"bonds",sum(f>=0 for f in w.f[:N]),"moved",(X-c0[1])/N);sys.stdout.flush()
