import sys,random,itertools
from collections import Counter
from alld import step
d=int(sys.argv[1])
def unit(i):
    v=[0]*d;v[i//2]=1-2*(i&1);return tuple(v)
def mover(pos,i,s=1,ph=0):
    L=[s]*(2*d);L[i]=d*s;a={tuple(pos):L}
    for _ in range(ph):a=step(a,d)
    return a
def run(a,T):
    for _ in range(T):a=step(a,d)
    return a
def merge(a,b):
    o={p:list(L) for p,L in a.items()}
    for p,L in b.items():
        q=o.setdefault(p,[0]*(2*d))
        for c in range(2*d):q[c]+=L[c]
    return {p:L for p,L in o.items() if any(L)}
def cn(a):
    m=[min(p[i] for p in a) for i in range(d)];return frozenset((tuple(p[i]-m[i] for i in range(d)),tuple(L)) for p,L in a.items())
MV={cn(mover((0,)*d,i,s,ph)):(i,s) for i in range(2*d) for s in(1,-1) for ph in range(3)}
def parts(a):
    pts=set(a);out=[]
    while pts:
        q=[pts.pop()];c=set(q)
        while q:
            x=q.pop();n=[p for p in pts if max(abs(u-v) for u,v in zip(p,x))<=2]
            for p in n:pts.discard(p);c.add(p);q.append(p)
        out.append({p:a[p] for p in c})
    return out
E=lambda a:sum(x*x for L in a.values() for x in L)
def lone(p):return len(p)==1 and sum(1 for x in list(p.values())[0] if x)==1
def desc(a):
    r=[]
    for p in parts(a):
        k=cn(p)
        if k in MV:r.append('M')
        elif lone(p):r.append('u%d'%max(abs(x) for x in list(p.values())[0]))
        else:r.append('E%d'%E(p))
    return tuple(sorted(r))
def shifts(w):
    return itertools.product(range(-w,w+1),repeat=d-1)
def contacts(name,target,ncheck,T,R,w,phases=3,tph=2,other=None):
    C=Counter();n=0
    par=None
    for off in shifts(w):
        for ph in range(phases):
            for tp in range(tph):
                for r in (R,R+1):
                    t=run(target,tp);g=mover((-r,)+off,0,1,ph)
                    pt=sum(next(iter(t)))%2;pg=sum(next(iter(g)))%2
                    if pt!=pg:continue
                    a=run(merge(t,g),T);n+=1
                    if a==merge(run(t,T),run(g,T)):C['no contact']+=1;continue
                    C[desc(a)]+=1
    con=n-C['no contact'];sv=sum(c for k,c in C.items() if k!='no contact' and k.count('M')>=1);two=sum(c for k,c in C.items() if k!='no contact' and k.count('M')>=2)
    print('d=%d mover on %s: runs %d contacts %d, a mover leaves %d (%.0f%%), two movers %d'%(d,name,n,con,sv,100*sv/max(1,con),two),C.most_common(7))
if 'bound' in sys.argv:
    C=Counter()
    for ph in range(3):
        a=mover((0,)*d,0,1,ph)
        for p in list(a):
            for c in range(2*d):
                v=a[p][c]
                if not v:continue
                for mode in ['remove']+[('turn',e) for e in range(2*d) if e!=c]+[('shift',tuple(x+y for x,y in zip(unit(i),unit(j)))) for i in range(2*d) for j in range(i,2*d) if i!=j^1]:
                    b={q:list(L) for q,L in a.items()};b[p][c]-=v
                    if mode!='remove':
                        q,e=(p,mode[1]) if mode[0]=='turn' else (tuple(x+y for x,y in zip(p,mode[1])),c)
                        b.setdefault(q,[0]*(2*d))[e]+=v
                    b={q:L for q,L in b.items() if any(L)}
                    k=desc(run(b,150));C[(mode if mode=='remove' else mode[0],'mover left' if 'M' in k else 'none')]+=1
    print('d=%d one number of the mover changed:'%d,dict(C))
if 'con' in sys.argv:
    w=4 if d==2 else 2;T=150 if d==2 else 120
    z=(0,)*d
    u=[0]*(2*d);u[0]=1;contacts('standing unit along',{z:u},1,T,10,w)
    u=[0]*(2*d);u[2]=1;contacts('standing unit across',{z:u},1,T,10,w)
    f=[0]*(2*d);f[1]=3 if d==2 else 4
    # free carrier: 3 (d=2, passes) ; d=3: 4 passes (not divisible by 3)
    for v in (f[1],-f[1]):
        for i in range(2*d):
            C=Counter();n=0
            for off in shifts(w):
                for ph in range(3):
                    for r in (12,13):
                        # carrier aimed at the place of the mover
                        p=[0]*d;p[i//2]=-r*(1-2*(i&1));o=list(off);k=0
                        for q in range(d):
                            if q!=i//2:p[q]=o[k];k+=1
                        p[0]+=4 # mover will be near x=4 at t=12
                        L=[0]*(2*d);L[i]=v;g=mover(z,0,1,ph)
                        if sum(p)%2!=sum(next(iter(g)))%2:continue
                        n+=1;a=run(merge(g,{tuple(p):L}),T)
                        if a==merge(run(g,T),run({tuple(p):L},T)):C['no contact']+=1;continue
                        C[desc(a)]+=1
            con=n-C['no contact'];sv=sum(c for k,c in C.items() if k!='no contact' and 'M' in k)
            print('d=%d mover hit by free carrier %d dir %d: contacts %d mover survives %d (%.0f%%)'%(d,v,i,con,sv,100*sv/max(1,con)),C.most_common(3))
    for s in(1,-1):
        contacts('mover head-on sign %d'%s,mover(z,1,s,0),1,T,10,w,3,3)
        contacts('mover crossing sign %d'%s,mover((0,)+(-10,)+(0,)*(d-2),2,s,0),1,T,10,w,3,3)
