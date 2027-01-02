import copy, collections, itertools
c=2; D=3; REST=[(5,0),(0,5),(-5,0),(0,-5)]
class P:
    __slots__='z r l h f b x p tag'.split()
    def __init__(s,z,v=(0,0),x=0,p=None,tag='',h=0): s.z=tuple(z); s.r=[v[0]//2,v[1]//2]; s.l=[v[0]-v[0]//2,v[1]-v[1]//2]; s.h=h; s.f=s.b=None; s.x=x; s.p=p; s.tag=tag
def bond(W,i,j,a): W[i].f=(j,a); W[j].b=i
def sites(W):
    d=collections.defaultdict(list)
    for i,q in enumerate(W): d[q.z].append(i)
    return d
def slots(W,S,i):
    q=W[i]
    if q.b is not None: return q.r,W[q.b].l
    if q.f is not None:
        m=q.f[0]; return (W[m].r,q.l) if len(S[W[m].z])==1 else None
    return q.r,q.l
fast=lambda u:max(abs(u[0]),abs(u[1]))==2*c
def contact(W,opt,log=None):
    S=sites(W)
    for z,L in S.items():
        if len(L)!=2: continue
        i,j=L; A,B=W[i],W[j]
        if (A.f and A.f[0]==j) or (B.f and B.f[0]==i): continue
        sa,sb=slots(W,S,i),slots(W,S,j)
        if sa is None or sb is None: continue
        ua=[sa[0][k]+sa[1][k] for k in(0,1)]; ub=[sb[0][k]+sb[1][k] for k in(0,1)]
        fa,fb=fast(ua),fast(ub); mixed=(A.p is None)!=(B.p is None); push=True
        if log is not None: log.append((i,j,fa,fb,mixed))
        if mixed and (fa!=fb or 'slowstrip' in opt):
            Q=A if fa else B
            if fa!=fb and (Q.f is not None or Q.b is not None): continue      # fast one bound: nothing
            A.p,B.p=B.p,A.p; push=False
        elif mixed:
            F,E=(A,B) if A.p is not None else (B,A)
            if E.x and 'nodecision' not in opt: F.x,F.p=F.p,F.x
            if 'gentle' in opt: E.x^=F.x
        elif A.p is None: push=bool(A.x and B.x)
        if push:
            d=[ub[k]-ua[k] for k in(0,1)]
            if d[0]%2 or d[1]%2: continue
            e=[d[0]//2,d[1]//2]
            if any(abs(s[k]+e[k])>c for s in sa for k in(0,1)) or any(abs(s[k]-e[k])>c for s in sb for k in(0,1)): continue
            for k in(0,1):
                for s in sa: s[k]+=e[k]
                for s in sb: s[k]-=e[k]
def bonds(W,rev=False):
    S=sites(W); al={z:L[0] for z,L in S.items() if len(L)==1}; C=[]
    for z,i in al.items():
        if W[i].f is None and W[i].h==0: continue      # neither can open nor close as tail in this step
        for ai,a in enumerate(REST):
            for sx in range(-2*c,2*c+1):
                for sy in range(-2*c,2*c+1):
                    w=(sx*sx-sx%2+sy*sy-sy%2)//2-D
                    if w<0: continue
                    j=al.get((z[0]+a[0]+sx,z[1]+a[1]+sy))
                    if j is not None and j!=i: C.append(((ai,sx,sy),i,j,w))
    n=0
    for (ai,sx,sy),i,j,w in sorted(C,reverse=rev):
        A,B=W[i],W[j]; s=(sx,sy); sg=[(v%2)*(1 if v>0 else -1) for v in s]; tot=[A.l[k]+B.r[k] for k in(0,1)]
        if any(abs(tot[k]+o*sg[k])>=2*c for k in(0,1) for o in(1,-1)): continue   # open state would hold a number at the limit c
        if A.f is not None and A.f==(j,ai): d=sg; hh=A.h+w; cl=False
        elif A.f is None and B.b is None and [A.l[k]-B.r[k] for k in(0,1)]==sg and A.h>=w: d=s; hh=A.h-w; cl=True
        else: continue
        nl=[(tot[k]+d[k])//2 for k in(0,1)]; nr=[(tot[k]-d[k])//2 for k in(0,1)]
        if max(map(abs,nl+nr))>c: continue
        A.l=nl;B.r=nr;A.h=hh;A.f=(j,ai) if cl else None;B.b=i if cl else None; n+=1
    return n
def move(W):
    R=[None]*len(W);L=[None]*len(W)
    for i,q in enumerate(W):
        q.z=(q.z[0]+q.r[0]+q.l[0],q.z[1]+q.r[1]+q.l[1])
        if q.f: R[q.f[0]]=q.r
        else: L[i]=q.r
        if q.b is not None: L[q.b]=q.l
        else: R[i]=q.l
    for i,q in enumerate(W): q.r,q.l=R[i],L[i]
def unmove(W):
    R=[W[q.f[0]].r if q.f else q.l for q in W]; L=[W[q.b].l if q.b is not None else q.r for q in W]
    for i,q in enumerate(W): q.r,q.l=R[i],L[i]; q.z=(q.z[0]-q.r[0]-q.l[0],q.z[1]-q.r[1]-q.l[1])
def step(W,opt=(),log=None): contact(W,opt,log); n=bonds(W); move(W); return n
def back(W,opt=()): unmove(W); bonds(W,True); contact(W,opt)
def cons(W): return (sum(v*v for q in W for v in q.r+q.l)+sum(q.h for q in W)-D*sum(q.f is not None for q in W),sum(q.r[0]+q.l[0] for q in W),sum(q.r[1]+q.l[1] for q in W))
def full(W): return tuple((q.z,tuple(q.r),tuple(q.l),q.h,q.f,q.b,q.x,q.p) for q in W)
def legal(W): return all(q.f is None or all(W[q.f[0]].z[k]-q.z[k]==REST[q.f[1]][k]+q.l[k]-W[q.f[0]].r[k] for k in(0,1)) for q in W)
def visible(W,skip=()): return tuple((q.z,tuple(q.r),tuple(q.l),q.h,q.f,q.p is None,q.x if q.p is None else None) for i,q in enumerate(W) if i not in skip)
