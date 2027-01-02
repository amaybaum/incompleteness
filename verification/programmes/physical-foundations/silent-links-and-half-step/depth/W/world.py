"""World W: a law on cells (x,y), x any whole number, y = 0,1,2,... One tick F is a fixed map of configurations.
Surface y=0 of place x:  content (none / one of 30 directions / 'linked' with one of 24 relations), record (0..7), and the
command that has arrived. Columns at place x, one symbol per cell, without a last cell:
  distance  '+' or '-' and then binary digits: signed distance to the partner       (only under linked halves)
  digits    0..99, moving up one cell per tick                                       (hidden supply)
  plan      commands, moving up one cell per tick                                    (visible)
  tape      records made at x, moving away one cell per tick                         (visible)
Commands: None, ('q',n) question n in 0..29, ('c',b) comparison b in 0..5 with the right neighbour, ('L',), ('R',),
          ('if',c0,c1): c0 or c1 according to the parity of the record at x at the start of the tick.
Tick: 1 tests. A test needs its carriers. A carrier claimed by two tests of the same tick is tested by neither.
        The remaining tests touch different carriers. Tests joined by links form chains; a chain is worked off in the
        order of its places, chain by chain; different chains touch no common cell.
      2 moves, all at once, judged by the places at the start of the tick: a carrier moves into a place that was empty,
        unless another carrier wants the same place; then neither moves. Both halves of a link correct their distances.
      3 the columns move up."""
import itertools
from fractions import Fraction as F
L=[tuple(s*5 if i==k else 0 for i in range(3)) for k in range(3) for s in (1,-1)]
L+=sorted({tuple(a*b for a,b in zip(p,g)) for p in itertools.permutations((3,4,0)) for g in itertools.product((1,-1),repeat=3)})
dot=lambda a,b: a[0]*b[0]+a[1]*b[1]+a[2]*b[2]
tr=lambda a: tuple(zip(*a))
app=lambda a,v: (dot(a[0],v),dot(a[1],v),dot(a[2],v))
def mul(a,b): c=tr(b); return tuple(tuple(dot(r,k) for k in c) for r in a)
neg=lambda v: (-v[0],-v[1],-v[2])
det=lambda m: dot(m[0],(m[1][1]*m[2][2]-m[1][2]*m[2][1],m[1][2]*m[2][0]-m[1][0]*m[2][2],m[1][0]*m[2][1]-m[1][1]*m[2][0]))
REL=[m for p in itertools.permutations(range(3)) for s in itertools.product((1,-1),repeat=3)
     for m in [tuple(tuple(s[i] if p[i]==j else 0 for j in range(3)) for i in range(3))] if det(m)==-1]
FOUR=[((1,0,0),(0,1,0),(0,0,1)),((1,0,0),(0,-1,0),(0,0,-1)),((-1,0,0),(0,1,0),(0,0,-1)),((-1,0,0),(0,-1,0),(0,0,1))]
BASES=[]
for r in REL:
    b=sorted(mul(r,v) for v in FOUR)
    if b not in BASES: BASES.append(b)
flat=lambda m: m[0]+m[1]+m[2]
def column(a):  # signed distance as finite symbols, one per cell
    s=['+' if a>0 else '-']; a=abs(a)
    while a: s.append(a&1); a>>=1
    return tuple(s)
def number(col): return (1 if col[0]=='+' else -1)*sum(b<<i for i,b in enumerate(col[1:]))
# contents: ('d',direction) or ('l',relation seen from here, distance column)
class BadStart(Exception): pass
def partner(C,x):
    p=x+number(C[x][2])
    if p not in C: raise BadStart('link to an empty place')
    return p
def question(C,x,n,pick):
    c=C[x]; k=50 if c[0]=='l' else 50+2*dot(L[n],c[1])
    v=pick(x,(k,100-k)); e=L[n] if v==0 else neg(L[n])
    if c[0]=='l': C[partner(C,x)]=('d',app(tr(c[1]),e))
    C[x]=('d',e); return 2-v                       # record 2 = '+', 1 = '-'
def comparison(C,x,b,pick):
    c,e=C[x],C[x+1]; B=BASES[b]; own=c[0]=='l' and partner(C,x)==x+1
    if own: k=[25*(1+dot3(c[1],t)) for t in B]
    elif c[0]==e[0]=='d': k=[25+dot(c[1],app(t,e[1])) for t in B]
    else: k=[25]*4
    v=pick(x,k); t=B[v]
    if not own:
        if c[0]=='l' and e[0]=='l':
            p,q=partner(C,x),partner(C,x+1); r=mul(mul(tr(c[1]),t),e[1])
            d=1+number(e[2])-number(c[2])          # from signed distances only
            C[p]=('l',r,column(d)); C[q]=('l',tr(r),column(-d))
        elif c[0]=='l': C[partner(C,x)]=('d',app(tr(c[1]),app(t,e[1])))
        elif e[0]=='l': C[partner(C,x+1)]=('d',app(tr(e[1]),app(tr(t),c[1])))
    C[x]=('l',t,column(1)); C[x+1]=('l',tr(t),column(-1)); return 3+v
def dot3(a,b): return sum(p*q for p,q in zip(flat(a),flat(b)))
def commands(C,rec,plan):
    out={}
    for x,p in plan.items():
        c=p[0] if p else None
        if c and c[0]=='if': c=c[1+rec.get(x,0)%2]
        if c and x in C: out[x]=c
    return out
def valid(C,cmd):
    claim={}; t={}
    for x,c in cmd.items():
        if c[0]=='q': t[x]=(x,)
        elif c[0]=='c' and x+1 in C: t[x]=(x,x+1)
    for xs in t.values():
        for y in xs: claim[y]=claim.get(y,0)+1
    return {x:xs for x,xs in t.items() if all(claim[y]==1 for y in xs)}
def chains(C,t):
    """groups of tests joined by links; followed from test to test, no global order is used"""
    owner={y:x for x,xs in t.items() for y in xs}; seen=set(); out=[]
    for x in t:
        if x in seen: continue
        todo=[x]; seen.add(x); g=[]
        while todo:
            a=todo.pop(); g.append(a)
            for y in t[a]:
                if C[y][0]=='l':
                    o=owner.get(partner(C,y))
                    if o is not None and o not in seen: seen.add(o); todo.append(o)
        out.append(g)
    return out
def moves(C,cmd):
    want={x:x+(1 if c[0]=='R' else -1) for x,c in cmd.items() if c[0] in 'RL'}
    want={x:y for x,y in want.items() if y not in C}; n={}
    for y in want.values(): n[y]=n.get(y,0)+1
    return {x:y for x,y in want.items() if n[y]==1}
def tick(S,pick,order=sorted):
    """S = (contents, records, plans, tapes); pick(x,shares) uses the digit now at the surface of place x"""
    C,rec,plan,tape=[dict(s) for s in S]; cmd=commands(C,rec,plan); start=dict(C); t=valid(C,cmd); new={}
    for g in chains(C,t):
        for x in order(g): new[x]=(question if cmd[x][0]=='q' else comparison)(C,x,cmd[x][1],pick)
    rec.update(new); mv=moves(start,cmd); at=lambda x: mv.get(x,x)
    D={}; R={x:r for x,r in rec.items() if x not in start}
    for x,c in C.items():
        if c[0]=='l': p=partner(C,x); c=('l',c[1],column(at(p)-at(x)))
        D[at(x)]=c; R[at(x)]=rec.get(x,0)
    for x in mv: 
        if x not in mv.values(): R[x]=0
    plan={x:p[1:] for x,p in plan.items() if len(p)>1}
    tape={x:(new.get(x,0),)+tape.get(x,()) for x in set(tape)|set(new)|set(start)}
    return D,R,plan,tape
def mutual(C):
    for x,c in C.items():
        if c[0]=='d':
            if c[1] not in L: return False
        else:
            p=x+number(c[2])
            if p==x or p not in C or C[p][0]!='l' or C[p][1]!=tr(c[1]) or p+number(C[p][2])!=x or c[1] not in REL: return False
    return True
def linked(a,b,r): return {a:('l',r,column(b-a)),b:('l',tr(r),column(a-b))}
# ---- running it: with given digits, or exactly over all digit values
def by_digits(dig,t):
    def pick(x,k):
        u=dig[x][t]; v=0
        while u>=k[v]: u-=k[v]; v+=1
        return v
    return pick
def run(C,plan,T,view,order=sorted,rec=None):
    """exact chances of the visible histories (view of the state after each tick), digits unmet and even"""
    out={}; path=[]
    while True:
        i=[0]; w=[1]
        def pick(x,k):
            if i[0]==len(path): path.append([j for j,n in enumerate(k) if n][::-1])
            v=path[i[0]][-1]; i[0]+=1; w[0]*=F(k[v],100); return v
        S=(C,rec or {},{x:tuple(p) for x,p in plan.items()},{}); h=[]
        for t in range(T): S=tick(S,pick,order); h.append(view(S))
        h=tuple(h); out[h]=out.get(h,0)+w[0]
        while path and len(path[-1])==1: path.pop()
        if not path: return out
        path[-1].pop()
def see(xs): return lambda S: tuple((x in S[0],S[1].get(x,0),S[3].get(x,())[:1]) for x in xs)
