import random,pickle,sys
from cells import *
def base(w,c,t,z):
    if c[0]=='M':
        _,h,n,d,i,j,s,_l=c; return dict(h=h,n=n,i=i,j=j,A=n-j,B=n+h-i,d=d,s=s)
    if c[0]=='L':
        m,r=c[1],c[2];f=w.F(m);return dict(h=z+f,n=m,i=f,j=0,A=m,B=0,r=r,q=2*m+4*f+r-2*t)
    m,r=c[1],c[2];g=w.G(m);h=z-g;return dict(h=h,n=m-h,i=0,j=g,A=0,B=m,r=r,q=2*m-2+4*g+r-2*t)
def rel(b,c):
    if c[0]=='M': _,h,n,d,i,j,s,l=c;return('M',h-b['h'],n-b['n'],d,i-b['i'],j-b['j'],s,l)
    if c[0]=='L': return('L',c[1]-b['A'],c[2],c[3])
    return('R',c[1]-b['B'],c[2],c[3])
def feats(w,k,b):
    f={}
    if k=='M':
        for x in(-2,-1,0,1,2): f['h<=%d'%x]=b['h']<=x
        f['d=0']=b['d']==0;f['d=1']=b['d']==1;f['s=0']=b['s']==0
        for x in(0,1): f['B<=%d'%x]=b['B']<=x
        for x in(-1,0,1): f['A<=%d'%x]=b['A']<=x
        for x in(-1,0,1): f['U%d'%x]=w.F(b['A']+x)==w.F(b['A']+x-1)+1
        for x in(-1,0,1,2): f['D%d'%x]=w.G(b['B']+x)==w.G(b['B']+x-1)+1
    else:
        for x in(0,1,2): f['r=%d'%x]=b['r']==x
        for x in(-1,0,1,2,3,4): f['q<=%d'%x]=b['q']<=x
        K,Y,N=('U',w.F,'A') if k=='L' else('D',w.G,'B')
        for x in(-1,0,1,2): f['%s%d'%(K,x)]=Y(b[N]+x)==Y(b[N]+x-1)+1
    return f
def collect(nw,Tm,seed,tmin=2):
    r=random.Random(seed);S={'M':{},'L':{},'R':{}}
    for _ in range(nw):
        w=rndw(r,Tm//2+3)
        C={}
        for t in range(tmin-1,Tm+2):
            for z in range(-t-5,t+6):
                q=cells(w,t,z);assert len(q)==1,(t,z,q);C[t,z]=q[0]
        for t in range(tmin,Tm+1):
            for z in range(-t-3,t+4):
                c=C[t,z];b=base(w,c,t,z);f=feats(w,c[0],b)
                out=(c[-1],)+tuple(rel(b,C[k]) for k in((t,z-1),(t,z+1),(t-1,z),(t+1,z)))
                key=tuple(sorted(f.items()));o=S[c[0]].setdefault(key,out)
                if o!=out: print('CONFLICT',c,t,z,[k for k,v in f.items() if v],o,out)
    return S
def grow(rows):
    outs={o for _,o in rows}
    if len(outs)==1: return rows[0][1]
    best=None
    import collections,math
    for k in rows[0][0]:
        a=[o for f,o in rows if f[k]];b=[o for f,o in rows if not f[k]]
        if not a or not b: continue
        g=0
        for s in(a,b):
            c=collections.Counter(s);g+=sum(v*-math.log(v/len(s)) for v in c.values())
        if best is None or g<best[0]-1e-9: best=(g,k)
    k=best[1];return(k,grow([x for x in rows if x[0][k]]),grow([x for x in rows if not x[0][k]]))
def leaves(t): return 1 if isinstance(t[0],bool) else leaves(t[1])+leaves(t[2])
if __name__=='__main__':
    S=collect(int(sys.argv[1]),int(sys.argv[2]),11);TR={}
    for k in S:
        rows=[(dict(a),o) for a,o in S[k].items()];print(k,'rows',len(rows),'outcomes',len({o for _,o in rows}),end=' ')
        TR[k]=grow(rows);print('leaves',leaves(TR[k]))
    pickle.dump(TR,open('tree.pkl','wb'))
