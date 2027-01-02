import itertools as I, math
from collections import defaultdict
F=__import__('fractions').Fraction
# 1. all tables
tab=[];c=defaultdict(int)
for v in I.product((1,-1),repeat=8):
    A=v[:4];B=v[4:]; E=[A[i]*B[i] for i in range(4)]; S=E[0]+E[1]+E[2]-E[3]   # index 2a+b
    loc=A[0]==A[1] and A[2]==A[3] and B[0]==B[2] and B[1]==B[3]; c[loc,S]+=1
print('1 tables (local,S):count',dict(c))
for n in(2,3,4,6,10,30): print('  chained, n questions: quantum non-local part >=',round(1-2*n*math.sin(math.pi/4/n)**2,4),end=';')
print()
# 2. link world. cells
class W:
    def __init__(s,x,p): s.x=x;s.p=p
    def cp(s,a,b): s.x[b]^=s.x[a]; s.p[a]^=s.p[b]
    def turn(s,a): s.x[a],s.p[a]=s.p[a],s.x[a]
    def link(s,a,b,y,on=1):
        if on: s.x[y]^=s.x[a]&s.x[b]; s.p[a]^=s.x[b]&s.p[y]; s.p[b]^=s.x[a]&s.p[y]
def run(names,known,plan,show):
    dig=[(t,n) for n in names for t in 'xp']; fr=[d for d in dig if d not in known]; out=defaultdict(int);N=0
    for v in I.product((0,1),repeat=len(fr)):
        D=dict(known);D.update(zip(fr,v)); w=W({n:D['x',n] for n in names},{n:D['p',n] for n in names})
        st=(w.x.get('R'),w.p.get('R')); plan(w); out[tuple(w.x[s] for s in show),st]+=1;N+=1
    return out,N
def pair(w): w.cp('u','y')    # u: p known 0, x=m unknown ; y: x=0
base={('p','u'):0,('x','y'):0}
def chsh(on):
    S=0;ns=set()
    for a in(0,1):
        for b in(0,1):
            def pl(w): pair(w);w.link('a','b','y',on)
            o,N=run(['a','b','u','y'],{**base,('x','a'):a,('x','b'):b},pl,['u','y'])
            E=sum((-1)**(k[0][0]^k[0][1])*F(n,N) for k,n in o.items()); S+=E*(-1 if a&b else 1)
            ns.add((a,b,sum(F(n,N) for k,n in o.items() if k[0][0]),sum(F(n,N) for k,n in o.items() if k[0][1])))
    return S,all(t[2]==t[3]==F(1,2) for t in ns)
print('3 S and all single chances 1/2: link',chsh(1),'no link',chsh(0))
def sig(kn,plan,show,names):
    P=[]
    for a in(0,1):
        o,N=run(names,{**base,**kn,('x','a'):a},plan,show); d=defaultdict(F)
        for k,n in o.items(): d[k[0]]+=F(n,N)
        P.append(d)
    return sum(abs(P[0][k]-P[1][k]) for k in set(P[0])|set(P[1]))/2
nm=['a','b','b2','u','y','d','d2','E','E2']
def once(w): pair(w); w.link('a','b','y'); w.cp('y','d')
def twice(w): pair(w); w.link('a','b','y'); w.cp('y','d'); w.link('a','b2','y'); w.cp('y','d2')
def showfirst(w): pair(w); w.cp('y','d'); w.link('a','b','y'); w.cp('y','d2')
def kick(cov):
    def f(w):
        pair(w); w.turn('y');w.cp('y','d');w.turn('y')
        if cov: w.cp('b','E');w.cp('a','E2')
        w.link('a','b','y'); w.turn('b');w.cp('b','d2')
    return f
def twicecov(w):
    pair(w);w.cp('b','E');w.cp('a','E2');w.link('a','b','y');w.cp('y','d');w.link('a','b2','y');w.cp('y','d2')
z={('x','d'):0,('x','d2'):0}
print('4 difference B sees between a=0 and a=1: once',sig({**z,('x','b'):1},once,['d'],nm),'twice',sig({**z,('x','b'):0,('x','b2'):1},twice,['d','d2'],nm),
 'show first',sig({**z,('x','b'):1},showfirst,['d','d2'],nm),'kick on own setting',sig({**z,('p','b'):0},kick(0),['d','d2'],nm),'same, covered',sig({**z,('p','b'):0},kick(1),['d','d2'],nm),'twice, covered',sig({**z,('x','b'):0,('x','b2'):1},twicecov,['d','d2'],nm))
# 5 record as setting
def judge(on1,on2,cov,meet=1):
    names=['R','b','u','y','d']+(['E1','E2','E3','E4'] if cov else [])
    def pl(w):
        pair(w)
        if cov: w.cp('R','E1');w.cp('b','E2')
        w.link('R','b','y',on1); w.cp('R','b')
        if cov: w.cp('R','E3');w.cp('b','E4')
        w.link('R','b','y',on2); w.cp('R','b')
        if meet: w.cp('u','y')
        w.turn('R'); w.cp('R','d')
    o,N=run(names,{**base,('x','b'):0,('x','d'):0},pl,['y','d'])
    g=defaultdict(dict)
    for (s,st),n in o.items(): g[s][st]=n
    return F(sum(sum(q.values()) for q in g.values() if len(q)==1),N),F(sum(max(q.values()) for q in g.values()),N)
print('5 (certain, best guess): link',judge(1,1,0),'covered',judge(1,1,1),'no link',judge(0,0,0),'one of two acts',judge(1,0,0),judge(0,1,0),'wings do not meet',judge(1,1,0,0))
