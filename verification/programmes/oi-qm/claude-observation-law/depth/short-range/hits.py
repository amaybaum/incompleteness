import itertools
from collections import Counter
from x3 import groups
from xch import drift,cn,D
R={(0,1):(2,3),(2,3):(0,1)}
def local(a,K,r):
    b=dict(a)
    for g in groups(a,r):
        if 1<len(g)<=K:
            sx=min(p[0] for p in g)+max(p[0] for p in g);sy=min(p[1] for p in g)+max(p[1] for p in g)
            if all((sx-p[0],sy-p[1]) in a and len(a[(sx-p[0],sy-p[1])])==len(a[p]) for p in g):
                for p in g:b[(sx-p[0],sy-p[1])]=a[p]
        else:
            for p in g:b[p]=R.get(a[p],a[p])
    return b
def step(a,K,r):return drift(local(a,K,r))
def comps(a,r):
    return [dict((p,a[p]) for p in g) for g in groups(a,r)]
for r,K,B in ((1,4,{(0,0):(0,),(1,0):(0,1),(2,0):(0,)}),(2,3,{(0,0):(0,),(2,0):(0,1)})):
    orb=set();a=B;tr=[]
    for t in range(6):orb.add(cn(a)[0]);tr.append({p[0]:''.join('+-ud'[i] for i in c) for p,c in sorted(a.items())});a=step(a,K,r)
    print('body r',r,'K',K,'orbit',tr[:4])
    sl=[(p,c) for p in B for c in B[p]];out=Counter()
    for n in range(1,len(sl)):
        for ch in itertools.combinations(sl,n):
            a={}
            for p,c in ch:a[p]=a.get(p,())+(c,)
            for _ in range(60):a=step(a,K,r)
            w=max(max(p[0] for p in a)-min(p[0] for p in a),max(p[1] for p in a)-min(p[1] for p in a))
            P=sum(1-2*c for _,c in ch);out[(n,'P=%d'%P,'together' if w<=6 else 'apart')]+=1
    print(' parts:',dict(out))
    S=Counter();near=2
    for X in range(-6,9):
        for Y in range(-6,7):
            for c in range(4):
                if any(abs(X-p[0])+abs(Y-p[1])<=r+1 for p in B):continue
                a=dict(B);a[(X,Y)]=(c,);f={(X,Y):(c,)};b=dict(B);hit=False
                for t in range(84):
                    a=step(a,K,r);f=step(f,K,r);b=step(b,K,r)
                    if not hit:
                        u=dict(b)
                        for p,q in f.items():u[p]=tuple(sorted(u.get(p,())+q))
                        if u!=a:hit=True
                if not hit:S['no contact']+=1;continue
                k=[cn(g)[0] for g in comps(a,3)]
                S['contact, body there (any place)' if any(z in orb for z in k) else 'contact, body lost']+=1
    print(' hits by one carrier:',dict(S))
