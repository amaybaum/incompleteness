"""Small exact counts for the supplement. No new construction: existing candidates of the record, plus one three-coin example."""
import sys
from itertools import product, permutations
from fractions import Fraction as Q
from collections import Counter
bad=0
def say(n,ok,e=''):
    global bad; bad+=not ok; print(('ok   ' if ok else 'FAIL ')+n,e)

print('== 1 three-valued reciprocal bodies under stronger observers ==')
# state (q1,p1,q2,p2,...), values 0..d-1. Start: q=0 known, p unknown.
def gens(n,d,cond):
    G=[]
    def add(nm,g): G.append((nm,g))
    for i in range(n): add('T%d'%(i+1),lambda s,i=i:s[:2*i]+(s[2*i+1],-s[2*i]%d)+s[2*i+2:])
    for i,j in permutations(range(n),2):
        def rd(s,i=i,j=j):
            s=list(s); s[2*j]=(s[2*j]+s[2*i])%d; s[2*i+1]=(s[2*i+1]-s[2*j+1])%d; return tuple(s)
        add('R%d%d'%(i+1,j+1),rd)                                      # j's q gains q_i; i's p is kicked by p_j
    if cond:
        for i,j,k in permutations(range(n),3):
            if i<j:
                def c(s,i=i,j=j,k=k):
                    s=list(s); a,b,p=s[2*i],s[2*j],s[2*k+1]
                    s[2*k]=(s[2*k]+a*b)%d; s[2*i+1]=(s[2*i+1]-b*p)%d; s[2*j+1]=(s[2*j+1]-a*p)%d; return tuple(s)
                add('C%d%d%d'%(i+1,j+1,k+1),c)
    return G
def guess(S,n): return max(Q(max(Counter((s[2*i],s[2*i+1]) for s in S).values()),len(S)) for i in range(n))
def search(n,d,cond,cap):
    st=frozenset(s for s in product(range(d),repeat=2*n) if not any(s[0::2])); G=gens(n,d,cond)
    allst=list(product(range(d),repeat=2*n)); tab=[(nm,{s:g(s) for s in allst}) for nm,g in G]
    for nm,t in tab: assert len(set(t.values()))==len(allst)
    seen={st:()}; layer=[st]; best=(guess(st,n),())
    while layer and len(seen)<cap:
        new=[]
        for S in layer:
            for nm,t in tab:
                R=frozenset(t[s] for s in S)
                if R in seen: continue
                seen[R]=seen[S]+(nm,); new.append(R); k=guess(R,n)
                if k>best[0]: best=(k,seen[R])
                if k==1: return len(seen),best,'found'
        layer=new
    return len(seen),best,'complete' if not layer else 'stopped'
r=search(2,3,False,10**5); say('2 bodies, linear contacts, complete: best guess of (q,p) stays 1/3',r[2]=='complete' and r[1][0]==Q(1,3),str(r[0])+' situations')
r=search(3,3,False,10**5); say('3 bodies, linear contacts, complete: best guess stays 1/3',r[2]=='complete' and r[1][0]==Q(1,3),str(r[0])+' situations')
G=dict(gens(3,3,True)); S=[s for s in product(range(3),repeat=6) if not any(s[0::2])]
word=('T1','R12','C123','C132','R21','R12','C123')                       # found by search
for nm in word: S=[G[nm](s) for s in S]
say('3 bodies with the conditional contact q3 += q1*q2 (matching kicks): after seven contacts q and p of one body are certain',guess(S,3)==1,str(word))
# look at the record's q; kick=True: the record's p is renewed
def looks(d,kick):
    G=dict(gens(2,d,False)); S0=frozenset(s for s in product(range(d),repeat=4) if s[0]==0 and s[2]==0)
    L=[S0]                                                             # body 1, record 2
    def act(nm): return [frozenset(G[nm](s) for s in S) for S in L]
    for nm in ('T1','R12','look','T1','R12','look'):
        if nm!='look': L=act(nm); continue
        N=[]
        for S in L:
            for v in {s[2] for s in S}:
                X={s for s in S if s[2]==v}
                if kick: X={(a,b,c,e) for a,b,c,_ in X for e in range(d)}
                N.append(frozenset(X))
        L=N
    return min(len({(s[0],s[1]) for s in S}) for S in L),max(len({(s[0],s[1]) for s in S}) for S in L)
for d in (2,3):
    a,b=looks(d,False),looks(d,True)
    say('%d values: look without kick and reuse of the record: contents left possible; with a renewing look'%d,a==(1,1) and b==(d,d),str((a,b)))
V=list(product(range(3),repeat=4))
say('the three comparisons add up to 0 for every content, before any contact',all(((x1-x2)+(p1+p2)-(x1-x2+p1+p2))%3==0 for x1,p1,x2,p2 in V))

print('== 2 odd ledger: would-be answers and answers actually read, two bodies ==')
L='XYZ'
def run(a,s,b,t,odd,order,push):
    """bodies prepared a=s, b=t; comparisons asked in the given order; push digits +-1. Two comparisons settled fix the third."""
    got={}; known={a:s*t} if a==b else {}
    for c,h in zip(order,push):
        if c in known: got[c]=known[c]
        else: got[c]=h; known[c]=h
        if len(known)==2:
            c3=next(x for x in L if x not in known); m=1
            for x in known.values(): m*=x
            known[c3]=m*(-1 if odd else 1)
    return got
P=list(product(L,(1,-1),L,(1,-1)))
for odd in (True,False):
    ok=all(run(a,s,b,t,odd,o,h)['X']*run(a,s,b,t,odd,o,h)['Y']*run(a,s,b,t,odd,o,h)['Z']==(-1 if odd else 1) for a,s,b,t in P for o in permutations(L) for h in product((1,-1),repeat=3))
    n=m=like=0
    for a,s,b,t in P:
        for h in (1,-1):                                               # the next contact's push, whatever is asked
            w=1
            for c in L: w*=run(a,s,b,t,odd,(c,),(h,))[c]
            n+=1; m+=w==-1; like+=(a==b and w==-1)
    print('   rule',('odd' if odd else 'even')+': product of answers read has the sign of the rule in all runs:',ok,'; product of the three would-be first answers is -1 in',m,'of',n,'cases; of the 24 with equal letters it is -1 in',like)
    bad+=not ok
    k=[run(a,s,b,t,odd,('X',),(h[0],))['X']*run(a,s,b,t,odd,('Y',),(h[1],))['Y']*run(a,s,b,t,odd,('Z',),(h[2],))['Z'] for a,s,b,t in P for h in product((1,-1),repeat=3)]
    say('with three separate pushes the would-be product is -1 in half of the cases too',k.count(-1)*2==len(k),str((k.count(-1),len(k))))
say('the would-be first answers are the same under the odd and the even rule',all(run(a,s,b,t,True,(c,),(h,))==run(a,s,b,t,False,(c,),(h,)) for a,s,b,t in P for c in L for h in (1,-1)))

if len(sys.argv)>1:                                                     # folder of the original ledger program (line Q of the round before)
    sys.path.insert(0,sys.argv[1]); import ledger; N=dict(X=1,Z=2,Y=3); same=True
    for odd in (True,False):
        for (a,s,b,t),o,h in product(P,permutations(L),product((1,-1),repeat=3)):
            G=ledger.Ledger(2,1 if odd else 0); G.E=[((N[a],0),int(s<0)),((0,N[b]),int(t<0))]
            g={c:1-2*G.ask((N[c],N[c]),int(k<0))[0] for c,k in zip(o,h)}; same&=g==run(a,s,b,t,odd,o,h)
    say('the same answers as the original ledger program, odd and even, all cases',same)
print('== 3 three coins that always agree; a contact turns coins 1 and 2 over ==')
S=[(b,b,b) for b in (1,-1)]; A=[(-x,-y,z) for x,y,z in S]
law=lambda R,f:Counter(f(r) for r in R)
say('changed in every run',all(x!=y for x,y in zip(S,A)))
say('each coin alone, and the pair 1,2 together: same law',all(law(S,f)==law(A,f) for f in (lambda r:r[0],lambda r:r[1],lambda r:r[2],lambda r:(r[0],r[1]))))
say('coin 1 beside coin 3: average of the product 1 before, -1 after',(sum(r[0]*r[2] for r in S),sum(r[0]*r[2] for r in A))==(2,-2))

print('== 4 the list of 96 contents: pairs of answers ==')
ctx=[(0,1,2),(3,4,5),(6,7,8),(0,3,6),(1,4,7),(2,5,8)]; want=[-1,-1,-1,1,1,1]; R=[]
for v in product((1,-1),repeat=9):
    w=[c for c in range(6) if v[ctx[c][0]]*v[ctx[c][1]]*v[ctx[c][2]]!=want[c]]
    if len(w)==1: R.append((v,w[0]))
ok=True; kept=0
for c in range(6):
    U=[]
    for v,c0 in R:
        u=[v[i] for i in ctx[c]]
        if c==c0: u[2]=-u[2]; kept+=1
        U.append((u,[v[i] for i in ctx[c]]))
    for i,j in ((0,1),(0,2),(1,2)): ok&=Counter((u[i],u[j]) for u,_ in U)==Counter((x[i],x[j]) for _,x in U)==Counter({k:24 for k in product((1,-1),repeat=2)})
say('in each run every pair of answers has the law it has for the undisturbed contents',ok)
ans=lambda c,kicked:Counter(tuple(-v[i] if kicked and c==c0 and n==2 else v[i] for n,i in enumerate(ctx[c])) for v,c0 in R)
say('the three answers of a run together do NOT have the law of the three first answers, in any of the six runs',all(ans(c,1)!=ans(c,0) for c in range(6)))
N=Counter(sum(v[c[0]]*v[c[1]]*v[c[2]]!=w for c,w in zip(ctx,want)) for v in product((1,-1),repeat=9))
say('every list of nine first answers breaks an odd number of the six rules',sorted(N.items())==[(1,96),(3,320),(5,96)],str(sorted(N.items())))
say('whoever held the first-asked answers would find a change in 1/6 of the runs of each kind on average',Q(kept,6*96)==Q(1,6))
print('== 5 pilot-wave toy of B1 stage 2 (pair wave, A asked first), places of the lumps known ==')
D=[Q(2*i+1,20) for i in range(10)]; dot=lambda u,v:sum(Q(a)*b for a,b in zip(u,v))
A0,A1,B0,B1=(0,0,1),(1,0,0),(Q(3,5),0,Q(4,5)),(-Q(3,5),0,Q(4,5))
def prod_(a,b,d,e):
    r=1 if d<Q(1,2) else -1; return r*(1 if e<(1+r*dot(a,b))/2 else -1)
Sde=[prod_(A0,B0,d,e)+prod_(A0,B1,d,e)+prod_(A1,B0,d,e)-prod_(A1,B1,d,e) for d in D for e in D]
say('even spread of places: mean S = 14/5; single places give S between -2 and 4',(Q(sum(Sde),100),min(Sde),max(Sde))==(Q(14,5),-2,4),str(sorted(Counter(Sde).items())))
print('   (law M and world W draw the same chances 1/2 + r d.a/2 from a digit, so the same count holds for their fixed digits)')
ax=[(0,0,1),(0,0,-1),(1,0,0),(-1,0,0),(0,1,0),(0,-1,0)]; m=n=0
for a,b in product(ax,repeat=2):
    for i in range(40):
        w=1
        for c in range(3): w*=1 if Q(2*i+1,80)<Q(1+a[c]*b[c],2) else -1
        n+=1; m+=w==-1
say('one lump place for three separate devices XX, YY, ZZ: product of the would-be answers is -1 in half of the cases',2*m==n,str((m,n)))
print('== 6 world W: the comparison that reads XX, YY and ZZ is one contact ==')
def det(M): return sum(M[0][i]*(M[1][(i+1)%3]*M[2][(i+2)%3]-M[1][(i+2)%3]*M[2][(i+1)%3]) for i in range(3))
REL=[M for p in permutations(range(3)) for s in product((1,-1),repeat=3) for M in [tuple(tuple(s[i] if p[i]==j else 0 for j in range(3)) for i in range(3))] if det(M)==-1]
dg=[M for M in REL if all(M[i][i] for i in range(3))]
say('24 relations; the 4 that speak of all three are the results of one command, and each has the product -1',len(REL)==24 and len(dg)==4 and all(M[0][0]*M[1][1]*M[2][2]==-1 for M in dg))
if len(sys.argv)>1:
    top=-9
    for s,u,d,e in product((0,1),repeat=4):
        E={}
        for a,b in product((1,2),repeat=2):
            G=ledger.Ledger(2); G.ask((1,1),s); G.ask((2,2),u); E[a,b]=(-1)**(G.ask((a,0),d)[0]+G.ask((0,b),e)[0])
        for x in ((1,1),(1,2),(2,1),(2,2)): top=max(top,sum(E.values())-2*E[x])
    say('original ledger program, one linked pair, pushes fixed: S reaches 4',top==4)
print('all as expected' if not bad else '%d FAILED'%bad); sys.exit(bad)
