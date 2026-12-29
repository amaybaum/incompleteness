import itertools, math
import numpy as np
# Q1
def tops(a): 
    nz=np.argwhere(a); return None if len(nz)==0 else (nz.min(0),nz.max(0))
res={}
G=40
for Fb in range(16):
    F=np.array([0]+[Fb>>i&1 for i in range(4)],dtype=np.int8)
    ok=True
    for (w,hh) in((2,2),(2,3)):
        nn=w*hh; K=2**(2*nn)
        idx=np.arange(1,K); bits=((idx[:,None]>>np.arange(2*nn))&1).astype(np.int8)
        if w*hh==6: bits=bits[::3]   # sampled third for the larger box (stated)
        S=len(bits); p=np.zeros((S,G,G),np.int8); c=p.copy(); o=G//2-1
        p[:,o:o+w,o:o+hh]=bits[:,:nn].reshape(S,w,hh); c[:,o:o+w,o:o+hh]=bits[:,nn:].reshape(S,w,hh)
        for t in range(16):
            s=np.roll(c,1,1)+np.roll(c,-1,1)+np.roll(c,1,2)+np.roll(c,-1,2); p,c=c,(F[s]+p)%2
        u=(p|c); r=u.any(2); q=u.any(1)
        ext=[S and (G-r[:, ::-1].argmax(1)-1)-(o+w-1), o-r.argmax(1), (G-q[:, ::-1].argmax(1)-1)-(o+hh-1), o-q.argmax(1)]
        mn=min(e.min() for e in ext); mx=max(e.max() for e in ext)
        res.setdefault(Fb,[]).append((int(mn),int(mx)))
for Fb,r in res.items(): print('Q1 F(1..4)=',[Fb>>i&1 for i in range(4)],'min/max growth of the 4 extents after 16 steps:',r,'<- released' if Fb==0b0101 else '')
# Q2
def st(p,c,g,q=4):
    d=c.ndim; s=sum(np.roll(g[c],sg,ax) for ax in range(d) for sg in(1,-1)); return c,(s-p)%q
g=np.array([0,1,0,3]); rel=np.array([0,1,2,3])
for d in(1,2,3):
    n=15
    for name,gg in(('g',g),('released',rel)):
        r=[]
        for v in(1,2):
            p=np.zeros((n,)*d,int); c=p.copy(); c[(n//2,)*d]=v
            for t in range(6): p,c=st(p,c,gg)
            nz=np.argwhere(p|c); r.append(int(abs(nz-n//2).max()))
        print('Q2 d',d,name,'extent after 6 steps from a 1:',r[0],' from a 2:',r[1])
n=120
def show(p,c,o,w): return ''.join(map(str,p[o-w:o+w+1]))+'|'+''.join(map(str,c[o-w:o+w+1]))
for ph in range(4):
  for v in(1,3):
    p=np.zeros(n,int); c=p.copy(); o=60
    if ph<2: (c if ph else p)[o]=2
    elif ph==2: p[o]=c[o]=2
    p[40]=v; c[41]=v
    for t in range(48): p,c=st(p,c,g)
    print('Q2 pulse',v,'on record phase',['p=2','c=2','both','none'][ph],'near site after:',show(p,c,o,4),' elsewhere:',{int(i)-60:(int(p[i]),int(c[i])) for i in np.nonzero(p|c)[0] if abs(i-60)>4})
# Q4
E=[(1,0),(0,1),(1,1),(1,-1)]
found=[]; th=2*np.pi*np.arange(24)/24; X,Y=np.meshgrid(th,th)
for c0 in range(-2,3):
    for cs in itertools.product(range(-2,3),repeat=4):
        if c0*c0+2*sum(x*x for x in cs)>4: continue
        S=c0+2*sum(x*np.cos(a*X+b*Y) for x,(a,b) in zip(cs,E))
        if abs(S).max()<=2+1e-9: found.append((c0,cs))
print('Q4 stable laws',len(found),found,'; released d=2 rejected:',(0,(1,1,0,0)) not in found)
