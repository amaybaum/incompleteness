from itertools import product
import random
def setup(q):
    base=[(1,0),(0,1),(0,-1),(-1,0),(0,0)] # x1 + p2 - p3 - x4
    G=[[base[(i-k)%5] for i in range(5)] for k in range(4)]
    w=lambda g,h:sum(a*d-b*c for (a,b),(c,d) in zip(g,h))%q
    XL=[(1,0)]*5;c=pow(5,-1,q);PL=[(0,c)]*5
    assert all(w(g,h)==0 for g in G+[XL,PL] for h in G) and w(XL,PL)==1
    return G,XL,PL
val=lambda g,c,q:sum(u*x+v*p for (u,v),(x,p) in zip(g,c))%q
def table(q):
    G,_,_=setup(q);T={}
    for i in range(5):
        for e in product(range(q),repeat=2):
            c=[(0,0)]*5;c[i]=e;s=tuple(val(g,c,q) for g in G)
            assert e==(0,0) or s not in T; T[s]=(i,e)
    return T
for q in(2,3):
    G,XL,PL=setup(q);T=table(q);bad=n=0
    words=[c for c in product(product(range(q),repeat=2),repeat=5) if all(val(g,c,q)==0 for g in G)] if q==2 else None
    if q==3: # all codewords through a basis of the solution space
        full=[tuple(zip(v[::2],v[1::2])) for v in product(range(3),repeat=10) if (v[0]+v[3]-v[5]-v[6])%3==0 and (v[2]+v[5]-v[7]-v[8])%3==0]
        words=[c for c in full if val(G[2],c,3)==0 and val(G[3],c,3)==0]
    for c in words:
        for i in range(5):
            for r in product(range(q),repeat=2):
                d=list(c);d[i]=r;pl,e=T[tuple(val(g,d,q) for g in G)];n+=1
                got=tuple((a+b)%q for a,b in zip(e,c[i])) if e!=(0,0) else c[i]
                bad+=got!=r or (e!=(0,0) and pl!=i)
    print("q",q,"distinct shifts",len(T)-1,"codewords",len(words),"| foreign cell put into a known codeword: cases",n,"content not found",bad)
    # claim 2: three rounds with a cell known in both digits, on a codeword unknown to insiders, no unknown kicks
    seen={}
    for c in words:
        F=[]
        for i in(0,1,2):
            d=list(c);d[i]=(0,0);pl,e=T[tuple(val(g,d,q) for g in G)];F.append(e)   # known cell in place i; repaired afterwards
        seen.setdefault(tuple(F),set()).add((val(XL,c,q),val(PL,c,q)))
    print("   three rounds on an unknown codeword, no unknown kick: histories",len(seen),"most protected pairs left open by one history",max(map(len,seen.values())))
# claim 4: helpers (0,d), d unknown, linear two-cell gates; facts decide the correction
q=3;G,XL,PL=setup(q);T=table(q);R=random.Random(1)
def read(g,c,d): # helper x += u x_i + v p_i ; kick p_i -= u d, x_i += v d   (one two-body gate per cell)
    a=0
    for i,(u,v) in enumerate(g):
        x,p=c[i];a=(a+u*x+v*p)%q;c[i]=((x+v*d)%q,(p-u*d)%q)
    return a
def cycle(c,ds):
    s=tuple(read(g,c,d) for g,d in zip(G,ds));i,e=T.get(s,(0,(0,0)))
    c[i]=((c[i][0]-e[0])%q,(c[i][1]-e[1])%q);return s
words=words;err=0;n=0
for i in range(5):
    for e in product(range(3),repeat=2):
        for c0 in words:
            c=list(c0);c[i]=((c[i][0]+e[0])%q,(c[i][1]+e[1])%q);cycle(c,[R.randrange(3) for _ in range(4)])
            n+=1;err+=(val(XL,c,q),val(PL,c,q))!=(val(XL,c0,q),val(PL,c0,q)) or any(val(g,c,q) for g in G)
print("unknown kicks: one cycle, all codewords, all places and shifts:",n,"wrong",err)
wrong=0
for run in range(200):
    c0=R.choice(words);c=list(c0)
    for t in range(200):
        i=R.randrange(5);c[i]=(R.randrange(3),R.randrange(3));cycle(c,[R.randrange(3) for _ in range(4)])
    L=R.choice((XL,PL));wrong+=read(L,c,R.randrange(3))!=val(L,c0,q)
print("200 blocks x 200 cycles, each with a random shift, then a late question: wrong",wrong)
c=list(words[5]);bad=0
for t in range(2000):
    i,j=R.sample(range(5),2);c0=(val(XL,c,q),val(PL,c,q));c[i]=((c[i][0]+1)%3,c[i][1]);c[j]=(c[j][0],(c[j][1]+1)%3);cycle(c,[0]*4);bad+=(val(XL,c,q),val(PL,c,q))!=c0
print("control, two cells shifted in one cycle: record wrong in",bad,"of 2000")
