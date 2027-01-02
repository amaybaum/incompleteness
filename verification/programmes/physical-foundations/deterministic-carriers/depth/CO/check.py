import itertools, random, sys
from fractions import Fraction
from collections import Counter
import numpy as np
from world import make
ok=[]
def rec(name,c): ok.append(bool(c)); print(('ok   ' if c else 'FAIL ')+name,flush=True)
random.seed(7)
I2=np.eye(2); X=np.array([[0,1],[1,0]]); Z=np.diag([1,-1]); Y=np.array([[0,-1j],[1j,0]])
def mat(p,n):
    M=np.eye(1)
    for k in range(n): M=np.kron(M,{(0,0):I2,(1,0):X,(0,1):Z,(1,1):Y}[(p>>k&1,p>>(k+n)&1)])
    return M
W={n:make(n) for n in (1,2,3)}
# 1. sign rule = matrices
rec('sign rule beta equals products of Pauli matrices (n=2,3)', all(np.allclose(mat(p,n)@mat(q,n),(-1)**W[n].b(p,q)*mat(p^q,n)) for n in (2,3) for p in range(1,4**n) for q in range(1,4**n) if p!=q and not W[n].om[p][q]))
def cells(w,i):
    G=w.gens(w.ctx[i]); d={}
    for a in range(w.N): d.setdefault(tuple(w.val(i,a,g) for g in G),[]).append(a)
    return list(d.values())
def rho(w,i,A):
    M=np.eye(2**w.n)/2**w.n
    for g in w.gens(w.ctx[i]): M=M@(np.eye(2**w.n)+(-1)**w.val(i,A[0],g)*mat(g,w.n))
    return M
def onestep(w,ref):
    for i,L in enumerate(w.ctx):
        for A in cells(w,i):
            if len(A)!=2**w.n: return False
            R=rho(w,i,A) if ref else None
            S={l:w.val(i,A[0],l) for l in L}
            if any((S[x]^S[y]^S[x^y])!=w.b(x,y) for x in L for y in L if x and y and x!=y): return False
            for p in range(1,w.N):
                P=mat(p,w.n) if ref else None; j=w.to[i][p]
                for r in (0,1):
                    B=[a for a in A if w.val(i,a,p)==r]
                    if ref:
                        E=(np.eye(2**w.n)+(-1)**r*P)/2; Q=E@R@E; pr=np.trace(Q).real
                        if abs(pr-len(B)/len(A))>1e-9: return False
                    if not B: continue
                    new=Counter(w.test(i,a,p,h)[1] for a in B for h in (0,1))
                    if len(new)!=2**w.n or len(set(new.values()))!=1: return False
                    if any(w.val(j,x,q)!=S[q] for x in new for q in L if not w.om[p][q]) or any(w.val(j,x,p)!=r for x in new): return False
                    if ref and not np.allclose(rho(w,j,sorted(new)),Q/pr): return False
    return True
rec('one-step theorem against density matrices, n=1 (12 room values), n=2 (240)', onestep(W[1],1) and onestep(W[2],1))
rec('one-step theorem n=3 (8640 room values), signs from the matrices', onestep(W[3],0) and [len(W[n].ctx)*W[n].N for n in (1,2,3)]==[12,240,8640])
w=W[2]; N=16
def P(s): return sum(({'I':0,'X':1,'Z':4,'Y':5}[c])<<k for k,c in enumerate(s))
# 2. reversible contact with the pointer's third digit e
back={}
for p in range(1,N):
    for j in range(15):
        if p in w.ctx[j]:
            pre=[j]+[i for i in range(15) if i!=j and w.to[i][p]==j]; assert len(pre)==5
            for e,i in enumerate(pre): back[p,j,e]=i
inv={(p,i):(j,e) for (p,j,e),i in back.items()}
def contact(i,a,p,m,h,e):   # context goes into the pointer, the pointer's e into the room
    j,e0=inv[p,i]; i2=back[p,j,e]
    # shift: total rule through the ready value, made its own inverse for given (i,i2)
    a2=a^w.sh[i][p]^w.sh[i2][p]^(p if h else 0)
    return i2,a2,p,m^w.val(i,a,p),h,e0
img=set(); same=True; invol=True
for p in range(1,N):
    for i in range(15):
        for a in range(N):
            for m in (0,1):
                for h in (0,1):
                    for e in range(5):
                        s=contact(i,a,p,m,h,e); img.add(s)
                        if e==0: same&=(s[0],s[1])==w.test(i,a,p,h) and s[3]==m^w.val(i,a,p)
                        t=contact(*s); invol&=(t[0],t[1],t[4],t[5])==(i,a,h,e)
rec('contact room+pointer is one-to-one on all 72000 cases, equals the test for e=0; twice restores the room', len(img)==15*N*15*2*2*5 and same and invol)
rec('contact twice also blanks the pointer record (undo)', all(contact(*contact(i,a,p,0,h,0))==(i,a,p,0,h,0) for p in range(1,N) for i in range(15) for a in range(N) for h in (0,1)))
# 3. gates
S=np.diag([1,1j]); H=(X+Z)/2**.5
def gate(U):
    g=[0]*16;c=[0]*16
    for p in range(1,16):
        M=U@mat(p,2)@U.conj().T
        for q in range(1,16):
            t=np.trace(M@mat(q,2)).real/4
            if abs(t)>.5: g[p]=q;c[p]=int(t<0)
    T=[]
    for i,L in enumerate(w.ctx):
        j=w.ci[frozenset(g[l] for l in L)]
        for s in range(16):
            if all(w.om[s][g[q]]==w.f[i][q]^w.f[j][g[q]]^c[q] for q in w.gens(L)): break
        else: raise ValueError
        T.append((j,s))
    return U,g,T
CN=np.array([[1,0,0,0],[0,1,0,0],[0,0,0,1],[0,0,1,0]]); SW=np.eye(4)[[0,2,1,3]]
gates=[gate(U) for U in (np.kron(H,I2),np.kron(I2,H),np.kron(S,I2),np.kron(I2,S),CN,SW@CN@SW)]
rec('six gates are one-to-one on the room', all(len({(T[i][0],g[a]^T[i][1]) for i in range(15) for a in range(16)})==240 for U,g,T in gates))
# 4. the lattice law: right movers (pointer or gate), left mover (room), rest digit (record)
def lattice(n,T,cells0):  # cells: [right,left,rest]
    c=[list(x) for x in cells0]
    for _ in range(T):
        for x in c:
            if x[0] and x[1]:
                if x[0][0]=='g': U,g,Tb=gates[x[0][1]]; i,a=x[1]; x[1]=(Tb[i][0],g[a]^Tb[i][1])
                else:
                    i,a,p,m,h,e=contact(*x[1],*x[0][1:]); x[1]=(i,a); x[0]=('p',p,m,h,e)
            if x[0] and x[0][0]=='p' and x[2] is not None:
                _,p,m,h,e=x[0]; M,Hh=x[2]; x[2]=(M^m,Hh); x[0]=('p',p,m,h^Hh,e)
        c=[[c[(k-1)%n][0],c[(k+1)%n][1],c[k][2]] for k in range(n)]
    return c
good=True; vis=0
for t in range(14):
    n=18; pos=10
    slots=[2,4,6,8]; kinds=[('g',random.randrange(6)) if random.random()<.3 else ('p',random.randrange(1,16)) for _ in slots]
    rest=sorted(random.sample(range(n),2)); L0=random.randrange(15)
    np_=[k for k,x in enumerate(kinds) if x[0]=='p']; tot=Counter()
    for a in range(16):
        for hs in itertools.product((0,1),repeat=len(np_)+2):
            c=[[None,None,None] for _ in range(n)]; c[pos][1]=(L0,a)
            for k,x in enumerate(kinds): c[slots[k]][0]=x if x[0]=='g' else ('p',x[1],0,hs[np_.index(k)],0)
            for q,r in enumerate(rest): c[r][2]=(0,hs[len(np_)+q])
            c=lattice(n,6,c)
            tot[tuple((k,x[0][2]) for k,x in enumerate(c) if x[0] and x[0][0]=='p')+tuple(c[r][2][0] for r in rest)]+=1
    # quantum: order of meetings = nearest pointer first; records on rest digits = parities of passing pointers
    order=[k for k in reversed(range(4))]; dist={}
    def go(R,idx,m):
        if idx==4: dist[tuple(sorted(m.items()))]=dist.get(tuple(sorted(m.items())),0)+np.trace(R).real; return
        k=order[idx]; x=kinds[k]
        if x[0]=='g': U=gates[x[1]][0]; go(U@R @ U.conj().T,idx+1,m); return
        for r in (0,1):
            E=(np.eye(4)+(-1)**r*mat(x[1],2))/2; Q=E@R@E
            if np.trace(Q).real>1e-12: go(Q,idx+1,{**m,k:r})
    go(np.eye(4)/4,0,{})
    ex={}
    for m,pr in dist.items():
        m=dict(m); key=tuple(sorted((slots[k]+6,v) for k,v in m.items())); rr=[]
        for r in rest:
            s=0
            for k,v in m.items():
                if slots[k]<=r<slots[k]+6:   # passes r at time r-slot ; meets the room at time (pos-slot)/2
                    s^= v if r-slots[k]>=(pos-slots[k])//2 else 0
            rr.append(s)
        key=key+tuple(rr); ex[key]=ex.get(key,0)+pr
    q={k:v/sum(tot.values()) for k,v in tot.items()}
    good&=set(q)==set(ex) and all(abs(q[k]-ex[k])<1e-9 for k in q); vis+=len(q)
rec('lattice law: 14 random patterns (pointers, gates, transport, record digits) = quantum circuit exactly', good and vis>40)
# 5. square and C
rows=[['XI','IX','XX'],['IZ','ZI','ZZ'],['XZ','ZX','YY']]; cols=[[rows[r][c] for r in range(3)] for c in range(3)]
def run(i,a,seq,hs):
    out=[]
    for p,h in zip(seq,hs): out.append(w.val(i,a,p)); i,a=w.test(i,a,p,h)
    return out,(i,a)
sq=all(sum((-1)**(sum(run(i,a,[P(x) for x in c],h)[0])+(k==5)) for k,c in enumerate(rows+cols))==6 for i in range(15) for a in range(16) for h in itertools.product((0,1),repeat=3))
rec('square sum 6 in every run, whatever the hidden digits; bound for fixed answers 4', sq and max(sum(s*np.prod([v[r*3+c] for r,c in l]) for l,s in zip([[(r,c) for c in range(3)] for r in range(3)]+[[(r,c) for r in range(3)] for c in range(3)],[1,1,1,1,1,-1])) for v in itertools.product((1,-1),repeat=9))==4)
diff=Counter()
for i in range(15):
    R={};K={}
    for c in rows: R.update(zip(c,run(i,0,[P(x) for x in c],(0,0,0))[0]))
    for c in cols: K.update(zip(c,run(i,0,[P(x) for x in c],(0,0,0))[0]))
    d=[x for x in R if R[x]!=K[x]]; diff[len(d)]+=1
    assert all(P(x) not in w.ctx[i] for x in d)
rec('C sees an odd number (at least 1) of the 9 answers differ between row and column; never one that is certain for Q', set(diff)<= {1,3} and diff[1]>0)
rec('C: four known digits, four tests, 16 contents told apart; Q first test on a definite content: all 15 answers certain', all(len({tuple(run(i,a,(1,2,4,8),h)[0]) for a in range(16)})==16 for i in range(15) for h in itertools.product((0,1),repeat=4)))
# 6. transition: bias d of every hidden digit, preparation of the room by two tests
def biased(L0,a0s,prep,d):
    D={}
    for a in a0s:
        for h in itertools.product((0,1),repeat=2):
            o,(i,b)=run(L0,a,prep,h); D[o[0],o[1],i,b]=D.get((o[0],o[1],i,b),0)+Fraction(1,len(a0s))*np.prod([(1-d)/2 if x else (1+d)/2 for x in h])
    return D
best={}
for d in (Fraction(0),Fraction(1,4),Fraction(1,2),Fraction(1)):
    vs=set()
    for L0 in range(15):
        A=cells(w,L0)[0]
        for p1,p2 in itertools.product(range(1,16),repeat=2):
            if p1==p2 or w.om[p1][p2]: continue
            D=biased(L0,A,(p1,p2),d); i=next(iter(D))[2]
            tot=0
            for x in sum(rows,[]):
                r=[c for c in rows if x in c][0]; k=[c for c in cols if x in c][0]
                # conditioned on the preparation records
                for o in {(z[0],z[1]) for z in D}:
                    er=ek=0
                    for z,pr in D.items():
                        if (z[0],z[1])!=o or pr==0: continue
                        er+=pr*(-1)**run(z[2],z[3],[P(y) for y in r],(0,0,0))[0][r.index(x)]
                        ek+=pr*(-1)**run(z[2],z[3],[P(y) for y in k],(0,0,0))[0][k.index(x)]
                    tot+=abs(er-ek)
            vs.add(tot)
    best[d]=(min(vs),max(vs))
print('   visible row/column change for bias d (min, max over preparations):',{str(k):(str(a),str(b)) for k,(a,b) in best.items()})
rec('visible change: 0 for all at d=0; largest over preparations exactly 2d', all(b==2*d for d,(a,b) in best.items()) and best[0]==(0,0))
# disturbance and joint naming: certain q, test p that excludes q
okd=True
for i in range(15):
    for A in cells(w,i)[:1]:
        for q in w.ctx[i]:
            for p in range(1,16):
                if q and w.om[p][q]:
                    okd&=all(run(i,a,(p,q),(h,0))[0][1]==w.val(i,a,q)^h for a in A for h in (0,1))
rec('an excluded test turns a certain answer iff h=1: disturbance (1-d)/2, both values named with chance (1+d)/2', okd)
# 7. C knows the whole content; tests by pointers with unknown digits: after two compatible tests C is where Q is
two=True
for i in range(15):
    for a in range(16):
        for p1,p2 in itertools.product(range(1,16),repeat=2):
            if p1==p2 or w.om[p1][p2]: continue
            D=Counter(run(i,a,(p1,p2),h)[1] for h in itertools.product((0,1),repeat=2))
            two&=len(D)==4 and {x[1] for x in D} in [set(A) for A in cells(w,next(iter(D))[0])]
rec('C loses its lead after two compatible tests with fresh unknown digits (never recovered without the list of digits)', two)
def rank(rows):
    piv={};r=0
    for v in rows:
        while v:
            h=v.bit_length()-1
            if h in piv: v^=piv[h]
            else: piv[h]=v;r+=1;break
    return r
def learned(K,steps,known,pref=None):
    # room digits a0 = bits 0..3, h_k = bits 4+k.  linear parts only
    A=[1<<b for b in range(4)]; m=[0]*K; h=[1<<(4+k) for k in range(K)]
    for k in known: h[k]=0
    for st in steps:
        if st[0]=='t':
            _,k,p=st; v=0
            for b in range(4):
                if w.om[1<<b][p]: v^=A[b]
            m[k]^=v
            for b in range(4):
                if p>>b&1: A[b]^=h[k]
        else: _,k,l=st; m[l]^=m[k]; h[k]^=h[l]
    # combinations of records free of unknown h : rank(m) - rank(m restricted to h part)
    return rank(m)-rank([x>>4 for x in m]), m
mx=Counter()
for t in range(30000):
    K=random.randint(1,7); kn=random.sample(range(K),random.randint(0,min(K,3)))
    st=[('t',random.randrange(K),random.randrange(1,16)) if random.random()<.7 or K<2 else ('c',*random.sample(range(K),2)) for _ in range(random.randint(1,14))]
    r,_=learned(K,st,kn); mx[len(kn)]=max(mx[len(kn)],r)
print('   most digits of the first content learned, by number of known pointer digits:',dict(mx))
rec('knowledge bound: 2 digits with unknown pointers, whatever is reused, sent back or copied; +1 per known digit', mx[0]==2 and mx[1]==3 and mx[2]==4)
# 7b. used pointers, a second room, records with and without a trace (opponent X6)
def learned2(known_B, traceless, K, steps):
    # digits: room A 0..3, room B 4..7, partner digits 8+k
    A=[1<<b for b in range(4)]; B=[0 if b in known_B else 1<<(4+b) for b in range(4)]
    m=[0]*K; h=[0 if k in traceless else 1<<(8+k) for k in range(K)]
    for st in steps:
        if st[0]=='t':
            _,R,k,p=st; T=(A,B)[R]; v=0
            for b in range(4):
                if w.om[1<<b][p]: v^=T[b]
            m[k]^=v
            for b in range(4):
                if p>>b&1: T[b]^=h[k]
        elif st[0]=='c': _,k,l=st; m[l]^=m[k]; h[k]^=h[l]
        else:
            _,R,g=st; T=(A,B)[R]; G=gates[g][1]; new=[0]*4
            for b in range(4):
                for t in range(4):
                    if G[1<<b]>>t&1: new[t]^=T[b]
            T[:]=new
    return rank(m)-rank([x>>4 for x in m])
def rprog(K):
    st=[]
    for _ in range(random.randint(2,18)):
        r=random.random()
        if r<.7 or K<2: st.append(('t',random.randrange(2),random.randrange(K),random.randrange(1,16)))
        elif r<.85: st.append(('c',*random.sample(range(K),2)))
        else: st.append(('g',random.randrange(2),random.randrange(6)))
    return st
mm={}
for name,kb,tl in (('B half known',(2,3),0),('B fully known',(0,1,2,3),0),('B half known, one traceless record',(2,3),1)):
    mm[name]=0
    for t in range(20000):
        K=random.randint(2,7); mm[name]=max(mm[name],learned2(kb,range(tl),K,rprog(K)))
# directed attacks: used pointer moves on to B
att=lambda kb,p2,q2: learned2(kb,(),4,[('t',0,0,1),('t',1,0,p2),('t',1,1,q2),('t',0,2,4)])
exh={kb:max(att(kb,p,q) for p in range(1,16) for q in range(1,16)) for kb in ((2,3),(0,1,2,3))}
print('   digits of A learned with reused pointers, second room, gates, copies:',mm,'| directed attack on X,Z of one carrier:',exh)
both=[('t',0,0,1),('t',1,0,1),('t',1,1,4),('t',0,2,4),('t',0,3,2),('t',1,3,2),('t',1,4,8),('t',0,5,8)]
full={kb:learned2(kb,(),6,both) for kb in ((2,3),(0,1,2,3))}; print('   the same attack on both carriers:',full)
rec('used pointers and a second half-known room give Q nothing beyond 2 digits; a fully known second room gives C-like reading', mm['B half known']==2 and mm['B fully known']>2 and full[2,3]==2 and full[0,1,2,3]==4 and mm['B half known, one traceless record']==3 and exh[2,3]==1 and exh[0,1,2,3]==2)
undo={0:Counter(),1:Counter()}
for i in range(15):
    for a in range(16):
        for p in range(1,16):
            for h in (0,1):
                for hr in (0,1):
                    j,b,_,m,h2,e=contact(i,a,p,0,h,0)       # look
                    i2,b2,_,m2,_,e2=contact(j,b,p,m,h2^hr,e)  # copy on a record with partner hr, then send back
                    undo[hr][(i2==i and m2==0 and e2==0, b2==a, b2==a^p)]+=1
rec('look, copy, send back: traceless record restores the room every time; a record with partner digit 1 leaves the kick p', set(undo[0])=={(True,True,False)} and set(undo[1])=={(True,False,True)})
rec('delayed recovery: the list of h turns 4 old records of Q into the whole first content', all(len({tuple(run(i,a,(1,2,4,8),h)[0]) for a in range(16)})==16 for i in range(15) for h in itertools.product((0,1),repeat=4)))
rec('passing k rest digits of bias d leaves bias d^(k+1)', all(sum(np.prod([(1-d)/2 if x else (1+d)/2 for x in c])*(-1)**(sum(c)%2) for c in itertools.product((0,1),repeat=k+1))==d**(k+1) for d in (Fraction(1,2),Fraction(9,10)) for k in range(5)))
# 8. a silent test by C (h=0) between Q's tests; a test by C with fair digits it knows is an ordinary quantum test for Q
def dist(st,seq):
    cur={((),i,a):1 for i,a in st}
    for p in seq:
        nx={}
        for (o,i,a),c in cur.items():
            for h in (0,1):
                k=(o+(w.val(i,a,p),),)+w.test(i,a,p,h); nx[k]=nx.get(k,0)+c
        cur=nx
    D=Counter()
    for (o,i,a),c in cur.items(): D[o]+=c
    return D
sil=Counter()
for i in range(15):
    A=[(i,a) for a in cells(w,i)[0]]
    for p in range(1,16):
        B=[w.test(i,a,p,0) for _,a in A]
        for q in range(1,16): sil['one',dist(A,(q,))==dist(B,(q,))]+=1
        if i in (0,7):
            for q in itertools.product(range(1,16),repeat=2): sil['two',dist(A,q)==dist(B,q)]+=1
print('   Q after a silent test by C:',dict(sil))
rec("a silent test by C changes none of Q's single tests, but some of Q's pairs of tests", sil['one',False]==0 and sil['two',False]>0)
# 9. two rooms joined by unread pointers and parted: square game
def game(LA,LB):
    prep=[P(x) for x in ('XI','ZI','IX','IZ')]; g=0
    for r in range(3):
        for c in range(3):
            st=[[LA,0,[]],[LB,0,[]]]; nh=0; pv=[]
            def rd(R,p): i,s,k=st[R]; return (w.f[i][p]^w.om[s][p], p<<(4*R)|sum(1<<(8+h) for h,q in k if w.om[q][p]))
            def ki(R,p,h): i,s,k=st[R]; st[R]=[w.to[i][p],s^w.sh[i][p],k+[(h,p)]]
            for p in prep:
                u,v=rd(0,p),rd(1,p); pv.append((u[0]^v[0],u[1]^v[1])); ki(0,p,nh); ki(1,p,nh); nh+=1
            out=[None,None]
            for R,seq,want in ((0,rows[r],c),(1,cols[c],r)):
                for t,x in enumerate(seq):
                    if t==want: out[R]=rd(R,P(x))
                    ki(R,P(x),nh); nh+=1
            x=rows[r][c]; p=P(x); z=[out[0][0]^out[1][0],out[0][1]^out[1][1]]
            for k,b in enumerate((0,2,1,3)):
                if p>>b&1: z[0]^=pv[k][0]; z[1]^=pv[k][1]
            g+= z[1]==0 and z[0]==x.count('Y')%2
    return g
rec('two rooms joined and parted: 8 of 9 cells agree with quantum theory for all 225 starts, 9 is impossible (local limit)', all(game(a,b)==8 for a in range(15) for b in range(15)))
# 10. unread pointer used again
from reuse import quantum, model
b1=quantum(((0,1),(0,2),(0,1),(0,2)),1,1)
rec('X Z X Z with one unread pointer: quantum circuit gives surely 1, the law surely 0; up to 3 contacts no difference', b1=={1:1} and all(model(((0,1),(0,2),(0,1),(0,2)),W[1],1,L)=={1:0} for L in range(3)) and all(quantum(s,1,1)==model(s,W[1],1,L) for T in (1,2,3) for s in itertools.product([(0,1),(0,2),(0,3)],repeat=T) for L in range(3)))
# 11. sign rules
def lines(n):
    v=W[n]; return sorted({tuple(sorted((p,q,p^q))) for p in range(1,v.N) for q in range(p+1,v.N) if not v.om[p][q]})
l2=lines(2); cob=rank([sum(1<<i for i,l in enumerate(l2) if p in l) for p in range(1,16)])
l3=lines(3); ix={l:i for i,l in enumerate(l3)}; cob3=rank([sum(1<<i for i,l in enumerate(l3) if p in l) for p in range(1,64)])
cons=[]
bit=lambda p,q:0 if p==q else 1<<ix[tuple(sorted((p,q,p^q)))]
for p in range(1,64):
    for q in range(p+1,64):
        if W[3].om[p][q]: continue
        for r in range(q+1,64):
            if r!=p^q and not W[3].om[p][r] and not W[3].om[q][r]:
                for x,y,z in ((p,q,r),(q,r,p),(r,p,q)): cons.append(bit(x,y)^bit(x^y,z)^bit(y,z)^bit(x,y^z))
rec('sign rules: two carriers 2^15 = 2^10 renamings x 32 kinds; three carriers: consistent rules 2^57 = 2^56 x 2 kinds', (len(l2)-cob,len(l3)-rank(cons),cob3)==(5,57,56))
cn=lambda n:n%2+n//2%2+n//4%2
y3=lambda r:cn((r&7)&(r>>3))
bl=lambda p,q:(y3(p)+y3(q)+2*cn((p>>3)&(q&7))+3*y3(p^q))%4==2
o3=W[3].om
rec('the Pauli sign meets every hypothesis of the Lean theorem two_sign_rules (not vacuous)', all(bl(p,q)==bl(q,p)==bl(p,p^q) for p in range(64) for q in range(64)) and not any(bl(p,p) or bl(p,0) for p in range(64)) and all((bl(p,q)^bl(p^q,r))==(bl(q,r)^bl(p,q^r)) for p in range(64) for q in range(64) if not o3[p][q] for r in range(64) if not o3[p][r] and not o3[q][r]))
pairs=[(s,[P('XYZ'[k]+'XYZ'[s[k]]) for k in range(3)]) for s in itertools.permutations(range(3))]
par=lambda s:sum(s[a]>s[b] for a in range(3) for b in range(a+1,3))%2
real=0;hil=0
for bits in itertools.product((0,1),repeat=6):
    if bits[0]: continue   # renaming turns all six
    tab={frozenset(l):e for (s,l),e in zip(pairs,bits)}
    v=make(2,lambda p,q:tab.get(frozenset((p,q,p^q)),0)); real+=onestep(v,0)
    cyc={par(s):set() for s,_ in pairs}
    for (s,_),e in zip(pairs,bits): cyc[par(s)].add(e)
    hil+= all(len(x)==1 for x in cyc.values())
rec('all 32 kinds for two carriers run as laws of the same form (repeatable, undisturbed compatible tests); 2 have operators', real==32 and hil==2)
print('all as expected' if all(ok) else 'SOMETHING FAILED')
