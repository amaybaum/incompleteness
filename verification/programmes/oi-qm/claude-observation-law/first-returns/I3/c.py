import numpy as np
from b import S,step
# Q4 noise in the k-mode, difference rounded minus LIN with the same start
L=24;N=L**3;G=np.indices((L,)*3);k=2*np.pi/L;ph=k*G[0];w0=np.arccos((np.cos(k)+2)/3)
for r in('SITE','BOND3'):
    T=600; v2=np.zeros((8,T))
    for s in range(8):
        rng=np.random.default_rng(100+s); u=rng.integers(-3,4,(L,)*3);v=rng.integers(-3,4,(L,)*3)
        a,b=u,v;c=np.exp(-1j*ph);bm=(v*c).mean();am=(u*c).mean()
        for t in range(T):
            a,b=b,step(r,a,b); am,bm=bm,2*np.cos(w0)*bm-am; v2[s,t]=abs((b*c).mean()-bm)**2
    m=v2.mean(0); t=np.arange(1,T+1); sl=(m*t).sum()/(t*t).sum()
    var=2/27 if r=='SITE' else 2/27*(2-2*np.cos(k))
    print('Q4',r,'slope %.3e predicted %.3e'%(sl,var/N/(2*np.sin(w0)**2)))
# Q5,Q6
def frozen(u,v):
    # sufficient exact criterion: neighbour sums of both slices in {-1,0,1}: then x+=-x- for ever, period 4
    return abs(S(u)).max()<=1 and abs(S(v)).max()<=1
L=110;c=L//2
for a in(0,1,2,3,4,5,6,7,8,10,12,15,20,25,30,40):
  for typ in('aa','0a'):
    u=np.zeros((L,)*3,int);v=u.copy();v[c,c,c]=a
    if typ=='aa':u[c,c,c]=a
    # evolve in cropped box growing by one cell
    fz=None;hist=[]
    for t in range(1,51):
        h=min(t+3,c-1);sl=(slice(c-h,c+h+1),)*3
        w=u.copy();w[sl]=step('SITE',u[sl],v[sl]);u,v=v,w
        if t%5==0:
            act=(abs(S(u[sl]))>1)|(abs(S(v[sl]))>1);nz=(u[sl]!=0)|(v[sl]!=0)
            idx=np.argwhere(nz)-h
            hist.append((t,int(act.sum()),int(nz.sum()),int(abs(idx).sum(1).max()) if len(idx) else 0,int(abs(v).max())))
            if frozen(u[sl],v[sl]): fz=t;break
        if t==20 and a>12 and act.sum()>3000 and a!=20 and a!=40: break
    W=v[c+5:c+8,c-1:c+2,c-1:c+2]
    print('Q5',a,typ,'frozen at',fz,'(t,active,nonzero,radius,max)',hist[:2],hist[-1],'window',int((W!=0).sum()))
