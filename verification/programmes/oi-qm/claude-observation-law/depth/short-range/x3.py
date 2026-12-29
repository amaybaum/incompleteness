import sys,itertools
from xch import drift,cn,D
import xch
def groups(occ,r):
    occ=set(occ)
    while occ:
        q=[occ.pop()];c=list(q)
        while q:
            x=q.pop()
            for d in D:
                for s in range(1,r+1):
                    y=(x[0]+s*d[0],x[1]+s*d[1])
                    if y in occ:occ.discard(y);q.append(y);c.append(y)
        yield c
def exch(a,K,r):
    b=dict(a)
    for g in groups(a,r):
        if 1<len(g)<=K:
            sx=min(p[0] for p in g)+max(p[0] for p in g);sy=min(p[1] for p in g)+max(p[1] for p in g)
            if all((sx-p[0],sy-p[1]) in a and len(a[(sx-p[0],sy-p[1])])==len(a[p]) for p in g):
                for p in g:b[(sx-p[0],sy-p[1])]=a[p]
    return b
def step(a,K,r):return drift(exch(a,K,r))
def back(a,K,r):return exch(drift(a,-1),K,r)
def test(a,K,r,T=60):
    k0,(x0,y0)=cn(a)
    for t in range(1,T+1):
        a=step(a,K,r);xs=[p[0] for p in a];ys=[p[1] for p in a]
        if max(xs)-min(xs)>14 or max(ys)-min(ys)>14:return None
        k,(x,y)=cn(a)
        if k==k0:return t,(x-x0,y-y0)
    return 'long'
def search(starts,K,r,T):
    kinds={};n=0
    for a in starts:
        n+=1;q=test(a,K,r,T)
        if q and q!='long' and q[1]!=(0,0) and abs(q[1][0])+abs(q[1][1])<q[0]:
            orb=[];b=a
            for _ in range(q[0]):orb.append(cn(b)[0]);b=step(b,K,r)
            E=sum(map(len,a.values()));P=tuple(sum(D[c][k] for v in a.values() for c in v) for k in(0,1))
            assert (q[1][0]*E,q[1][1]*E)==(P[0]*q[0],P[1]*q[0]);c=a
            for _ in range(q[0]):c=back(c,K,r)
            assert cn(c)[0]==cn(a)[0]
            kinds.setdefault(min(orb),(E,P,q,a))
    return n,sorted(kinds.values(),key=lambda v:(v[0],v[2][0]))
if __name__=="__main__":
    line=[{(i,0):c for i,c in enumerate(cs) if c} for w in range(1,7) for cs in itertools.product(((),(0,),(1,),(0,1)),repeat=w) if cs[0] and cs[-1] and sum(map(len,cs))<=7]
    for r in (1,2,3):
        for K in (2,3,4,5):
            n,m=search(line,K,r,60);print('X3 line r',r,'K',K,'starts',n,'slow bodies',len(m),[(v[0],v[1][0],v[2],{p[0]:v[3][p] for p in v[3]}) for v in m[:4]])
