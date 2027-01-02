from q import *
# T2 kick, a=100,w=30
for w,a in((30,100),):
  r=[]
  for n in range(2,9):
    for i in range(n):
      for d in (1,w,w+1,-w,-w-1):
        x,b=path(n,a);p=[(0,)]*n;p=list(p);p[i]=(d,)
        q=Q(x,p,[(a,)],w,None,b);br=0;ms=0;v=[]
        for t in range(2*n+1):
            br+=q.step(); ms=max([ms]+[abs(q.e(q.y,*k)[0]) for k in q.b])
        r.append((n,i,d,br,ms))
  print('weak kicks |d|<=w: cases',sum(abs(z[2])<=w for z in r),'broke',sum(z[3]>0 for z in r if abs(z[2])<=w),'max stretch/d',max(z[4]/abs(z[2]) for z in r if abs(z[2])<=w))
  print('kick w+1: cases',sum(abs(z[2])>w for z in r),'broke',sum(z[3]>0 for z in r if abs(z[2])>w))
# loose cold particle hits resting cold body on a line: all d 1..60, all start phases
a,w=100,30
for form in(True,False):
  for n in range(2,9):
    N=mv=st=sp=0;ex=[]
    for d in range(3,61,3):
      for g in range(0,d,max(1,d//6)):
        x,b=path(n,a);x=[(-a-w-1-g,)]+x;b={(i+1,j+1,t) for i,j,t in b}
        q=Q(x,[(d,)]+[(0,)]*n,[(a,)],w,None,b,form=form);E=q.E2()
        for t in range(int(1200/d)+40): q.step()
        assert q.E2()==E and q.P()==(d,)
        N+=1;c=[k for k in q.comps() if n in k][0]
        B=[z for z in q.comps() if z==list(range(1,n+1))]
        if B:
            PB=sum(q.y[i][0]-q.x[i][0] for i in B[0]); mv+=PB!=0
            if PB and len(ex)<2: ex.append((d,g,PB,q.H[0:3]))
        else: sp+=1; st+=any(len(z)==n+1 for z in q.comps())
    print('form',form,'body',n,'shots',N,'body whole, separate and moving',mv,'body changed',sp,'of which joined n+1 at end',st,ex,flush=True)
