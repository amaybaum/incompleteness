# media at rest (every n in 0,1,5,6): can a one-cell-wide pulse take steps q0>q1>q2..>qL ?  open edge q>p: n(p)=1,q=0 or n(p)=5,q=1
import sys,itertools; sys.path.insert(0,'py')
from pysat.solvers import Cadical153
N6=((1,0,0),(-1,0,0),(0,1,0),(0,-1,0),(0,0,1),(0,0,-1)); add=lambda a,b:tuple(x+y for x,y in zip(a,b))
def solve(path,R,steps):
    cells=set(path)
    for _ in range(R): cells|={add(c,e) for c in cells for e in N6}
    V={};cl=[]
    def v(c): return V.setdefault(c,len(V)+1)
    def cnt(c): # auxiliary o1: n=1 , o5 ; n in {0,1,5,6}
        xs=[v(add(c,e)) for e in N6];k=('n',c)
        if k in V: return V[k],V[('m',c)],V[('h',c)]
        o1=v(k);o5=v(('m',c));h=v(('h',c)) # h: n>=5
        for bits in itertools.product((0,1),repeat=6):
            n=sum(bits);pre=[-x if b else x for x,b in zip(xs,bits)]
            if n in(2,3,4): cl.append(pre)
            else: cl.extend([pre+[o1 if n==1 else -o1],pre+[o5 if n==5 else -o5],pre+[h if n>4 else -h]])
        return o1,o5,h
    for c in cells: cnt(c)
    def edge(q,p,on):
        o1,o5,_=cnt(p);x=v(q)
        if on: cl.extend([[x,o1],[-x,o5]])
        else: cl.extend([[x,-o1],[-x,-o5]])
    for i in steps:
        for e in N6:
            p=add(path[i],e); edge(path[i],p,p in(path[i-1] if i else None,path[i+1]))
    with Cadical153(bootstrap_with=cl) as s: return s.solve()
for L in (2,3,4,5,6):
    res={}
    def rec(path):
        if len(path)==L+1:
            r=solve(path,3,range(1,L)); res[r]=res.get(r,0)+1
            if r and res[r]<=3: print('   possible',path)
            return
        used={e for a,b in zip(path,path[1:]) for i,e in enumerate((b[0]-a[0],b[1]-a[1],b[2]-a[2])) if e and (lambda j:1)(0)}
        axes=[any(p[i]!=0 for p in path) for i in range(3)]
        for e in N6:
            ax=[i for i in range(3) if e[i]][0]
            if not axes[ax] and (e[ax]<0 or any(not axes[j] for j in range(ax))): continue # symmetry
            p=add(path[-1],e)
            if p==path[-2 if len(path)>1 else 0] : continue
            rec(path+[p])
    rec([(0,0,0)]); print('steps',L,'paths possible/impossible',res.get(True,0),res.get(False,0),flush=True)
    if not res.get(True): break
