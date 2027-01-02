# independent check of the ring-of-4 conflict, full recurrence; then L x 1 x 1 periodic cubic lattices (own value counted 4 times)
import itertools, math
def F(s): return (s+1)//3
def facts(L,q,step,init,rec,others,cells,Tmax,rep):
    out=[]; 
    def lab(rows,C):   # classes of record values seen in C
        m={}; return [m.setdefault(tuple(r[i] for c in C for i in cells[c]),k) for k,r in enumerate(rows)]
    recs=list(itertools.product(range(q),repeat=2)); n=len(cells)
    parts=[([c for c in range(n) if m>>c&1],[c for c in range(n) if not m>>c&1]) for m in range(2**(n-1))]
    for o in itertools.product(range(q),repeat=len(others)):
        rows=[]
        for r in recs:
            s=[0]*init
            for i,v in zip(rec,r): s[i]=v
            for i,v in zip(others,o): s[i]=v
            rows.append(tuple(s))
        r0=rows; X=[];P=[];J=[]; t=0; seen=set()
        while True:
            t+=1; rows=[step(r) for r in rows]
            key=tuple(rows)
            if t>1 and rows==r0: break
            if t>Tmax: rep['capped']=rep.get('capped',0)+1; break
            for C,D in parts:
                a,b=lab(rows,C),lab(rows,D)
                det=lambda l,f:all(recs[k][f]==recs[j][f] for k,j in enumerate(l))
                x=det(a,0) and det(b,0); p=det(a,1) and det(b,1)
                if x:X.append(t)
                if p:P.append(t)
                if x and p:J.append(t)
        out.append((o,X[:3],P[:3],J[:3],t))
    return out
def r4(q):   # latest digits; one step = both colours, i.e. two ticks (also look at the half step by swapping colours)
    def half(c):
        def f(s):
            s=list(s)
            for n in range(4):
                if n%2==c: s[n]=(F(s[(n+1)%4]+s[(n-1)%4])-s[n])%q
            return s
        return f
    a,b=half(1),half(0)
    def st(s):   # s has 5 entries: digits + colour to move
        c=s[4]; v=(a if c==0 else b)(s[:4]); return tuple(v)+(1-c,)
    return st
rep={}
res=facts(4,3,r4(3),5,(0,1),(2,3),[(0,),(1,),(2,),(3,)],20000,rep)
print('ring4 q3 rounded, record sites 0,1; start of 2,3 | x fact times | p fact times | joint | recurrence'); 
for r in res: print(r)
print(rep)
def slab(L,q,rule):
    def st(s):
        u,b=s[:L],s[L:]
        g=(lambda z:(z+1)//3) if rule=='R' else (lambda z:z)
        return tuple((g(4*u[i]+u[(i+1)%L]+u[i-1])-b[i])%q for i in range(L))+tuple(u)
    return st
for L,q in ((2,2),(2,3),(3,2),(3,3),(4,2),(2,4),(2,5)):
    for rule in 'RA':
        rep={}
        o=facts(L,q,slab(L,q,rule),2*L,(0,L),[i for i in range(2*L) if i not in(0,L)],[(i,L+i) for i in range(L)],60,rep)
        x=sum(bool(r[1]) for r in o);p=sum(bool(r[2]) for r in o);s=sum(bool(r[1] and r[2]) for r in o);j=sum(bool(r[3]) for r in o)
        print('Lx1x1',L,'q',q,rule,'starts',len(o),'x',x,'p',p,'both',s,'joint',j,rep,'CONFLICT' if x and p and not s else 'times only' if s and not j else '')
# leftover information on p in cell r after x has been read exactly by 3 or 6 neighbours with unknown present digits
for q in (2,3,4,5,8,16,32,64):
    for k in (3,6):
        d={0:1}
        for _ in range(k):
            e={}
            for a,w in d.items():
                for v in range(q): e[a+v]=e.get(a+v,0)+w
            d=e
        best=0
        for s0 in range(3):
            h=[0]*q
            for a,w in d.items(): h[(a+s0+1)//3%q]+=w
            best=max(best,sum(abs(q*w-q**k) for w in h)/(2*q**(k+1)))
        print('q',q,'unknown neighbours',k,'distance from uniform %.4f'%best,end=' | ')
    print()
