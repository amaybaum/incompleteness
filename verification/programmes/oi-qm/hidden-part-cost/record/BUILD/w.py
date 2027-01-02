import itertools,random,sys
from fractions import Fraction as Fr
from collections import Counter,defaultdict
L=41
class W:  # law; every cell has the same registers
    def __init__(s,N,k,links=True): s.N,s.k,s.links=N,k,links
    def F(s,c):  # result of cell c, a function of its own registers only
        sec = c['e'] or (c['m'] and c['role'])
        if not sec: return c['u']%2
        return (c['u']+(c['s']-1)*(c['m']-1)+(1 if c['n']<s.k else 0))%2
    def layers(s,C,d):
        P=[i for i in range(len(C)) if C[i]['kind']==0];O=[i for i in range(len(C)) if C[i]['kind']==1]
        T=lambda:[(i,o) for i in P for o in O if C[i]['x']==C[o]['x']]
        def move():
            for c in C:c['x']=(c['x']+d*c['v'])%L
        def prep():
            for i in P[::d]:
                for j in P[::d]:
                    if i<j and C[i]['x']==C[j]['x']:
                        if s.links: C[i]['l']=(C[i]['l']+d*(j+1))%(len(C)+1);C[j]['l']=(C[j]['l']+d*(i+1))%(len(C)+1)
                        C[j]['u']=(C[j]['u']+d*C[i]['u'])%2;C[j]['n']=(C[j]['n']+d*C[i]['n'])%s.N
        def early():
            for i,o in T(): C[i]['e']=(C[i]['e']+(C[i]['m']!=0))%2
        def sett():
            for i,o in T(): C[i]['s']=(C[i]['s']+d*(1+C[o]['plan'](C[o]['mem'])))%3
        def link():
            for i,o in T():
                if 0<C[i]['l']<=len(C) and C[i]['l']-1!=i: C[C[i]['l']-1]['m']=(C[C[i]['l']-1]['m']+d*C[i]['s'])%3
        def res():
            add=[(i,1+s.F(C[i])) for i,o in T()]
            for i,a in add:C[i]['y']=(C[i]['y']+d*a)%3
        def copy():
            for i,o in T(): C[o]['mem'][C[i]['slot']]=(C[o]['mem'][C[i]['slot']]+d*C[i]['y'])%3
        def clear(): pass
        A=[move,prep,early,sett,link,res,copy]
        for f in (A if d==1 else A[::-1]): f()
def cell(x,v,**k):
    c=dict(kind=0,x=x,v=v,l=0,u=0,n=0,role=0,s=0,m=0,e=0,y=0,slot=0,mem=None,plan=None);c.update(k);return c
def snap(C): return [(c['x'],c['l'],c['u'],c['n'],c['s'],c['m'],c['e'],c['y'],tuple(c['mem'] or ())) for c in C]
def world(hid,planA,planB,tA,tB):
    C=[]
    for j,(u,n) in enumerate(hid):   # pair j meets at x=20 at tick 1+4j
        C.append(cell(20+1+4*j,-1,u=u,n=n,role=0,slot=j));C.append(cell(20-1-4*j,+1,role=1,slot=j))
    # after meeting: cell A runs left, B right.  observers rest: A's observer meets pair j at tick 1+4j+tA
    C.append(cell((20-tA)%L,0,kind=1,mem=[0]*len(hid),plan=planA));C.append(cell((20+tB)%L,0,kind=1,mem=[0]*len(hid),plan=planB))
    return C
def run(w,C,T):
    a=snap(C)
    for _ in range(T): w.layers(C,1)
    out=(tuple(C[-2]['mem']),tuple(C[-1]['mem']))
    for _ in range(T): w.layers(C,-1)
    assert snap(C)==a,"not reversible"
    return out
def single(w,hidden,tA,tB,T=16):
    P={}
    for a,b in itertools.product((0,1),repeat=2):
        c=Counter()
        for h in hidden: c[run(w,world([h],lambda m,a=a:a,lambda m,b=b:b,tA,tB),T)]+=1
        P[a,b]={(k[0][0]-1,k[1][0]-1):Fr(v,len(hidden)) for k,v in c.items()}
    return P
def S(P):
    E={k:sum(v*(-1)**(y[0]+y[1]) for y,v in p.items()) for k,p in P.items()}
    return max(abs(sum(E.values())-2*E[k]) for k in E)
def sig(P):
    A=lambda a,b:sum(v for y,v in P[a,b].items() if y[0]==0);B=lambda a,b:sum(v for y,v in P[a,b].items() if y[1]==0)
    return max([abs(A(a,0)-A(a,1)) for a in(0,1)]+[abs(B(0,b)-B(1,b)) for b in(0,1)])
if __name__=="__main__":
    H=lambda N:[(u,n) for u in(0,1) for n in range(N)]
    for nm,N,k,lk in(("quantum rule",198,29,True),("stronger rule",3,0,True),("no link",198,29,False)):
        Ps=[single(W(N,k,lk),H(N),*t) for t in((5,9),(9,5),(7,7))]
        print(nm,": S",[f"{S(P)}={float(S(P)):.6f}" for P in Ps],"signal",[str(sig(P)) for P in Ps],"same chances in all 3 orders",Ps[0]==Ps[1]==Ps[2])
    P=single(W(198,29),[(0,n) for n in range(198)],5,9);print("CONTROL u known: signal",sig(P))
    w=W(198,29);d=sum(run(w,world([h],lambda m:1,lambda m:1,5,9),16)!=run(w,world([h],lambda m:1,lambda m:1,9,5),16) for h in H(198));print("single hidden states whose results change with the order (a=b=1):",d,"of",396)
    # nonsense states: reversible?
    random.seed(1);w=W(7,1)
    for z in range(3000):
        C=[cell(random.randrange(6),random.choice((-1,0,1)),l=random.randrange(7),u=random.randrange(2),n=random.randrange(7),role=random.randrange(2),s=random.randrange(3),m=random.randrange(3),e=random.randrange(2),y=random.randrange(3),slot=random.randrange(2)) for _ in range(4)]
        C+=[cell(random.randrange(6),random.choice((-1,0,1)),kind=1,mem=[random.randrange(3),random.randrange(3)],plan=lambda m:(m[0]*m[1])%2) for _ in range(2)]
        run(w,C,5)
    print("3000 nonsense states: reversible")
    # two pairs, adaptive
    strat=[(a,f) for a in(0,1) for f in itertools.product((0,1),repeat=2)]
    plan=lambda s:(lambda m:s[0] if m[0]==0 else s[1][m[0]-1])
    for order in((5,5),(5,12),(12,5)):
        A=defaultdict(set);B=defaultdict(set);w=W(7,1);full={}
        for sa in strat:
            for sb in strat:
                c=Counter(run(w,world([h,g],plan(sa),plan(sb),*order),20) for h in H(7) for g in H(7))
                a=Counter();b=Counter()
                for (x,y),v in c.items():a[x]+=v;b[y]+=v
                A[sa].add(tuple(sorted(a.items())));B[sb].add(tuple(sorted(b.items())));full[sa,sb]=c
        base=full if order==(5,5) else base
        print("two pairs, order",order,": different views of one side over the other's 8 plans (1 = no signal)",max(map(len,A.values())),max(map(len,B.values())),"joint chances equal to (5,5):",full==base,"; states whose results differ from (5,5) can still exist")
    # cheaper rule
    N=29;K=12;tot=Counter();E={}
    for a,b in itertools.product((0,1),repeat=2):
        e=0
        for n in range(N):
            for al,be in itertools.product((0,1),repeat=2):
                z=a*b if n<K else (a*(be^1)+b*(al^1)+al*be+al+be+1)%2
                if n>=K: assert z==(a*b+((a,b)==(al,be)))%2
                e+=(-1)**z
        E[a,b]=Fr(e,4*N)
    s=sum(E.values())-2*E[1,1];print("cheaper rule S",s,float(s),"digits travelling on average",Fr(K,N),float(Fr(K,N)),E)
    print("link linear in the settings: largest S over all tables", max(abs(sum((-1)**((p*a+q*b+r)%2)*(-1 if (a,b)==t else 1) for a in(0,1) for b in(0,1))) for p in(0,1) for q in(0,1) for r in(0,1) for t in itertools.product((0,1),repeat=2)))
