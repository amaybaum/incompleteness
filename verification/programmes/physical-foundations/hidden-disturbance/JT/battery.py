"""One set of tests, put to every candidate that has a rule for the acts used.  Letters 0,1,2 = X,Y,Z; answers +1/-1.
Acts: ('s',i,k) single question; ('c',i,j,k,l) comparison of letter k on i with l on j; ('t',i) quarter turn: X shows the old Y, Y minus the old X.
Finite worlds: exact (Fractions).  World P: samples, M runs, tolerance TOL."""
import sys, itertools as I
from fractions import Fraction as F
from functools import lru_cache
import numpy as np
X,Y,Z=0,1,2; PM=(1,-1); TOL=.09
s=lambda i,k:('s',i,k); c=lambda i,j,k,l=None:('c',i,j,k,k if l is None else l); t=lambda i:('t',i)
class Exact:
    exact=True
    def __init__(w): w.run=lru_cache(None)(w._run)
    def _run(w,start,plan):
        D={((),x):p for x,p in w.init(start).items()}
        for a in plan:
            E={}
            for (r,x),p in D.items():
                for q,b,y in w.act(x,a):
                    k=(r if b is None else r+(b,),y); E[k]=E.get(k,0)+p*q
            D=E
        R={}
        for (r,x),p in D.items(): R[r]=R.get(r,0)+p
        return R
H=F(1,2)
def even(opts): return {o:F(1,len(opts)) for o in opts}
# ---- ledger: the list of all settled words with answers; a word is (x-bits, z-bits); also the wave of the pilot-wave toy on these acts
pc=lambda a:bin(a).count('1')
def sg(a,b):
    (x,z),(u,v)=a,b; k=(pc(x&z)+pc(u&v)-pc((x^u)&(z^v))+2*pc(z&u))%4; return 1 if k==0 else -1
comm=lambda a,b:(pc(a[0]&b[1])+pc(a[1]&b[0]))%2==0
def let(i,k): return ((1<<i) if k in(X,Y) else 0,(1<<i) if k in(Y,Z) else 0)
def mul(f,g): (a,p),(b,q)=f,g; return ((a[0]^b[0],a[1]^b[1]),p*q*sg(a,b))
class Ledger(Exact):
    def init(w,st):
        G={((0,0),1)}
        for i,(k,v) in enumerate(st): G|={mul(g,(let(i,k),v)) for g in G}
        return {frozenset(G):F(1)}
    def act(w,G,a):
        if a[0]=='t':
            i=a[1]; out=set()
            for (x,z),v in G:
                if x>>i&1: v=v*(1 if z>>i&1 else -1); z^=1<<i          # old Y=+ -> X=+ ; old X=+ -> Y=-
                out.add(((x,z),v))
            return [(F(1),None,frozenset(out))]
        q=let(a[1],a[2]) if a[0]=='s' else mul((let(a[1],a[3]),1),(let(a[2],a[4]),1))[0]
        for g,v in G:
            if g==q: return [(F(1),v,G)]
        C=[g for g in G if comm(g[0],q)]
        return [(H,b,frozenset(C+[mul(g,(q,b)) for g in C])) for b in PM]
# ---- reciprocal bits (also B1's linear matter): contents (q,p), X=q, Z=p, Y=qp; the turn is the mirrored one (Z reversed)
class Recip(Exact):
    v=staticmethod(lambda b,k:(b[0],b[0]*b[1],b[1])[k])
    def kick(w,b,k,d): return (b[0],b[1]*d) if k==X else (b[0]*d,b[1]) if k==Z else (b[0]*d,b[1]*d)
    def body(w,k,v): return [b for b in I.product(PM,repeat=2) if w.v(b,k)==v]
    def turn(w,b): return (b[0]*b[1],-b[1])
    def init(w,st): return even(list(I.product(*[w.body(k,v) for k,v in st])))
    def act(w,x,a):
        x=list(x)
        if a[0]=='t': x[a[1]]=w.turn(x[a[1]]); return [(F(1),None,tuple(x))]
        Q=[(a[1],a[2])] if a[0]=='s' else [(a[1],a[3]),(a[2],a[4])]; b=1; o=[]
        for i,k in Q: b*=w.v(x[i],k)
        for d in PM:
            y=list(x)
            for i,k in Q: y[i]=w.kick(y[i],k,d)
            o.append((H,b,tuple(y)))
        return o
# ---- shared coin (AX): signs of the three components; a contact turns what it touches by half a turn about the asked letter, or not: one coin
class Coin(Recip):
    v=staticmethod(lambda b,k:b[k])
    def kick(w,b,k,d): return tuple(b[i] if i==k else b[i]*d for i in range(3))
    def body(w,k,v): return [b for b in I.product(PM,repeat=3) if b[k]==v]
    def turn(w,b): return (b[1],-b[0],b[2])
# ---- B2's local six-run world; singles and turn are my completion (single: read without kick; single and turn clear the memory)
class Six(Exact):
    def init(w,st): return even([tuple((b,None,()) for b in e) for e in I.product(*[Coin.body(None,k,v) for k,v in st])])
    def act(w,x,a):
        x=list(x)
        if a[0]=='t': b=x[a[1]][0]; x[a[1]]=((b[1],-b[0],b[2]),None,()); return [(F(1),None,tuple(x))]
        if a[0]=='s': b=x[a[1]][0]; x[a[1]]=(b,None,()); return [(F(1),b[a[2]],tuple(x))]
        _,i,j,l,m=a; assert l==m; A,pa,ma=x[i]; B,pb,mb=x[j]; A=list(A); ma=dict(ma) if pa==j and pb==i else {}; oth=[k for k in range(3) if k!=l]
        if l not in ma and all(k in ma for k in oth) and A[l]*B[l]!=-ma[oth[0]]*ma[oth[1]]: A[l]*=-1
        r=A[l]*B[l]; ma[l]=r; m2=tuple(sorted(ma.items())); x[i]=(tuple(A),j,m2); x[j]=(B,i,m2); return [(F(1),r,tuple(x))]
# ---- world P, A1's own programs; h=+1 equal twists (even), h=-1 opposite (kick supplied), R=1 remainder handed to a partner
def worldP(h,R,M):
    sys.path.insert(0,sys.path[0]+'/../A1'); import poles as P, remainder as Rm
    class S:
        exact=False
        def __init__(w): w.run=lru_cache(None)(w._run)
        def _run(w,start,plan):
            A=P.AX; st=Rm.W(M,[v*A[k] for k,v in start],R); code=[]
            for a in plan:
                if a[0]=='t':
                    i=a[1]; P.turn(st.S,i,A[2],-np.pi/2); st.ax[i]=st.ax[i][[1,0,2]]; continue
                q=((a[1],A[a[2]]),) if a[0]=='s' else ((a[1],A[a[3]]),(a[2],A[a[4]]))
                if h==1:
                    tt=P.rng.uniform(0,2*np.pi,M); sd=[]
                    for i,n in q: sd.append(st.move(i,n))
                    if len(q)==1: P.turn(st.S,q[0][0],q[0][1],tt); code.append(sd[0])
                    else: P.turn(st.S,q[0][0],q[0][1],tt*sd[1]); P.turn(st.S,q[1][0],q[1][1],tt*sd[0]); code.append(sd[0]*sd[1])
                else: code.append(st.ask(q))
            C=np.array(code).astype(int).T; u,n=np.unique(C,axis=0,return_counts=True)
            return {tuple(int(z) for z in r):k/M for r,k in zip(u,n)}
    return S()
# ---- the battery
def near(w,A,B):
    d=sum(abs(A.get(k,0)-B.get(k,0)) for k in set(A)|set(B))/2; return d==0 if w.exact else d<TOL
def law(w,st,pl,f): 
    R={}
    for r,p in w.run(st,tuple(pl)).items(): k=f(r); R[k]=R.get(k,0)+p
    return R
mean=lambda L:sum(k*p for k,p in L.items())
fx=lambda x:str(x) if isinstance(x,F) else '%.2f'%x
def battery(w,name,singles=True):
    out=[]; say=lambda n,v:out.append((n,v)); last=lambda r:r[-1]
    two=[((a,1),(b,1)) for a in range(3) for b in range(3)]; XX2=((X,1),(X,1)); cmp_=[c(0,1,k) for k in range(3)]
    sure=lambda st,pl,f:all(f(r) for r,p in w.run(st,tuple(pl)).items() if p>(0 if w.exact else .002))
    say('answers repeat (single; comparison, also with a fitting one between)',all(sure(st,[q,q],lambda r:r[0]==r[1]) for st in two for q in [s(0,X),s(0,Z)]+cmp_) and all(sure(st,[p,q,p],lambda r:r[0]==r[2]) for st in two for p in cmp_ for q in cmp_))
    say('X sure, then Z read: mean of X',fx(mean(law(w,((X,1),),[s(0,Z),s(0,X)],last))) )
    fit=True; prods=set()
    for st in (XX2,((X,1),(Z,1)),((Z,1),(Y,1))):
        L=[law(w,st,[cmp_[k] for k in o],lambda r,o=o:tuple(r[o.index(k)] for k in range(3))) for o in I.permutations(range(3))]
        fit&=all(near(w,L[0],x) for x in L); prods|={a*b*d for x in L for (a,b,d),p in x.items() if p>.002}
    say('three comparisons fit (six orders, one law)',fit); say('products XX.YY.ZZ seen',sorted(prods))
    say('gentle, independent, along axes',all(near(w,law(w,st,[q],last),law(w,st,[p,q],last)) for st in two for p in cmp_ for q in cmp_))
    def gentle(pre):
        n=sum(a[0]!='t' for a in pre); return [(''.join('XYZ'[p[3]]*2+'>'+'XYZ'[q[3]]*2)) for p in cmp_ for q in cmp_ if not near(w,law(w,XX2,pre+[q],lambda r:r[:n]+r[-1:]),law(w,XX2,pre+[p,q],lambda r:r[:n]+r[-1:]))]
    say('gentle, linked (after ZZ)',gentle([c(0,1,Z)]) or True)
    if singles: say('gentle, linked and sorted (after ZZ, X1); failing pairs read>asked',gentle([c(0,1,Z),s(0,X)]) or True)
    say('gentle, linked and turned (after ZZ, turn)',gentle([c(0,1,Z),t(0)]) or True)
    bad=[]
    for pre in ([],[c(0,1,Z)]):
        n=len(pre)
        for k,(o,g) in {X:(Y,1),Y:(X,-1),Z:(Z,1)}.items():
            for m in range(3):
                if not near(w,law(w,XX2,pre+[t(0),s(0,k),s(1,m)],lambda r:r[:n]+r[n:]),law(w,XX2,pre+[s(0,o),s(1,m)],lambda r,g=g:r[:n]+(g*r[n],r[n+1]))): bad.append('XYZ'[k]+'XYZ'[m]+('l' if n else 'i'))
    say('quarter turn with Z kept, independent and linked; failures',bad or True)
    def rule(st,pre,far=None):
        n=sum(a[0]!='t' for a in pre); e=[] if far is None else [s(2,far)]; B=[]
        for k in range(3):
            A=law(w,st,pre+[c(0,1,k)]+e,lambda r:r); C=law(w,st,pre+[s(0,k),s(1,k)]+e,lambda r:r[:n]+(r[n]*r[n+1],)+r[n+2:])
            if not near(w,A,C): B.append('XYZ'[k]*2+('' if far is None else 'XYZ'[far]))
        return B
    say('sum rule, independent',[x for st in two for x in rule(st,[])] or True)
    say('sum rule, linked / sorted / turned',sum([rule(XX2,p) for p in ([c(0,1,Z)],[c(0,1,X),c(0,1,Z),c(0,1,Y)],[c(0,1,Z),s(0,X)],[c(0,1,Z),t(0)])],[]) or True)
    X3=((X,1),)*3; two3=[c(0,1,Z),c(1,2,Z)]
    say('sum rule beside a linked third body',sum([rule(X3,two3,f) for f in range(3)],[]) or True)
    g=lambda q:lambda r:(r[0],r[-2]*r[-1])
    say('gentle, overlapping (XXX after ZZ12, then ZZ23); mean before, after',[fx(mean(law(w,X3,p+[s(0,X),c(1,2,X)],lambda r:r[-1]*r[-2]))) for p in ([c(0,1,Z)],two3)])
    say('ZZ12 kept by ZZ23',sure(X3,two3+[c(0,1,Z)],lambda r:r[0]==r[2]))
    T=[mean(law(w,X3,two3+[s(i,l) for i,l in enumerate(L)],lambda r,m=m:r[2]*r[3]*r[4]*m(r[0],r[1]))) for L,m in (((X,X,X),lambda a,b:1),((X,Y,Y),lambda a,b:b),((Y,X,Y),lambda a,b:a*b),((Y,Y,X),lambda a,b:a))]
    zz=sum(mean(law(w,X3,two3+[c(i,j,Z)],lambda r:r[2]*(r[0] if (i,j)==(0,1) else r[1] if (i,j)==(1,2) else r[0]*r[1]))) for i,j in ((0,1),(1,2),(0,2)))
    say('three-body count: XXX, b.XYY, ab.YXY, a.YYX',[fx(x) for x in T]); say('   2XXX+ZZ+ZZ+ZZ, signed (limit 3 or value 5)',fx(2*T[0]+zz)); say('   size of XXX-XYY-YXY-YYX (own contents: at most 2)',fx(max(abs(T[0]+a*T[1]+b*T[2]+d*T[3]) for a in PM for b in PM for d in PM if a*b*d==-1)))
    X4=((X,1),)*4; link=[c(0,1,X),c(0,1,Y),c(0,1,Z),c(2,3,X),c(2,3,Y),c(2,3,Z)]; f=[];W=[]
    for tu in (0,1):
        W.append(sorted({r[-1]*r[-2]*r[-3] for r,p in w.run(X4,tuple(link+[t(0)]*tu+[c(0,2,k) for k in range(3)])).items() if p>.002}))
        for k in range(3):
            o,g=((k,1),({X:Y,Y:X,Z:Z}[k],-1 if k==Y else 1))[tu]
            f.append((1-mean(law(w,X4,link+[t(0)]*tu+[c(0,2,m) for m in range(3)]+[s(1,o),s(3,k)],lambda r:r[6+k]*r[9]*r[10]*r[o]*r[3+k]*g)))/2)
    say('six partner tests, chance of failure (XX YY ZZ, turned XX YY ZZ)',[fx(x) for x in f]); say('   sum (own contents with one constant product: at least 1); products seen straight, turned',(fx(sum(f)),W))
    sil=True
    for pre in ([c(0,1,Z)],[c(0,1,X),c(0,1,Y)],[c(0,1,Z),s(1,X)]):
        n=len(pre)
        for k in range(3):
            L=[law(w,XX2,pre+a+[s(1,k)],lambda r:r[:n]+r[-1:]) for a in ([],[s(0,X)],[s(0,Y)],[s(0,Z)],[t(0)])]; sil&=all(near(w,L[0],x) for x in L)
    say('silent: act on body 1 unseen in singles of linked body 2, also beside old records',sil)
    print('==',name,'(exact)' if w.exact else '(samples)')
    for n,v in out: print('  ',n+':',v)
if __name__=='__main__':
    which=sys.argv[1]
    if which=='exact':
        for n,w in (('ledger; same laws as quantum theory and the pilot-wave toy for these acts',Ledger()),('reciprocal bits = matter of B1',Recip()),('shared coin',Coin()),("B2's local six-run world, singles and turn completed by JT",Six())): battery(w,n)
    else:
        h,R={'even':(1,0),'odd':(-1,0),'handed':(-1,1)}[which]; battery(worldP(h,R,int(sys.argv[2])),'world P, '+which)
