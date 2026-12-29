import itertools as I,random,math
from collections import defaultdict as D
from fractions import Fraction as F
# own code: state = dict name->[x,p]; all unknown digits enumerated
def world(names,known,plan,look,wt=lambda s:1):
    un=[(n,k) for n in names for k in(0,1) if (n,k) not in known]; out=D(F); T=0
    for v in I.product((0,1),repeat=len(un)):
        s={n:[known.get((n,0),0),known.get((n,1),0)] for n in names}
        for (n,k),d in zip(un,v): s[n][k]=d
        key=tuple(s['R']) if 'R' in s else None
        r=plan(s); out[r,key]+=1; T+=1
    return {k:c/T for k,c in out.items()}
def C(s,a,b): s[b][0]^=s[a][0]; s[a][1]^=s[b][1]
def L(s,a,b,y): s[y][0]^=s[a][0]&s[b][0]; s[a][1]^=s[b][0]&s[y][1]; s[b][1]^=s[a][0]&s[y][1]
base={('u',1):0,('y',0):0}
def show(s,c,k):  # reading digit k of c: other digit is lost (random): fresh unknown cell cancels in statistics
    r=s[c][k]; s[c][1-k]^=s['Z%d'%show.n][0]; show.n+=1; return r
def tv(names,known,plan):
    P=[]
    for a in(0,1):
        show.n=0; q=D(F)
        def pl(s): show.n=0; C(s,'u','y'); return plan(s)
        for (r,_),c in world(names,{**base,**known,('a',0):a},pl,None).items(): q[r]+=c
        P.append(q)
    return sum(abs(P[0][k]-P[1][k]) for k in set(P[0])|set(P[1]))/2
N=['a','b','c','u','y','Z0','Z1']; b1={('b',0):1}
def once(s): L(s,'a','b','y'); return show(s,'y',0)
def twice(s): L(s,'a','b','y'); r=show(s,'y',0); L(s,'a','c','y'); return r,show(s,'y',0)
def first(s): r=show(s,'y',0); L(s,'a','b','y'); return r,show(s,'y',0)
def kick(s): r=show(s,'y',1); L(s,'a','b','y'); return r,show(s,'b',1)
def kickc(s): r=show(s,'y',1); C(s,'a','e'); C(s,'b','f'); L(s,'a','b','y'); return r,show(s,'b',1)
def twicec(s): C(s,'a','e'); C(s,'b','f'); return twice(s)
z={('e',0):0,('f',0):0}
print('1 once',tv(N,b1,once),'twice',tv(N,{('b',0):0,('c',0):1},twice),'show first',tv(N,b1,first),'kick',tv(N,{('b',1):0},kick),
 'kick cov',tv(N+['e','f'],{('b',1):0,**z},kickc),'twice cov',tv(N+['e','f'],{('b',0):0,('c',0):1,**z},twicec))
# 2 sender knows m: message g, a = g xor m, receiver b=1 sees only y
P=[F(sum((m^((g^m)&1))==1 for m in(0,1)),2) for g in(0,1)]; print('2 sender knows m: strength',abs(P[0]-P[1]))
# 3/4 opening
def op(n,w,cov=0,meet=1):
    tot=D(F)
    for on in I.product((0,1),repeat=n):
        pr=F(1)
        for o in on: pr*=w if o else 1-w
        if not pr: continue
        nm=['R','b','u','y']+(['e','f'] if cov else [])
        # pairs are fresh; the record comes back unchanged except for what the act does -> simulate all digits
        nm=['R','b']+[x+str(i) for i in range(n) for x in 'uy']+(['e','f'] if cov else [])
        kn={('b',0):0}
        for i in range(n): kn[('u%d'%i,1)]=0; kn[('y%d'%i,0)]=0
        if cov: kn.update(z)
        def pl(s):
            r=[]
            for i,o in enumerate(on):
                u,y='u%d'%i,'y%d'%i; C(s,u,y); C(s,'R','b')
                if cov: C(s,'R','e');C(s,'b','f')
                if o: L(s,'R','b',y)
                C(s,'R','b')
                if meet: C(s,u,y)
                r.append(s[y][0])
            return tuple(r),s['R'][1]
        for k,c in world(nm,kn,pl,None).items(): tot[k]+=pr*c
    g=D(dict)
    for (r,st),c in tot.items(): g[r][st]=c
    return float(sum(sum(q.values()) for q in g.values() if len(q)==1)),float(sum(max(q.values()) for q in g.values()))
print('3 link',op(1,F(1)),'none',op(1,F(0)),'covered',op(1,F(1),1),'no meeting',op(1,F(1),0,0))
print('4 w=2/5',[op(n,F(2,5)) for n in(1,2,3)])
# 5 information bound
rng=random.Random(9);h=lambda P:-sum(p*math.log2(p) for p in P if p>0)
bad=bad2=0;top=0
for t in range(3000):
    M=rng.randint(1,3);st=[];mu=[]
    for _ in range(M):   # answers Y[q][a]; orbit under swap / flip keeps every single chance free of a
        T=[[rng.randint(0,1) for a in(0,1)] for q in(0,1)];w=rng.random()
        for f in(0,1):
            st.append([[T[q][a^f] for a in(0,1)] for q in(0,1)]);mu.append(w)
    Z=sum(mu);mu=[m/Z for m in mu];n=len(mu)
    def ch(k):
        out=[]
        for _ in range(n):
            r=[rng.random()**rng.choice((1,5,20)) for _ in range(k)];out.append([v/sum(r) for v in r])
        return out
    A,B=ch(2),ch(3)  # sender's, receiver's knowledge
    enc=[[rng.randint(0,1) for g in(0,1)] for _ in range(2)] if t%2 else [[0,1],[1,0]]
    qs=[rng.randint(0,1) for _ in range(3)]
    sent=0;Hj=0;pr=[sum(mu[i]*B[i][r] for i in range(n)) for r in range(3)]
    for r in range(3):
        c=[sum(mu[i]*B[i][r]*A[i][s]*st[i][qs[r]][enc[s][g]] for i in range(n) for s in(0,1))/pr[r] for g in(0,1)]
        sent+=pr[r]*(h([sum(c)/2,1-sum(c)/2])-sum(h([x,1-x]) for x in c)/2)
    kr=h(pr)-sum(mu[i]*h(B[i]) for i in range(n))
    J=[sum(mu[i]*B[i][r]*A[i][s] for i in range(n)) for r in range(3) for s in(0,1)]
    kj=h(J)-sum(mu[i]*(h(B[i])+h(A[i])) for i in range(n))
    bad+=sent>kj+1e-12;bad2+=sent>kr+1e-12
print('5 sent > joint knowledge:',bad,' sent > receiver knowledge alone:',bad2,'of 3000')
s=2*2**.5;print('6 (S-2)/4',(s-2)/4,'(S-2)/8',(s-2)/8)
