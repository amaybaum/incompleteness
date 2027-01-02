"""C2, exact counts (fractions, no rounding, no sampling).
A world is a list of contents and acts; an act gives, for each of the contents, [(chance, answer, new contents)].
'every plan' is decided exactly: the chances of all paths are linear in the spread; their span is closed under putting an act in front, so it is found by finite linear algebra."""
from fractions import Fraction as F
from itertools import product
H=F(1,2)
def rank_add(basis,v):
    v=list(v)
    for p,b in basis:
        if v[p]!=0:
            k=v[p]; v=[x-k*y for x,y in zip(v,b)]
    for p,x in enumerate(v):
        if x!=0:
            v=[y/x for y in v]; basis[:]=[(q,[y-b[p]*w for y,w in zip(b,v)]) for q,b in basis]+[(p,v)]; return True
    return False
class World:
    def __init__(s,contents,acts): s.C=list(contents); s.i={c:n for n,c in enumerate(s.C)}; s.A=acts
    def span(s,names=None):
        "basis of all path chances, for plans made of the acts `names`"
        names=names or list(s.A); one=[F(1)]*len(s.C); B=[]; todo=[one]; rank_add(B,one)
        while todo:
            f=todo.pop()
            for a in names:
                T=[s.A[a](c) for c in s.C]
                for o in sorted({o for t in T for _,o,_ in t}):
                    g=[sum((p*f[s.i[n]] for p,q,n in t if q==o),F(0)) for t in T]
                    if rank_add(B,g): todo.append(g)
        return [b for _,b in B]
    def act(s,mu,a,o=None):
        r=[F(0)]*len(s.C)
        for c,m in zip(s.C,mu):
            if m:
                for p,q,n in s.A[a](c):
                    if o is None or q==o: r[s.i[n]]+=m*p
        return r
    def spread(s,f):
        v=[F(f(c)) for c in s.C]; t=sum(v); return [x/t for x in v]
    def alike(s,B,m,n): return all(sum(x*(p-q) for x,p,q in zip(b,m,n))==0 for b in B)
def tv(m,n): return sum(abs(a-b) for a,b in zip(m,n))/2

print("1. ONE BODY, contents two bits (x,z). Does a law make different spreads alike?")
bits=list(product((0,1),repeat=2))
ordinary={'X':lambda c:[(F(1),c[0],c)],'Z':lambda c:[(F(1),c[1],c)]}
square={'X':lambda c:[(H,c[0],(c[0],d)) for d in (0,1)],'Z':lambda c:[(H,c[1],(d,c[1])) for d in (0,1)]}
three=dict(square); three['Y']=lambda c:[(H,c[0]^c[1],(c[0]^d,c[1]^d)) for d in (0,1)]
for name,A in (('ordinary bits, nothing disturbs',ordinary),('square world: reading one renews the other',square),('reciprocal matter: the same, and x+z is a question too',three)):
    w=World(bits,A); B=w.span(); same=w.spread(lambda c:c[0]==c[1]); diff=w.spread(lambda c:c[0]!=c[1]); after=w.act(same,'X')
    print(f"   {name}: {len(w.C)} contents, {len(B)} independent counts; spreads {{x=z}} and {{x≠z}} alike: {w.alike(B,same,diff)}; spread {{x=z}} after an unused X: moved by {tv(same,after)}, alike: {w.alike(B,same,after)}")
cube={q:(lambda c,k=k:[(F(1,4),c[k],tuple(c[k] if j==k else d[j] for j in range(3))) for d in product((0,1),repeat=3) if d[k]==0]) for k,q in enumerate('XYZ')}
w=World(list(product((0,1),repeat=3)),cube); B=w.span(); print(f"   cube world (three bits, reading one renews the two others): {len(w.C)} contents, {len(B)} independent counts; contents (0,0,0) have averages (1,1,1), sum of squares 3: outside the ball")

print("2. TWO FAR BODIES, square world with a link (world Z's rule): x1=z1=x2=z2=c at the start; the first reading of Z flips the far z; any reading ends the link")
def single(i,k):
    def f(c):
        b=[list(c[0]),list(c[1])]; L=c[2]; a=b[i][k]; out=[]
        if L and k==1: b[1-i][1]^=1
        for d in (0,1):
            e=[list(b[0]),list(b[1])]; e[i][1-k]=d; out.append((H,a,(tuple(e[0]),tuple(e[1]),0)))
        return out
    return f
C2=[(a,b,l) for a in bits for b in bits for l in (0,1)]
acts={q+str(i+1):single(i,k) for i in (0,1) for k,q in enumerate('XZ')}
w=World(C2,acts); start=w.spread(lambda c:c[2]==1 and len({*c[0],*c[1]})==1)
def joint(mu,a,b): return sum((-1)**(o+p)*sum(w.act(w.act(mu,a,o),b,p)) for o in (0,1) for p in (0,1))
E=[[joint(start,'XZ'[x]+'1','XZ'[y]+'2') for y in (0,1)] for x in (0,1)]; E2=[[joint(start,'XZ'[y]+'2','XZ'[x]+'1') for y in (0,1)] for x in (0,1)]
print("   S =",E[0][0]+E[0][1]+E[1][0]-E[1][1],"and in the other order",E2[0][0]+E2[0][1]+E2[1][0]-E2[1][1])
Bob=w.span(['X2','Z2']); reach=[start]; seen={tuple(start)}; todo=[start]; bad=0; moved=0; n=0
def marg(mu): 
    r={}
    for c,m in zip(w.C,mu): r[c[1]]=r.get(c[1],0)+m
    return r
while todo:
    m=todo.pop()
    for a in w.A:
        u=w.act(m,a)
        if a[1]=='1': n+=1; bad+=not w.alike(Bob,m,u); moved+=marg(m)!=marg(u)
        for o in (0,1):
            v=w.act(m,a,o); t=sum(v)
            if t:
                v=[x/t for x in v]
                if tuple(v) not in seen: seen.add(tuple(v)); todo.append(v)
print(f"   preparations reachable by any plan, sorted by any record: {len(seen)}; far unused acts on them: {n}; seen by some later plan of the near side: {bad}; near spread of contents really moved: {moved}")
m=marg(start); u=marg(w.act(start,'Z1')); print("   near contents before:",{k:str(v) for k,v in m.items() if v},"after a far Z:",{k:str(v) for k,v in u.items() if v},"- the two spreads that section 1 calls alike")
print("   departure: chance of c = 0 is (1+e)/2. Near average of Z without and with a far Z, and message strength:")
for e in (F(1,10),F(1,2),F(1)):
    s=w.spread(lambda c:(1+e if c[0][0]==0 else 1-e) if c[2]==1 and len({*c[0],*c[1]})==1 else 0)
    av=lambda mu:sum(w.act(mu,'Z2',0))-sum(w.act(mu,'Z2',1)); a,b=av(s),av(w.act(s,'Z1')); print(f"      e = {e}: {a} and {b}; difference of chances {abs(a-b)/2}")
c=0; r=[]
for c in (0,1):
    for far in ('X','Z'): z2=z3=c; z2^=(far=='Z'); r.append((far,int(z2==z3)))
print("   a third body that shares the same bits, held by the near side: z2 = z3 after a far X / Z:",r,"- a message with certainty")

r=[(far,sorted({c^(c^(far=='Z')) for c in (0,1)})) for far in ('X','Z')]
print("   if the near body could also be asked x+z (the third question of reciprocal matter): answer after a far X / Z:",r,"- a message with certainty")
print("3. TWO SUCH COUPLES (A,B) and (A',B'); the near side compares A with A': XX, then ZZ; each comparison shows a sum and renews the other two bits by one common digit")
res={}
for c,cc,d1,d2,s,t in product((0,1),repeat=6):
    xA,zA,xa,za=c,c,cc,cc; zA^=s; za^=t      # far readings: letter s on B, t on B' (1 = Z)
    p=xA^xa; zA^=d1; za^=d1; q=zA^za; res.setdefault((s,t),set()).add(int(p==q))
print("   XX and ZZ agree, by far letters (s,t):",{k:sorted(v) for k,v in sorted(res.items())},"over all 16 cases each: the near side reads whether s = t in every single run")
print("4. COMPLETENESS, one level at a time")
flag={'X':lambda c:[(F(1),c[0],(c[0]^c[1],c[1]))]}; w=World(bits,flag); B=w.span(); g=w.spread(lambda c:c==(0,0)); h=w.spread(lambda c:c==(0,1))
print("   flag world: first answers of (0,0) and (0,1) equal:",sum(w.act(g,'X',0))==sum(w.act(h,'X',0)),"; alike for sequences:",w.alike(B,g,h))
hb=[(a,b) for a in (0,1) for b in (0,1)]
alone={'look1':lambda c:[(F(1),0,c)],'look2':lambda c:[(F(1),0,c)]}; tog=dict(alone); tog['compare']=lambda c:[(F(1),c[0]^c[1],c)]
w=World(hb,tog); one=w.span(['look1','look2']); al=w.span(); g=w.spread(lambda c:c==(0,0)); h=w.spread(lambda c:c==(1,0))
print("   hidden bit that only a comparison of two bodies shows: body 1 with bit 0 or 1 alike when alone:",w.alike(one,g,h),"; beside a second body:",w.alike(al,g,h))
