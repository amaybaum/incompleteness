"""Opponent of line B, own programs for the one-body test. Places 0..5 (60 degrees each); all weights exact."""
from fractions import Fraction as F
from itertools import product,combinations
H,Q=F(1,2),F(1,4)
yes=lambda x,t:(x-t+1)%6<3
def cl(c): return {(c-1)%6:Q,c%6:H,(c+1)%6:Q}
def ev(t): d={}; [d.__setitem__(x,d.get(x,0)+p/2) for c in(t,t+3) for x,p in cl(c).items()]; return d
def tv(a,b): return sum(abs(a.get(k,0)-b.get(k,0)) for k in set(a)|set(b))/2
def indep(ms):
    r={():F(1)}
    for m in ms: r={s+(x,):p*q for s,p in r.items() for x,q in m.items()}
    return r
def touch(s,i,j,t,k,lossy):           # ball i read along t by ball j turned by k
    a=yes(s[i],t); l=list(s); y=(s[j]+k)%6; l[i]=y if a else (y+3)%6; l[j]=None if lossy else s[i]; return a,tuple(l)
print("1  changes of answer 0-60, 60-120, 0-120:",*(1-sum(p for x,p in cl(a).items() if yes(x,b)) for a,b in((0,1),(1,2),(0,2))))
c=lambda a,b:1-2*(1-sum(p for x,p in cl(a).items() if yes(x,b)))
print("   three-time sum of Leggett and Garg, C01+C12-C02 =",c(0,1)+c(1,2)-c(0,2),"(undisturbed values: at most 1; quantum maximum 3/2)")
# undo, one-to-one marks
def undo(m,N):
    d=F(0)
    for s,p in indep([m,cl(1),cl(2)]).items():
        a,x=touch(s,0,1,1,0,0)
        for _ in range(N-1): _,x=touch(x,0,1,1,0,0)
        assert x==s; b,_=touch(x,0,2,2,0,0); d+=p*(a!=b)
    return d
print("2  one-to-one marks, answer kept, six equal contacts in all, then 120: even-0",undo(ev(0),6),"even-60",undo(ev(1),6))
m={}; o=indep([ev(0),cl(1)])
for s,p in o.items(): x=touch(s,0,1,1,0,0)[1]; m[x]=m.get(x,0)+p
print("   unused reading, body and used device, difference of spreads:",tv(o,m))
# one clean copy is not an act of this world: what the only contact does to the pointer ball
d=sum(p for s,p in indep([ev(0),cl(1),cl(1)]).items() for a,x in[touch(s,0,1,1,0,0)] for b,y in[touch(x,1,2,1,0,0)] if (y[0],y[1])!=(x[0],x[1]))
ok=all(touch(x,1,2,1,0,0)[0]==a for s in product(range(6),repeat=3) for a,x in[touch(s,0,1,1,0,0)])
print("   if the answer is read from the used ball by a third ball: right answer always:",ok,"; the used ball's mark is moved in",d,"of the runs")
print("3  eight lists of answers: can the body keep a memory of its old contents, unseen by all later readings?")
pats=list(product((1,0),repeat=3)); ch={(0,1):F(3,4),(1,2):F(3,4),(0,2):Q}; pr=lambda q,m:ch[min(q,m),max(q,m)]
def fam(q,s,c):                       # spread over lists with answer s along q and right chances; one free number c
    a,b=[m for m in range(3) if m!=q]; u,v=pr(q,a),pr(q,b)
    w={(s,s):c,(s,1-s):u-c,(1-s,s):v-c,(1-s,1-s):1-u-v+c}; r={}
    for (x,y),p in w.items():
        l=[0]*3; l[q],l[a],l[b]=s,x,y; r[tuple(l)]=p
    return r
rng={q:(max(F(0),sum(pr(q,m) for m in range(3) if m!=q)-1),min(pr(q,m) for m in range(3) if m!=q)) for q in range(3)}
sup=lambda q,s,c:{l for l,p in fam(q,s,c).items() if p}
small=[S for n in range(1,9) for S in combinations(pats,n) if all(any(sup(q,s,c)<=set(S) for c in(rng[q][0],rng[q][1],(rng[q][0]+rng[q][1])/2)) for q in range(3) for s in(0,1))]
n0=len(small[0]); print("   least number of lists",n0,"in",sum(len(S)==n0 for S in small),"way; range of the free number:",{60*q:(str(a),str(b)) for q,(a,b) in rng.items()})
# law: after answer s along t the new list comes from fam(t,s,c) with c depending on the OLD list beyond the answer
def K(t,l): lo,hi=rng[t]; o=[l[m]==l[t] for m in range(3) if m!=t]; return fam(t,l[t],hi if all(o) else lo)
good=True
for t in range(3):
    for l in pats:
        k=K(t,l); good&=min(k.values())>=0 and all(sum(p for x,p in k.items() if x[m]==l[t])==(1 if m==t else pr(t,m)) for m in range(3))
def run(mu,t,mem=True):
    r={}
    for l,p in mu.items():
        for x,w in K(t,l).items(): r[x]=r.get(x,0)+p*w
    return r
st=fam(0,1,rng[0][1]); j={}
for l,p in st.items():
    for x,w in K(1,l).items(): j[l,x]=j.get((l,x),0)+p*w
A={}; B={}
for (l,x),p in j.items():
    if l[1]==1: d=A if l==(1,1,1) else B; d[x]=d.get(x,0)+p
nA,nB=sum(A.values()),sum(B.values()); A={k:v/nA for k,v in A.items()}; B={k:v/nB for k,v in B.items()}
print("   every new list has the right chances whatever the old one was:",good,"; yet after the SAME answer along 60 the new spreads for two old lists differ by",tv(A,B))
print("4  lossy marks, four balls, all plans; how the count depends on the start")
def closure(start):
    acts=[(i,j,t,k) for i in range(4) for j in range(4) if i!=j for t in range(3) for k in range(6)]
    key=lambda m:frozenset(m.items()); seen={key(start)}; todo=[(start,0)]; depth=0; link=0; kinds=set()
    while todo:
        m,n=todo.pop(); depth=max(depth,n)
        ps=[{} for _ in range(4)]
        for s,p in m.items():
            for i in range(4): ps[i][s[i]]=ps[i].get(s[i],0)+p
        link+=indep(ps)!=m; kinds|={key(p) for p in ps}
        for a in acts:
            if None in next(iter(m))[a[0]:a[0]+1]+next(iter(m))[a[1]:a[1]+1]: continue
            out={}
            for s,p in m.items(): o,x=touch(s,*a,1); out.setdefault(o,{}); out[o][x]=out[o].get(x,0)+p
            for o,x in out.items():
                T=sum(x.values()); x={s:p/T for s,p in x.items()}
                if key(x) not in seen: seen.add(key(x)); todo.append((x,n+1))
    return len(seen),depth,link,len(kinds),max(max(dict(k).values()) for k in kinds if None not in dict(k))
fair={x:F(1,6) for x in range(6)}
for nm,s in(("four balls 'yes along 0'",indep([cl(0)]*4)),("fair body, three prepared balls",indep([fair]+[cl(0)]*3)),("four fair balls",indep([fair]*4)),
            ("four balls with the same unknown mark (linked stock)",{(x,)*4:F(1,6) for x in range(6)})):
    n,d,l,k,mx=closure(s); print(f"   {nm}: {n} states of knowledge, at most {d} readings, {l} with linked balls, {k} kinds of single ball, sharpest single ball: {mx}")
print("   305 = 1 + 4(1+3*5) + 6*36 + 4*6 =",1+4*16+6*36+24)
