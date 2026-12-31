"""Opponent's second engine: S4c's world.tick run with exact weights and a view that may shrink with time,
and an own model of the same law written from the prose (carriers have names; tests by S4's law.act, worked off in random order)."""
import sys,os,random,itertools
from fractions import Fraction as F
H=os.path.dirname(os.path.abspath(__file__)); sys.path[:0]=[os.path.join(H,'..','..','depth','W'),os.path.join(H,'..','..','lines','S4')]
import world as V, law
assert V.L==law.L and V.BASES==law.BASES
def exact(C,plan,T,view,rec=None):
    out={}; path=[]
    while True:
        i=0; w=F(1)
        def pick(x,k):
            nonlocal i,w
            assert sum(k)==100 and min(k)>=0
            if i==len(path): path.append([j for j,n in enumerate(k) if n])
            v=path[i][0]; i+=1; w*=F(k[v],100); return v
        S=(C,dict(rec or {}),{x:tuple(p) for x,p in plan.items()},{}); h=[]
        for t in range(1,T+1):
            S=V.tick(S,pick); h.append(view(S,t))
        h=tuple(h); out[h]=out.get(h,0)+w
        while path and len(path[-1])==1: path.pop()
        if not path: return out
        path[-1].pop(0)
def vis(places,edge=lambda t,x:True): return lambda S,t: tuple((x,x in S[0],S[1].get(x,0),S[3].get(x,())[:t]) for x in places if edge(t,x))
def names(C): return {x:(c if c[0]=='d' else ('l',c[1],x+V.number(c[2]))) for x,c in C.items()}
def lawtest(w,op):
    br={}
    for u in range(100):
        y=dict(w); o=law.act(y,op,u); br.setdefault(o,[0,y])[0]+=1
    return [(o,F(n,100),y) for o,(n,y) in br.items()]
def own(C,plan,T,places,rng,rec=None):
    """history of (occupied, record, new record) at the places"""
    out={}
    def cmd_at(x,t,at,rc):
        p=plan.get(x,()); c=p[t] if t<len(p) else None
        if c and c[0]=='if': c=c[1+(rc.get(at[x],0) if x in at else 0)%2]
        return c if x in at else None
    def go(t,at,w,rc,h,p):
        if t==T: out[h]=out.get(h,0)+p; return
        cm={x:cmd_at(x,t,at,rc) for x in at}
        tests=[]
        for x,c in cm.items():
            if c and c[0]=='q': tests.append((x,{x},('s',at[x],V.L[c[1]])))
            if c and c[0]=='c' and x+1 in at: tests.append((x,{x,x+1},('c',at[x],at[x+1],c[1])))
        good=[a for a in tests if not any(a is not b and a[1]&b[1] for b in tests)]; rng.shuffle(good)
        dest={}
        for x,c in cm.items():
            if c and c[0] in 'LR':
                y=x+(1 if c[0]=='R' else -1)
                if y not in at: dest.setdefault(y,[]).append(x)
        to={x[0]:y for y,x in dest.items() if len(x)==1}; at2={to.get(x,x):a for x,a in at.items()}
        lst=[(w,rc,{},p)]
        for x,_,op in good:
            lst=[(y,{**r,at[x]:(2 if o>0 else 1) if op[0]=='s' else 3+o},{**nw,x:(2 if o>0 else 1) if op[0]=='s' else 3+o},q*u) for v,r,nw,q in lst for o,u,y in lawtest(v,op)]
        m={}
        for v,r,nw,q in lst: 
            k=(tuple(sorted(v.items())),tuple(sorted(r.items())),tuple(sorted(nw.items()))); m[k]=m.get(k,0)+q
        for (v,r,nw),q in m.items():
            r=dict(r); nw=dict(nw)
            go(t+1,at2,dict(v),r,h+(tuple((x,x in at2,r.get(at2[x],0) if x in at2 else 0,nw.get(x,0)) for x in places),),q)
    go(0,{x:x for x in C},names(C),{x:(rec or {}).get(x,0) for x in C},(),F(1)); return out
def rworld(rng,occ,links):
    occ=list(occ); rng.shuffle(occ); C={}
    while links and len(occ)>1: a,b=occ.pop(),occ.pop(); C.update(V.linked(a,b,rng.choice(V.REL))); links-=1
    for a in occ: C[a]=('d',rng.choice(V.L))
    return C
def rcmd(rng,qs,kind='mix'):
    g={'mix':'qqccLR..','chain':'cccqcLR.','move':'LRLRLRqc','mv2':'LR'}[kind]
    def c():
        k=rng.choice(g); return {'q':('q',rng.choice(qs)),'c':('c',rng.randrange(6)),'L':('L',),'R':('R',),'.':None}[k]
    return ('if',c(),c()) if rng.random()<.25 else c()
def prog(rng,places,T,qs,kind): return {p:[rcmd(rng,qs,kind) for _ in range(T)] for p in places}
