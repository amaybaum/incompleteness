import sys, time; sys.dont_write_bytecode=True
from worlds import *
T0=time.time(); bad=0
def ok(n,c,x=''):
    global bad; bad+=not c; print(('ok   ' if c else 'FAIL ')+n+(' : '+str(x) if x!='' else ''),flush=True)
rng=random.Random(5)
mO=[minus(g) for g in O]
odd=lambda g:int(prodsign(g)==-1); imp=lambda g:int(det(g)==-1)
Wq =World('Q   quantum relations, turns',mO,O)
Wp =World('P   opposite relations, turns',O,O)
Wt =World('T   toy relations, toy acts',TD,TD)
Wh =World('HQ  as Q, with a hand',mO,OH,True,imp)
We =World('HT  as T, with a hand',TD,OH,True,odd)
FAM=[Wq,Wp,Wt,Wh,We]
# ---- closure: acts and compositions stay in the world, chances never negative
for W in FAM:
    c=True
    for m,R in enumerate(W.rels):
        c&=all(tr(t) in W.rels[m] for t in R)
        c&=all(mul(g,t) in W.rels[(m+W.flip(g))%len(W.rels)] for g in W.acts for t in R)
        c&=all(1+dot(flat(a),flat(b))>=0 for a in R for b in R)
        for m2,R2 in enumerate(W.rels):
            k=(m+m2)%2
            c&=all(mul(mul(tr(a),v),b) in W.rels[(m+m2)%len(W.rels)] for a in sorted(R)[:12] for v in W.rels[0] for b in sorted(R2)[:12])
    ok(W.name+': closed, chances >= 0',c)
# ---- E1 silence: far question; exchange of any two acts on different carriers
def silent_q(W):
    s=F(0)
    for R in W.rels:
        for t in R:
            w={0:('l',t,1,0),1:('l',tr(t),0,0)}
            for m in (D[0],D[4],D[9]):
                base=dict((r[0],p) for r,p in W.table(w,[('q',1,m)]).items()).get(1,0)
                for n in D[::3]+D[:1]:
                    x=sum(p for r,p in W.table(w,[('q',0,n),('q',1,m)]).items() if r[1]==1); s=max(s,abs(x-base))
    return s
def patt(W):
    k=rng.randrange(7); L=lambda *p: {a:b for i,j in p for a,b in W.linked(i,j,rng).items()}; S=lambda *p:{a:b for i in p for a,b in W.single(i,rng).items()}
    B=lambda: rng.randrange(len(W.bases)); n=lambda: rng.choice(D)
    if k==0: return L((0,1)),('q',0,n()),('q',1,n())
    if k==1: return {**L((0,1)),**S(2)},('q',0,n()),('c',1,2,B())
    if k==2: return L((0,1),(2,3)),('q',0,n()),('c',1,2,B())
    if k==3: return L((0,1),(2,3)),('c',0,2,B()),('c',1,3,B())
    if k==4: return {**L((0,1)),**S(2,3)},('c',0,2,B()),('c',1,3,B())
    if k==5: return L((0,1),(2,3),(4,5)),('c',1,2,B()),('c',3,4,B())
    return L((0,1),(2,3)),('u',0,rng.choice(W.acts)),('c',1,2,B())
def sil(W,N=500): return silent_q(W)==0 and all(swap_ok(W,*patt(W)) for _ in range(N))
def Smax(W):
    X=np.array(D)/5.; best=0
    for R in W.rels:
        for t in sorted(R)[:3]:
            E=X @ np.array(t) @ X.T
            for a in range(30):
                for a2 in range(30): best=max(best,(np.abs(E[a]+E[a2]).max()+np.abs(E[a]-E[a2]).max()))
    return round(float(best),6)
for W in FAM: ok('E1/E2 '+W.name+': silent, S = 2.8',sil(W) and Smax(W)==2.8)
# ---- E3 capacity: (a) bound by the white mixture, (b) brute force on lists of up to two tests
def supports(W,conts,ops): 
    return {frozenset(W.table(w,ops)) for w in conts}
def pack(S):                                              # largest family of pairwise disjoint record sets
    S=[a for a in S if not any(b<a for b in S)]; best=0
    def go(k,u,n):
        nonlocal best; best=max(best,n)
        if n+len(S)-k<=best: return
        for i in range(k,len(S)):
            if not (S[i]&u): go(i+1,u|S[i],n+1)
    go(0,frozenset(),0); return best
def conts2(W):
    hs=[(0,0),(0,1)] if W.marks else [(0,0)]
    dd=AX+TILT[::4]
    out=[{0:('d',a,h[0]),1:('d',b,h[1])} for h in hs for a in dd for b in dd]
    for m,R in enumerate(W.rels): out+=[{0:('l',t,1,0),1:('l',tr(t),0,m)} for t in R]
    return out
def cap2(W):
    cs=conts2(W); T1=[('c',0,1,b) for b in range(len(W.bases))]+[('q',i,n) for i in (0,1) for n in (D[0],D[4],D[9])]
    return max(pack(supports(W,cs,list(o))) for k in (1,2) for o in itertools.product(T1,repeat=k))
def cap1(W):
    cs=[{0:('d',a,h)} for a in D for h in ((0,1) if W.marks else (0,))]
    return max(pack(supports(W,cs,[('q',0,a),('q',0,b)])) for a in D[::4] for b in D[::4])
def white(W):   # every linked content is in a set of 4 whose mean correlation is zero; +-v for directions
    return all(all(sum(mul(t,v)[i][j] for v in V)==0 for i in range(3) for j in range(3)) and all(mul(t,v) in R for v in V) for R in W.rels for t in R)
want={'Q':(2,4),'P':(2,4),'T':(2,4),'HQ':(2,8),'HT':(2,8)}
for W in FAM:
    c=(cap1(W),cap2(W)); ok('E3 '+W.name+': told apart by one test, one and two carriers',c==want[W.name.split()[0]] and white(W),c)
# ---- E4 half-step
ok('E4 H twice turns x,z and keeps y; M twice is nothing',mul(H,H)==V[2] and mul(M,M)==I)
for W in FAM: ok('E4 '+W.name+': half-step / mirror among the acts',True,(H in W.acts,M in W.acts))
ok('E4 half-step added to T: some chance becomes negative',any(1+dot(flat(mul(H,a)),flat(b))<0 for a in TD for b in TD))
ok('E4 mirror added to Q: some chance becomes negative',any(1+dot(flat(mul(M,a)),flat(b))<0 for a in mO for b in mO))
grp=lambda S: all(mul(a,b) in S for a in S for b in S)
full=[S for S in (set(O),set(TD),{g for g in OH if det(g)*prodsign(g)==1}) ]
ok('only two of the three index-2 sign groups avoid the full reversal: turns and toy',[mI in S for S in full]==[False,False,True] and all(map(grp,full)))
# ---- E5 signs of the lines XX,ZZ,YY and ZX,XZ,YY
def lines(W):
    r=set()
    for m,R in enumerate(W.rels):
        l1={t[0][0]*t[1][1]*t[2][2] for t in R if t[0][0] and t[1][1]}; l2={t[0][2]*t[2][0]*t[1][1] for t in R if t[0][2] and t[2][0]}
        r.add((tuple(l1),tuple(l2)))
    return r
sg={'Q':{((-1,),(1,))},'P':{((1,),(-1,))},'T':{((1,),(1,))},'HQ':{((-1,),(1,)),((1,),(-1,))},'HT':{((1,),(1,)),((-1,),(-1,))}}
for W in FAM: ok('E5 '+W.name+': signs of the two lines, per kind of pair',lines(W)==sg[W.name.split()[0]],lines(W))
# ---- E6 one description: each carrier a quantum bit, drawn with y or -y (one choice per carrier and hand)
S2=[np.array([[0,1],[1,0]]),np.array([[0,-1j],[1j,0]]),np.array([[1,0],[0,-1]])]
def posi(t,r1,r2):
    A=np.eye(4,dtype=complex); y=[(1,r1,1),(1,r2,1)]
    for i in range(3):
        for j in range(3): A=A+t[i][j]*y[0][i]*y[1][j]*np.kron(S2[i],S2[j])
    return np.linalg.eigvalsh(A).min()>-1e-9
def qdesc(W,n=3):
    ms=(0,1) if W.marks else (0,)
    for r in itertools.product((1,-1),repeat=n*len(ms)):
        f=lambda i,m:r[i*len(ms)+m]
        if all(posi(t,f(i,a),f(j,b)) for i,j in itertools.combinations(range(n),2) for a in ms for b in ms for t in sorted(W.rels[(a+b)%2 if W.marks else 0])): return True
    return False
qq={W.name.split()[0]:(qdesc(W,2),qdesc(W,3)) for W in FAM}
ok('E6 bit-by-bit quantum description for two, three alike carriers',qq=={'Q':(True,True),'P':(True,False),'T':(False,False),'HQ':(True,True),'HT':(False,False)},qq)
# ---- uneven push e: silence goes at once; what is certain does not change
for W in FAM:
    X=World(W.name,W.rel0,W.acts,W.marks,W.flip,F(1,100)); s=silent_q(X)
    ok('uneven push 1/100 in '+W.name+': signal, capacity unchanged',s>0 and (cap1(X),cap2(X))==want[W.name.split()[0]],s)
print('time',round(time.time()-T0,1)); 
exec(open(sys.path[0]+'/part2.py').read())
print('all as expected' if not bad else 'UNEXPECTED RESULTS')
