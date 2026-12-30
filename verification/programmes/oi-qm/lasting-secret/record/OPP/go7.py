import sys, functools; sys.path.insert(0,'../BUILD')
import w as B
from layer import *
def tr(o): return ({'t':'H','f':'S'}.get(o[0],'C'),*o[1:])
class Bw:      # adapter: digits as tuples, optional opening acts
    def __init__(s,n,opening): s.n=n; s.op=opening
    def start(s):
        R=[(B.blank(s.n),0,y) for y in range(1<<s.n)]
        for o in s.op: R=[s.act(h,o) for h in R]
        return R
    def shown(s,h): return tuple(h[1]>>c&1 for c in range(s.n))
    def act(s,h,o):
        if o[0]=='d': return s.act(h,o[2]) if h[1]>>o[1]&1 else h
        return B.do(h,tr(o),s.n)
T=lambda a:('t',a); C_=lambda a,b:('c',a,b)
one=[T(0),C_(0,2)]; two=one+[T(1),C_(1,3)]
SD=[(0,1),(2,3)]
for nm,op_,W in(('one pair',one,start(4,[link(4,0,2,'q'),blank(4,1),blank(4,3)])),('two pairs',two,start(4,[link(4,0,2,'q'),link(4,1,3,'q')]))):
    v=Bw(4,op_)
    for mode,L in(('plain',60),('left',12),('free',7)): print(nm,mode,signals(v,4,SD,mode,150,L,W0=W))
v=Bw(4,two)
row=[[T(0),T(1)],[],[T(1),C_(0,1),T(1),T(0),T(1)]]; col=[[T(2)],[T(3)],[C_(2,3),T(2)]]
RA=[lambda x:(x[0],x[1],x[0]^x[1]),lambda x:(x[1],x[0],x[0]^x[1]),lambda x:(x[0],x[1],x[0]^x[1])]; CA=[lambda x:(x[2],x[3],x[2]^x[3]),lambda x:(x[3],x[2],x[2]^x[3]),lambda x:(x[2],x[3],1^x[2]^x[3])]
def game(life): return [sum(p for s,p in run(v,life+row[r]+col[c]).items() if RA[r](s)[c]==CA[c](s)[r]) for r in range(3) for c in range(3)]
rng=random.Random(1); life=[rng.choice([T(c) for c in range(4)]+[C_(*rng.sample(range(4),2))]) for _ in range(1000)]
print('T6 game at start',min(game([])),'after 2000 acts',min(game(life+life[::-1])))
def sheet(r):
    C=collections.Counter()
    for h in v.start():
        for o in r: h=v.act(h,o)
        R=()
        for c in col:
            for o in c: h=v.act(h,o)
            R+=v.shown(h)[2:]
            for o in c[::-1]: h=v.act(h,o)
        C[R]+=1/16
    return C
s=[sheet(r) for r in row]; print('T5 outside notes, game columns: signal between rows',[tv(s[a],s[b]) for a,b in((0,1),(0,2),(1,2))])
u=Bw(2,[]); print('T9 turn, decide, turn: chance of 0',marg(run(u,[T(0),('d',0,T(1)),T(0)]),(0,)))
al={(B.canon(B.blank(2),2),0,y) for y in range(4)}; fr=list(al); ac=B.acts(range(2))
while fr:
    n=[]
    for h in fr:
        for a in ac:
            g=B.do(h,a,2)
            if g not in al: al.add(g); n.append(g)
    fr=n
print('T1 states',len(al),'one-to-one',all(len({B.do(h,a,2) for h in al})==len(al) for a in ac))
print('T8 even start, agreement for the four settings',[sum((-1)**((g[1]&1)^(g[1]>>1&1)) for h in al for g in [functools.reduce(lambda z,o:B.do(z,o,2),pl,h)])/len(al) for pl in([],[('H',0)],[('H',1)],[('H',0),('H',1)])])
bad=lk=tot=0; q=Bw(5,[])
mk=lambda g,k:[rng.choice([T(rng.choice(g)),('f',rng.choice(g)),C_(*rng.sample(g,2)),C_(*rng.sample(g,2))]) for _ in range(k)]
for _ in range(400):
    h=(B.blank(5),0,rng.randrange(32))
    for o in mk([0,1,4],12)+mk([2,3],8): h=q.act(h,o)
    k=q.act(h,mk([0,1,4],1)[0]); m=0b01100; tot+=1
    bad+=(h[1]&m)!=(k[1]&m) or (h[2]&m)!=(k[2]&m); lk+=h[2]!=k[2]
print('unlinked group disturbed',bad,'of',tot,'; reserve of the own group changed',lk)
d=0
for _ in range(300):
    p1,p2=mk([0,1,4],10),mk([2,3],10); y=rng.randrange(32); a=b=(B.blank(5),0,y)
    for o in p1+p2: a=q.act(a,o)
    for o in p2+p1: b=q.act(b,o)
    d+=a!=b
q2=Bw(2,[]); print('order of two unlinked groups matters in',d,'of 300; CONTROL two cells of all pictures',sum(q2.act(q2.act(h,T(0)),T(1))!=q2.act(q2.act(h,T(1)),T(0)) for h in al),'of',len(al))
