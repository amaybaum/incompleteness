"""Opponent's engine. Runs S4's own cell.Cells with exact weights: each hidden digit is a lazy even digit 0..99 that
branches only when the law compares it. Nothing of the law is re-implemented here, except `Fixed` (parallel moves)
and `Abstract` (my own list model, positions kept apart from links)."""
import sys, os, itertools
from fractions import Fraction as F
H=os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0,os.path.join(H,'..','..','lines','S4'))
import law, cell
from law import L, REL, BASES, tr, mul, app, neg, dot
class Oracle:                       # depth-first replay over branch choices
    def __init__(s): s.path=[]; s.i=0
    def choose(s,w1,w2):
        if s.i==len(s.path): s.path.append([0,(w1,w2)])
        c=s.path[s.i][0]; s.i+=1; return c
    def nxt(s):
        s.i=0
        while s.path and s.path[-1][0]==1: s.path.pop()
        if not s.path: return False
        s.path[-1][0]=1; return True
class Dig:                          # an even digit, known to lie in [lo,hi); off = amount subtracted by the law
    def __init__(s,o,lo=0,hi=100,off=0): s.o,s.lo,s.hi,s.off=o,lo,hi,off; 
    def __lt__(s,k):
        k=int(k)+s.off
        if s.hi<=k: return True
        if s.lo>=k: return False
        if s.o.choose(k-s.lo,s.hi-k)==0: s.o.w*=F(k-s.lo,s.hi-s.lo); s.hi=k; return True
        s.o.w*=F(s.hi-k,s.hi-s.lo); s.lo=k; return False
    def __ge__(s,k): return not s<k
    def __sub__(s,k): return Dig(s.o,s.lo,s.hi,s.off+int(k))
class Stream:                       # endless column of digits nobody has met
    def __init__(s,o): s.o=o; s.used=0
    def __len__(s): return 1
    def pop(s,i): s.used+=1; return Dig(s.o)
class Fixed(cell.Cells):
    """same law, but moves are made after the tests, in parallel, judged by the places at the start of the tick"""
    def tick(s):
        cmd=[p[0] if p else None for p in s.plan]; cmd=[c[1+(s.rec[x]%2)] if c and c[0]=='if' else c for x,c in enumerate(cmd)]
        occ=[bool(c) for c in s.c]; keep=[p[1:] for p in s.plan]
        for x in range(s.X): s.plan[x]=[cmd[x] if cmd[x] and cmd[x][0] in 'qc' else None]
        cell.Cells.tick(s); s.plan=keep
        mv=[]
        for x,c in enumerate(cmd):
            if c and c[0] in 'RL':
                t=x+(1 if c[0]=='R' else -1)
                if 0<=t<s.X and occ[x] and not occ[t] and not (c[0]=='L' and t>0 and occ[t-1] and cmd[t-1] and cmd[t-1][0]=='R'): mv.append((x,t))
        for x,t in mv:
            if s.c[x]>30: s.setaddr(s.addr(x),t)
            s.c[t],s.c[x]=s.c[x],0; s.bit[t],s.bit[x]=s.bit[x],[None]*len(s.bit[x]); s.rec[t],s.rec[x]=s.rec[x],0
def dist(width,plans,world,ticks,view,cls=cell.Cells,depth=5):
    """exact chances of view(cells, tick) histories"""
    o=Oracle(); out={}
    while True:
        o.w=F(1); c=cls(width,plans,[],{},depth); c.dig=[Stream(o) for _ in range(width)]; load(c,world); h=[]
        for t in range(ticks): c.tick(); h.append(view(c))
        k=tuple(h); out[k]=out.get(k,0)+o.w
        if not o.nxt(): return out
def load(c,world):
    for x,k in world.items():
        c.c[x]=cell.CODE[k[:2]]
        if k[0]=='l': c.setaddr(x,k[2])
def see(xs): return lambda c: tuple((bool(c.c[x]),c.rec[x],tuple(c.log[x])) for x in xs)
class Abstract:
    """carriers are names; w holds contents by name; positions apart. Tests by law.single / law.compare or by matrices."""
    def __init__(s,width,plans,world,test):
        s.X=width; s.plan=[list(p) for p in plans]; s.at={x:x for x in world}; s.rec={x:0 for x in world}; s.log=[[] for _ in range(width)]; s.test=test
    def run(s,st,ticks,xs,parallel=False):
        """returns {history: chance}; st = state object handed to test(st,op)->[(o,p,st')]"""
        out={}
        def snap(at,rec,log): return tuple((x in at,rec.get(at.get(x),0) if x in at else ghost.get(x,0),tuple(log[x])) for x in xs)
        ghost={}
        def go(st,t,x,at,rec,log,done,h,p):
            if t==ticks: out[h]=out.get(h,0)+p; return
            if x==s.X: go(st,t+1,0,at,rec,log,frozenset(),h+(snap(at,rec,log),),p); return
            c=s.plan[x][t] if t<len(s.plan[x]) else None; me=at.get(x)
            if c and c[0]=='if': c=c[1+((rec.get(me,0) if me is not None else 0)%2)]
            nx=lambda *a: go(*a)
            if not c or x in done or me is None: return go(st,t,x+1,at,rec,log,done,h,p)
            if c[0]=='q' or (c[0]=='c' and x+1 in at):
                op=('s',me,L[c[1]]) if c[0]=='q' else ('c',me,at[x+1],c[1])
                for o,q,s2 in s.test(st,op):
                    r=(2 if o>0 else 1) if c[0]=='q' else 3+o
                    l2=list(log); l2[x]=log[x]+(r,); go(s2,t,x+1,at,{**rec,me:r},l2,done,h,p*q)
                return
            if c[0] in 'RL':
                y=x+(1 if c[0]=='R' else -1)
                if 0<=y<s.X and y not in at:
                    a=dict(at); del a[x]; a[y]=me; return go(st,t,x+1,a,rec,log,done|{y},h,p)
            go(st,t,x+1,at,rec,log,done,h,p)
        go(st,0,0,dict(s.at),dict(s.rec),[()]*s.X,frozenset(),(),F(1)); return out
def lawtest(w,op):
    br={}
    for u in range(100):
        y=dict(w); o=law.act(y,op,u)
        if o not in br: br[o]=[0,y]
        br[o][0]+=1
    return [(o,F(n,100),y) for o,(n,y) in br.items()]
