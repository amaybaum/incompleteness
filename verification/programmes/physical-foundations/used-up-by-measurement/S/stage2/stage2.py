import itertools,collections,random,sys,os
sys.path.insert(0,os.path.join(os.path.dirname(os.path.abspath(__file__)),'..'))
import io,contextlib
with contextlib.redirect_stdout(io.StringIO()): from zworld import W
P=itertools.product; B=(0,1)
# ---------- A. one-to-one version of Z: the two lost bits fly off, two empties come in
def Khat(i,j,e): # i,j=(q,p); e=(e1,e2) what comes in; returns i',j',waste
    return (i[0],j[1]^e[1]),(i[0]^e[0],j[1]),(j[0],i[1])
im={Khat(i,j,e) for i in P(B,B) for j in P(B,B) for e in P(B,B)}
print('A1 one-to-one on 64 states:',len(im)==64,'; with empties coming in it is K of world Z:',all(Khat(i,j,(0,0))[:2]==((i[0],j[1]),)*2 for i in P(B,B) for j in P(B,B)))
ok=True
for x,r,n,i,j,d in P(B,B,P((0,),B),P(B,B),P(B,B),(1,2,5)):
    b=(r,r^x)                                   # half after A's act
    lane={}                                     # the waste flies one cell per tick
    b1,n1,w=Khat(b,n,(0,0)); lane[0]=w
    for t in range(1,d+1): lane={p+1:c for p,c in lane.items()}
    i1,j1,w2=Khat(i,j,lane.pop(d))              # ordinary contact at a station d cells away, d ticks later, any contents i,j
    y=i1[1]^j1[1]^n1[0]                         # two ordinary marks of the station (after H) and the note
    ok&= y==x
print('A2 note + station, contents of the station unknown, distance 1,2,5: B knows A\'s setting for certain:',ok)
random.seed(3); worst=0; n=0; bad=0; tot=0
while n<20000:
    a,e=random.choice([(3,2),(3,3),(4,3),(4,4),(2,4),(2,5)]); S=list(range(a*e)); Q=S[:]; random.shuffle(Q); F=lambda m,x:divmod(Q[m*e+x],e)
    pairs=[(m,k) for m in range(a) for k in range(m) if F(m,0)[0]==F(k,0)[0]]
    if not pairs: continue
    n+=1
    for m,k in pairs:
        cur={(F(m,0)[1],F(k,0)[1])}; L=0; seen=set(); hit=False
        while cur and not hit:
            L+=1; nx=set()
            for u,v in cur:
                for s in range(a):
                    U,V=F(s,u),F(s,v)
                    if U[0]!=V[0]: hit=True
                    elif (U[1],V[1]) not in seen: seen.add((U[1],V[1])); nx.add((U[1],V[1]))
            cur=nx
        tot+=1; bad+=not hit
        worst=max(worst,L-(e-1)) if hit else worst
print('A3 random one-to-one contacts that lose at empty:',n,', merged pairs',tot,', never caught',bad,', stations needed at most |E|-1:',worst<=0)
# opposite control: endless lane contents (a stack), never caught
def stack(a,e): return (a[0],0),e+(a[1],)       # overwrites p, pushes it on an endless stack; ordinary result never depends on e
print('A4 endless waste: one-to-one and ordinary result never depends on it:',len({stack(a,e) for a in P(B,B) for k in range(5) for e in P(B,repeat=k)})==4*31)
# ---------- B. known instruments: one contact, then one of the two carriers shows p while the other keeps q
def classes(nX,mark,J,K): # coarsest classes of single contents under all tests with known partners
    c=[mark[x] for x in range(nX)]
    while True:
        sig=[(c[x],c[J[x]])+tuple(c[z] for m in range(nX) for z in K[x,m]+K[m,x]) for x in range(nX)]
        ids={s:i for i,s in enumerate(sorted(set(sig)))}; d=[ids[s] for s in sig]
        if len(set(d))==len(set(c)): return d
        c=d
def trial(y,one=True):
    nX=2*y; mark=[x%2 for x in range(nX)]; X=range(nX)
    J=random.sample(X,nX) if one else [random.randrange(nX) for _ in X]; K={}
    for q1,q2 in P(B,B):
        h=list(P(range(y),range(y))); g=random.sample(h,len(h)) if one else [random.choice(h) for _ in h]
        for (h1,h2),(a,b) in zip(h,g): K[2*h1+q1,2*h2+q2]=(2*a+q1,2*b+(q1^q2))
    c=classes(nX,mark,J,K); fail=pairs=0
    for h,k,m in P(X,X,X):
        if h<k and mark[h]==mark[k] and c[h]!=c[k]:
            pairs+=1; u,v=K[h,m],K[k,m]; fail+= c[u[0]]==c[v[0]] and c[u[1]]==c[v[1]]
    return pairs,fail
for one in (True,False):
    t=f=0
    for y in (2,3,4,5):
        for _ in range(150): p,g=trial(y,one); t+=p; f+=g
    print('B random copying contacts, 4 to 10 contents,','one-to-one' if one else 'lossy (control)',': cases',t,', p lost from both carriers',f)
# ---------- C. world Z with the controlled turn T
class Z(W):
    def T(s,c,i):
        s.used(c,0)
        if s.c[c][0]: s.H(i)
        s.c[c][1]=0
def history(x,y,r,u,r2,show=False):
    # carriers: 0 a,1 b (linked); 2 setting of A, 3 setting of B; 4,5 notes; 6 diary, 7,8 its copies; 9 empty, 10 workplace; 11 a2, 12 b2 (linked); 13,14 notes; 15,16 copies of B's double note
    w=Z([(r,r),(r,r),(x,u),(y,u),(0,u),(0,1-u),(1,u),(0,0),(0,1),(0,0),(0,u),(r2,r2),(r2,r2),(0,u),(0,u),(0,1),(0,u)],[(0,1,1),(11,12,1)])
    w.K(6,7)                                  # diary read and copied before
    w.T(2,0); w.K(0,4)                        # A: question by mark, answer to note
    w.T(3,1); w.K(1,5)                        # B: question by mark 3, answer to note 5; 3 and 5 stay: question and answer
    w.K(3,15); w.K(5,16)                      # both copied, originals kept
    w.H(3); w.K(9,3); w.T(5,3)                # from the copies' originals: carrier 3 becomes (0,y), then mark = y AND answer
    f=w.c[3][0]
    w.T(3,12); w.K(12,14)                     # this computed bit chooses B's question to a second pair
    w.K(11,13)                                # A asks her second half question 0
    w.K(7,8)                                  # diary copy read and copied after
    a,b=w.c[4][0],w.c[5][0]
    assert w.c[6][0]==w.c[7][0]==w.c[8][0]==1 and (w.c[15][0],w.c[16][0])==(y,b) and f==(y&b)
    assert w.c[13][0]==w.c[14][0]             # second pair: A's question 0, so equal answers whatever B asked
    return a,b
S=0
for x,y in P(B,B): S+=(-1 if x&y else 1)*sum((-1)**(a^b) for a,b in (history(x,y,*z) for z in P(B,B,B)))/8
print('C1 explicit history, all starts: S of the first pair =',S,'; diary, double note, its copies, y AND answer, second question: all right')
mv=[('H',i) for i in (2,3,4)]+[('K',i,j) for i in (2,3,4) for j in (2,3,4) if i!=j]+[('T',i,j) for i in (2,3,4) for j in (2,3,4) if i!=j]
do=lambda w,m: w.H(m[1]) if m[0]=='H' else w.K(m[1],m[2]) if m[0]=='K' else w.T(m[1],m[2])
Ap=[[('K',0,5),('K',1,6)],[('H',0),('K',0,5),('K',1,6)],[('H',0),('H',1),('K',0,5),('K',1,6)],[('T',0,1),('K',1,5)],[('H',0),('T',0,1),('K',1,5)]]
def law(word,pos,plan):
    c=collections.Counter()
    for r1,r2,u in P(B,B,B):
        w=Z([(r1,r1),(r2,r2),(r1,r1),(r2,r2),(1,u),(0,0),(0,0)],[(0,2,1),(1,3,1)]); out=[]
        for k in range(len(word)+1):
            if k==pos: [do(w,a) for a in plan]
            if k<len(word):
                z=do(w,word[k]); out.append(z if word[k][0]=='K' else None)
        c[tuple(out)]+=1
    return c
n=bad=0
for L in (1,2,3):
    for wd in P(mv,repeat=L):
        ref=law(wd,0,[])
        for p in Ap:
            for pos in range(L+1): n+=1; bad+=law(wd,pos,p)!=ref
print('C2 Z with T: comparisons of B\'s complete results',n,', different',bad)
# T without setting the hidden bit: message
class Zbad(Z):
    def T(s,c,i):
        s.used(c,0)
        if s.c[c][0]: s.H(i)
res=[]
for x in B:
    c=collections.Counter()
    for r in B:
        w=Zbad([(r,r),(r,r),(0,1),(0,0),(0,0),(0,0)],[(0,1,1)])
        if x: w.H(0)
        w.K(0,5); w.T(1,2); q=w.K(2,3); w.H(1); c[q,w.K(1,4)]+=1
    res.append(dict(c))
print('C3 control, T that spares the hidden bit:',res)
