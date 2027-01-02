# Exact small worlds.  Theorem 2 and its controls; spin-like arrows on six directions with the one-to-one 'signed exchange'.
from fractions import Fraction as F
from itertools import product, permutations
def rank(rows):
    rows=[list(map(F,r)) for r in rows]; r=0
    for c in range(len(rows[0]) if rows else 0):
        p=next((i for i in range(r,len(rows)) if rows[i][c]!=0),None)
        if p is None: continue
        rows[r],rows[p]=rows[p],rows[r]; q=rows[r][c]; rows[r]=[a/q for a in rows[r]]
        for i in range(len(rows)):
            if i!=r and rows[i][c]!=0: f=rows[i][c]; rows[i]=[a-f*b for a,b in zip(rows[i],rows[r])]
        r+=1
    return r
def orbit(x,gens,act):
    S={x};st=[x]
    while st:
        y=st.pop()
        for g in gens:
            z=act(g,y)
            if z not in S: S.add(z); st.append(z)
    return S
pair=lambda g,p:(g[p[0]],g[p[1]])
look=lambda g,q:tuple(q[g[i]] for i in range(len(g)))        # q after g, as a function of the start
def report(name,N,gens,q):
    o=len(orbit((0,1),gens,pair)); L=orbit(tuple(q),gens,look); r=rank([list(x) for x in L]+[[1]*N])
    print(f"{name}: {N} contents; pairs reached from one pair: {o} of {N*(N-1)}; independent looks {r}; hidden directions of spreads {N-r}")
    return L
print("-- Theorem 2 in known worlds")
# linear two-valued matter, two bodies (q1,p1,q2,p2): reading contact both ways, exchange of q and p, known shifts
W=list(product((0,1),repeat=4)); ix={w:i for i,w in enumerate(W)}
per=lambda f:[ix[tuple(v%2 for v in f(*w))] for w in W]
lin=[per(lambda a,b,c,d:(a,b+d,c+a,d)),per(lambda a,b,c,d:(a+c,b,c,d+b)),per(lambda a,b,c,d:(b,a,c,d)),per(lambda a,b,c,d:(a+1,b,c,d)),per(lambda a,b,c,d:(a,b+1,c,d))]
full=lin+[per(lambda a,b,c,d:(a+b,b,c,d))]
report("linear two-valued matter, two bodies, all linear acts",16,full,[w[0] for w in W])
L=report("the same without the third question (q+p never asked of one body)",16,lin,[w[0] for w in W])
par=lambda e,dev:[F(1,2)*dev.get(w[2:],0) if (w[0]+w[1])%2==e else 0 for w in W]   # body: q+p = e, otherwise even; device spread dev
for nm,dev in (("device with q known, p even",{(0,0):F(1,2),(0,1):F(1,2)}),("device with q+p known",{(0,0):F(1,2),(1,1):F(1,2)}),("device sharp",{(0,0):F(1)})):
    print(f"   body with q+p=0 against q+p=1, {nm}: largest difference in one last look", str(max(abs(sum((a-b)*l for a,b,l in zip(par(0,dev),par(1,dev),x))) for x in L)))
# quantum theory with the wave as contents: six states X+ X- Y+ Y- Z+ Z-, quarter turns
Zq=[2,3,1,0,4,5]; Xq=[0,1,4,5,3,2]
L=report("one quantum body, six waves as contents",6,[Zq,Xq],[F(1,2)]*4+[1,0])
Xm,Zm=[F(1,2)]*2+[0]*4,[0]*4+[F(1,2)]*2
print("   X+- against Z+-: different spreads, same count after every act:",all(sum(a*b for a,b in zip(Xm,l))==sum(a*b for a,b in zip(Zm,l)) for l in L))
# only 'opposite' kept: four axes with two ends, all signed exchanges; look = end of axis 1, chance 1/2 elsewhere
n=4; E=[(i,s) for i in range(n) for s in (0,1)]; ei={e:i for i,e in enumerate(E)}
gs=[[ei[((1,0)[i] if i<2 else i,s)] for i,s in E],[ei[((i+1)%n,s)] for i,s in E],[ei[(i,s^(i==0))] for i,s in E]]
report("four axes with two ends, only 'opposite' kept",8,gs,[1,0]+[F(1,2)]*6)
print("-- How much does blind control see?  mean of (difference)^2 over all acts = var(look) * N/(N-1) * sum of squares")
from itertools import permutations
N=5; q=[1,1,0,0,0]; d=[F(1,2),F(1,2),-F(1,3),-F(1,3),-F(1,3)]
ms=[sum(d[i]*q[g[i]] for i in range(N))**2 for g in permutations(range(N))]; m=F(sum(q),N); var=F(sum(x*x for x in q),N)-m*m
print("   all 120 acts on five contents: mean",sum(ms)/len(ms),"formula",var*F(N,N-1)*sum(x*x for x in d),"best act",max(ms))
print("-- Linear oscillators: body = two amplitudes (size 1), contacts passive, look = energy")
ph=[1,1j,-1,-1j]; h=2**-.5
def osc(states): # mean energy and mean squared energy behind a passive contact that asks along X, 45 degrees, Z (arrow angles 0, 90, 180)
    r=[]
    for a,b in ((1,0),(h,h),(0,1)):
        e=[abs(a*x*f+b*y*f)**2 for x,y in states for f in ph]; r.append((round(sum(e)/len(e),12),round(sum(v*v for v in e)/len(e),12)))
    return r
print("   mixture of (1,0),(0,1):",osc([(1,0),(0,1)])); print("   mixture of (1,1),(1,-1):",osc([(h,h),(h,-h)]))
print("   first number = one look (always alike); second number / 4 = two detectors behind an even splitter (not alike)")
print("-- Signed exchange on six directions 0,60,...,300 degrees: s = +1 if the arrows are at most 60 apart, else -1;  (a,b) -> (s b, s a)")
s=lambda a,b:1 if (a-b)%6 in (0,1,5) else -1
t=lambda e,a:a if e==1 else (a+3)%6
def X(a,b): e=s(a,b); return t(e,b),t(e,a)
assert len({X(a,b) for a in range(6) for b in range(6)})==36 and all(X(*X(a,b))==(a,b) for a in range(6) for b in range(6))
print("   one-to-one, and made twice it undoes itself: True")
mix=lambda k:{k:F(1,2),(k+3)%6:F(1,2)}
# all plans of up to four sharp devices, then a look at the body along any direction; body alone
def body(mu,plan):
    for b in plan:
        new={}
        for a,p in mu.items(): c=X(a,b)[0]; new[c]=new.get(c,0)+p
        mu=new
    return [sum(p for a,p in mu.items() if s(a,m)==1) for m in range(6)]
print("   three even mixtures +- along 0, 60, 120; body alone, every row of up to 4 sharp arrows, every last look: alike",
  all(body(mix(0),pl)==body(mix(k),pl) for L in range(5) for pl in product(range(6),repeat=L) for k in (1,2)))
def joint(mu,b,m1,m2): return sum(p for a,p in mu.items() if s(X(a,b)[0],m1)==1 and s(X(a,b)[1],m2)==1)
def dev(mu,b,m): return sum(p for a,p in mu.items() if s(X(a,b)[1],m)==1)
print("   looking at the used device (start 60), last look along 120, for the three mixtures:",[str(dev(mix(k),1,2)) for k in range(3)])
print("   undo, then look again: P(both yes) along 0 and 120:",[str(sum(p for a,p in mix(k).items() if s(a,0)==1 and s(a,2)==1)) for k in range(3)])
# quantum-like chances 1/4,1/4,3/4 need a supplied output spread: device arrow = n with weight w, n+-60 with (1-w)/2
for w,name in ((F(1),"sharp"),(F(1,3),"even half"),(F(1,2),"supplied 1/2,1/4,1/4")):
    out={0:w,1:(1-w)/2,5:(1-w)/2}
    fair={k:F(1,6) for k in range(6)}
    after=lambda n:{(n+k+h)%6:F(1,2)*p for k,p in out.items() if p for h in (0,3)} if w<1 else mix(n)
    ch=lambda m:1-sum(p for a,p in out.items() if s(a,m)==1)
    def tv(a,b): return sum(abs(a.get(k,0)-b.get(k,0)) for k in range(6))/2
    print(f"   output {name}: chance of a changed answer after 0, 60, 120 degrees: {ch(0)}, {ch(1)}, {ch(2)}; spread moved by an unused reading {tv(fair,after(0))}; mixtures 0/60 differ by {tv(after(0),after(1))}")
