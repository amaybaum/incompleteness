# X7: independent check of the coexistence world.  law.py = own simulator; co.py = CO's own tables in the same tests.
import time; T0=time.time()
from co import *
F=Fraction; ok=[]
def rec(name,c): ok.append(bool(c)); print(('ok   ' if c else 'FAIL ')+name+'  [%.0fs]'%(time.time()-T0),flush=True)
def nm(p,n): return ''.join('IXZY'[(p>>k&1)|(p>>(k+n)&1)*2] for k in range(n))
def P(s): n=len(s); return sum({'I':0,'X':1,'Z':1<<n,'Y':1|1<<n}[c]<<k for k,c in enumerate(s))
random.seed(11)
own1=[Law(1,s) for s in range(3)]; own2=[Law(2,s) for s in range(3)]; C1,C2=CO(1),CO(2); L3=Law(3,0)
def seqs(L,T,lim):
    return list(itertools.product(range(1,L.N),repeat=T)) if (L.N-1)**T<=lim else [tuple(random.randrange(1,L.N) for _ in range(T)) for _ in range(lim)]
def test(L,T,lim,ctx=None):
    return all(same(seq_world(L,i,L.cell(i,a),s),seq_quantum(L,L.rho(i,a),s)) for i in (ctx or range(len(L.C))) for a in (0,random.randrange(L.N)) for s in seqs(L,T,lim))
rec('A1 one room, ready pointers: exact chances of whole records = projective Pauli tests, n=1 (all sequences up to 4), own tables and CO tables',all(test(L,T,99) for L in own1+[C1] for T in (1,2,3,4)))
rec('A2 the same n=2: all pairs, samples of length 3 to 5; free parts of the tables drawn at random',all(test(L,2,225) for L in own2+[C2]) and all(test(L,T,k) for L in (own2[0],C2) for T,k in ((3,25),(4,10),(5,4))))
rec('A3 the same n=3: samples, 135 contexts, 8640 room values',len(L3.C)==135 and test(L3,3,3,random.sample(range(135),30)) and test(L3,5,2,random.sample(range(135),6)))
# ---------------- the cellular law
CN=np.array([[1,0,0,0],[0,1,0,0],[0,0,0,1],[0,0,1,0]],complex); SW=np.eye(4)[[0,2,1,3]]; H=(X+Z)/2**.5; S_=np.diag([1,1j])
def gates(L):
    out=[]
    for U in (np.kron(H,I2),np.kron(I2,H),np.kron(S_,I2),np.kron(I2,S_),CN,SW@CN@SW):
        g=[0]*L.N;c=[0]*L.N
        for p in range(1,L.N):
            t=[np.trace(U@L.T[p]@U.conj().T@L.T[q]).real/4 for q in range(L.N)]; q=int(np.argmax(np.abs(t))); g[p]=q;c[p]=int(t[q]<0)
        tab={}
        for i,l in enumerate(L.C):
            j=L.ix[frozenset(g[x] for x in l)] if hasattr(L,'ix') else {frozenset(z):k for k,z in enumerate(L.C)}[frozenset(g[x] for x in l)]
            s=next(s for s in range(L.N) if all(L.w[s][g[q]]==L.f[i][q]^L.f[j][g[q]]^c[q] for q in L.basis(l))); tab[i]=(j,s)
        out.append((U,g,tab))
    return out
def meet(L,G,c):            # what happens inside one cell: (right mover, left mover, rest digit)
    r,l,s=c
    if r and l:
        if r[0]=='g': U,g,tab=G[r[1]]; i,a=l; l=(tab[i][0],g[a]^tab[i][1])
        else: l,r=L.contact(l,r)
    if r and r[0]!='g' and s: p,m,h,e=r; s,r=(s[0]^m,s[1]),(p,m,h^s[1],e)
    return r,l,s
G2=gates(C2); Go=gates(own2[0])
Rv=[None]+[('g',k) for k in range(6)]+[(p,m,h,e) for p in range(1,16) for m in (0,1) for h in (0,1) for e in range(5)]; Lv=[None]+[(i,a) for i in range(15) for a in range(16)]; Sv=[None]+[(m,h) for m in (0,1) for h in (0,1)]
img=set(); vals=set(Lv); inert=True; tab={}
for r in Rv:
    for l in Lv:
        for s in Sv:
            o=meet(C2,G2,(r,l,s)); img.add(o)
            # all of the outcome except the records m, M must not depend on m, M
            key=(r if not r or r[0]=='g' else (r[0],r[2],r[3]),l,s and s[1]); res=(o[0] if not o[0] or o[0][0]=='g' else (o[0][0],o[0][2],o[0][3]),o[1],o[2] and o[2][1])
            inert&=tab.setdefault(key,res)==res
n=len(Rv)*len(Lv)*len(Sv)
rec('B1 %d cell values; the meeting is one-to-one on ALL of them, reached or not; with the shift of movers the law is reversible with three-cell reach, and so is its inverse'%n,n==369935==len(img))
rec('B2 the records m and M influence nothing: on all cell values everything else after a step is independent of them',inert)
del img,tab
def step(L,G,c):
    c=[meet(L,G,x) for x in c]; n=len(c); return [(c[k-1][0] if k else None,c[k+1][1] if k+1<n else None,c[k][2]) for k in range(n)]
def lattice(L,G,c,T):
    for _ in range(T): c=step(L,G,c)
    return c
good=True;seen=0
for L,G in ((own2[0],Go),(C2,G2)):
    for t in range(6):
        sl=[1,3,5]; kind=[('g',random.randrange(6)) if random.random()<.3 else random.randrange(1,16) for _ in sl]; rest=sorted(random.sample(range(1,12),2)); i0=random.randrange(15); pk=[k for k in range(3) if type(kind[k]) is int]
        def start(a,hs,Hs):
            c=[[None,None,None] for _ in range(16)]; c[9][1]=(i0,a)
            for k in range(3): c[sl[k]][0]=kind[k] if k not in pk else (kind[k],0,hs[pk.index(k)],0)
            for r,x in zip(rest,Hs): c[r][2]=(0,x)
            return [tuple(x) for x in c]
        read=lambda c: tuple(c[s+6][0][1] for k,s in enumerate(sl) if k in pk)+tuple(c[r][2][0] for r in rest)
        D=Counter(); A=L.cell(i0,0); tot=len(A)*2**(len(pk)+2)
        for a in A:
            for hs in itertools.product((0,1),repeat=len(pk)):
                for Hs in itertools.product((0,1),repeat=2): D[read(lattice(L,G,start(a,hs,Hs),6))]+=1/tot
        Q=Counter(); st=[((),L.rho(i0,0))]
        for k in (2,1,0):
            new=[]
            for o,M in st:
                if k not in pk: U=G[kind[k][1]][0]; new.append((o,U@M @ U.conj().T)); continue
                for r in (0,1):
                    E=(np.eye(4)+(-1)**r*L.T[kind[k]])/2; new.append((o+((k,r),),E@M@E))
            st=new
        for o,M in st:
            o=dict(o); pr=np.trace(M).real
            if pr>1e-12: Q[tuple(o[k] for k in pk)+tuple(sum(o[k] for k in pk if sl[k]<=r<sl[k]+6 and r>=sl[k]+(9-sl[k])//2)%2 for r in rest)]+=pr
        good&=same(D,Q); seen+=len(D)
rec('B3 own lattice run: one room, pointers, gates, rest digits = quantum circuit for 12 random patterns',good and seen>30)
# ---------------- experiments the law contains and quantum theory (or Q's own table) forbids
prog=lambda K,rd:[y for k in range(K) for y in [('t',0,k)]+([('r',k)] if rd else [])+[('t',1,k)]]
bad=Counter()
for L in own1+[C1]:
    for i,j in itertools.product(range(3),repeat=2):
        for ps in itertools.product((1,2,3),repeat=2):
            W=multi_world(L,[(i,L.cell(i,0)),(j,L.cell(j,0))],ps,prog(2,0)); Q=multi_quantum(L,[L.rho(i,0),L.rho(j,0)],ps,prog(2,0))
            if not same(W,Q): bad[L.__class__.__name__,round(tv(W,Q),6)]+=1
par=all(sum(k)%2==0 for i in range(3) for j in range(3) for k in multi_world(C1,[(i,range(4)),(j,range(4))],(1,2,3),prog(3,0)))
parq=all(sum(k)%2==1 for k in multi_quantum(C1,[np.eye(2)/2]*2,(1,2,3),prog(3,0)))
rec('C1 two rooms (n=1), two pointers pass both unread, e.g. both X-certain, tests Z then Y: the records disagree with quantum theory with certainty '+str(dict(bad)),set(k[1] for k in bad)=={1.0} and bad['CO',1.0]==6)
rec('C2 two rooms, three pointers XX, ZZ, YY: product of records is always +1 in the world, always -1 in quantum theory',par and parq)
def twolat(L,G,i,a,j,b,ps,hs,Hs):     # three pointers through rooms A and B, each read on its way between them
    c=[[None,None,None] for _ in range(30)]; c[9][1]=(i,a); c[19][1]=(j,b)
    for k,s in enumerate((5,3,1)): c[s][0]=(ps[k],0,hs[k],0)
    for r,x in zip((7,6,5),Hs): c[r][2]=(0,x)       # pointer k meets A at 7-k
    c=lattice(L,G,[tuple(x) for x in c],12)
    fin=[c[s+12][0][1] for s in (5,3,1)]; M=[c[r][2][0] for r in (7,6,5)]
    mid=[M[0]^M[1],M[1]^M[2],M[2]]                  # rest digit 7-k has seen pointers k,k+1,.. after A
    return mid,[x^y for x,y in zip(fin,mid)]
ps=[P(x) for x in ('IY','ZY','IY')]; B=C2.cell(0,0); out={}
for i in (0,4):
    D=Counter()
    for a in random.sample(range(16),6):
        for b in B:
            for hs in itertools.product((0,1),repeat=3):
                for Hs in itertools.product((0,1),repeat=3):
                    mid,fin=twolat(C2,G2,i,a,0,b,ps,hs,Hs); D[mid[0]==mid[2],fin[0]==fin[2]]+=1
    out[i]=set(D)
print('     contexts of A:',[[nm(p,2) for p in C2.C[i][1:]] for i in (0,4)],' (first=third at A, first=third at B):',out)
rec('C3 CO law, pointers READ between rooms A and B: tests IY, ZY, IY on B; if A was in context 0 the third repeats the first, if in context 4 it contradicts it, always. One-shot reading of a context that quantum theory hides (both density matrices I/4)',out=={0:{(True,True)},4:{(True,False)}})
E3=lambda L,i,p:L.slot[p,i][1]
rec('C4 counting: 15 contexts lead to 3 contexts per test, so a slot of any finite size E would need 15E <= 3E to serve for every slot value',all(len({C2.to[i][p] for i in range(15)})==3 for p in range(1,16)))
# ---------------- knowledge bound with the full law (slots, returns, second room), counted, not by linear algebra
mn=99
for L in (own1[0],C1):
    for t in range(150):
        K=3; pp=[random.randrange(1,4) for _ in range(K)]; pr=[('t',random.randrange(2),random.randrange(K)) if random.random()<.7 else ('r',random.randrange(K)) for _ in range(random.randint(2,7))]
        i,j=random.randrange(3),random.randrange(3); post=defaultdict(Counter)
        for a in range(4):
            for o,w in multi_world(L,[(i,[a]),(j,L.cell(j,0))],pp,pr).items(): post[o][a]+=w
        mn=min(mn,min(len(x) for x in post.values())); mn=mn if all(max(x.values())-min(x.values())<1e-9 for x in post.values()) else 0
rec('D1 knowledge bound by direct counting (n=1, half-known second room, reuse, copies, 300 programs): every record leaves at least 2 of 4 contents, evenly',mn==2)
# ---------------- C inside: silent look, announcement
sil=all(C1.v(*C1.contact((i,a),(1,0,0,0))[0],2)==C1.v(i,a,2) for i in (0,1,2) for a in range(4) if 2 in C1.C[i])
rec('D2 a pointer with known digit 0 reads X and leaves a certain Z certain in every run (quantum theory: error 1/2); so C names X and Z before the test, chance 1 against at most 0.854',sil)
# ---------------- transition
def chain(L,i,a,ps,hs):
    o=[]; r=(i,a)
    for p,h in zip(ps,hs): r,q=L.contact(r,(p,0,h,0)); o.append(q[1])
    return o,r
rows=[['XI','IX','XX'],['IZ','ZI','ZZ'],['XZ','ZX','YY']]; cols=[list(c) for c in zip(*rows)]
def change(L,D):    # sum over the 9 tests of |mean in row - mean in column| for a distribution D over room values
    t=0
    for x in sum(rows,[]):
        e=[0,0]
        for k,S in enumerate((rows,cols)):
            c=next(c for c in S if x in c)
            for (i,a),w in D.items(): e[k]+=w*(-1)**chain(L,i,a,[P(y) for y in c],(0,0,0))[0][c.index(x)]
        t+=abs(e[0]-e[1])
    return t
def spread(L,d):
    v=set()
    for i0 in range(0,15,2):
        for p,q in itertools.product(range(1,16),repeat=2):
            if p==q or L.w[p][q]: continue
            Ds=defaultdict(Counter)
            for a in L.cell(i0,0):
                for h in itertools.product((0,1),repeat=2):
                    w=F(1,4)*np.prod([(1-d)/2 if x else (1+d)/2 for x in h]); o,r=chain(L,i0,a,(p,q),h)
                    if w: Ds[tuple(o)][r]+=w
            v.add(sum(change(L,D) for D in Ds.values()))
    return min(v),max(v)
tr={(nme,str(d)):spread(L,d) for nme,L in (('CO',C2),('own',own2[1])) for d in (F(0),F(1,2),F(1))}
known={nme:sorted({change(L,{(i,0):1}) for i in range(15)}) for nme,L in (('CO',C2),('own',own2[1]))}
print('     visible change A (min,max over preparations):',{k:tuple(map(str,v)) for k,v in tr.items()},'| content fully known:',known)
rec('E1 CO: A runs from 0 to 2d, so V = 6-(4+A) runs from 2 down to 2(1-d); V=4D holds only for the preparation with the largest A; at d=1 some preparations still give V=2, fully known contents V=0',all(tr['CO',str(d)]==(0,2*d) for d in (F(0),F(1,2),F(1))) and known['CO']==[2])
rec('E2 other tables of the same report rule keep Q exact (A2) but change the largest A; so V=4D is a property of one table, not of the mechanism',tr['own','0']==(0,0) and tr['own','1'][1]!=2)
# bias: shared rest digits
def joint_lat(k,d):   # k rest digits that both pointers pass before they meet the room
    s1=3; x0=s1+2*(k+2); i=next(i for i,l in enumerate(C2.C) if P('ZI') in l); keep=tot=single=F(0)
    for h in itertools.product((0,1),repeat=2+k):
        c=[[None,None,None] for _ in range(x0+12)]; c[x0][1]=(i,0); c[s1][0]=(P('XI'),0,h[0],0); c[s1-2][0]=(P('XI'),0,h[1],0)
        for z in range(k): c[s1+z][2]=(0,h[2+z])
        c=lattice(C2,G2,[tuple(x) for x in c],k+5); room=next(x[1] for x in c if x[1])
        w=np.prod([(1-d)/2 if x else (1+d)/2 for x in h]); tot+=w; keep+=w*(C2.v(*room,P('ZI'))==C2.v(i,0,P('ZI'))); single+=w*(-1)**((h[0]+sum(h[2:]))%2)
    return keep/tot,single
d=F(9,10); jl=[joint_lat(k,d) for k in range(1,6)]
print('     k, chance that Z survives two X tests, bias of one pointer:',[(k+1,float(a),round(float(b),4)) for k,(a,b) in enumerate(jl)])
rec('E3 d=9/10: each pointer has bias d^(k+1), but two pointers that passed the same k rest digits stay correlated: Z survives X, X with chance (1+d^2)/2 = 0.905 for every k (quantum: 1/2)',all(a==(1+d**2)/2 and b==d**(k+2) for k,(a,b) in enumerate(jl)))
sq=all(sum((-1)**(sum(chain(L,i,a,[P(x) for x in c],h)[0])+(k==5)) for k,c in enumerate(rows+cols))==6 for L in (C2,own2[0]) for i in range(15) for a in range(16) for h in itertools.product((0,1),repeat=3))
rec('F1 square sum 6 in every single run for every content and digit: the same for C as for Q, so it is not produced by ignorance',sq)
amb=Counter((i,tuple(C2.v(i,a,q) for q in C2.C[i])) for i in range(15) for a in range(16))
rec("F2 every room value belongs to exactly one of Q's 60 states, 4 values each: Q's state is a property of the room, not only of Q's knowledge",len(amb)==60 and set(amb.values())=={4})
print('all as expected' if all(ok) else 'SOMETHING FAILED','%.0fs'%(time.time()-T0))
