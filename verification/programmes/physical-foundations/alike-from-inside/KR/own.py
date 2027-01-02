# Own contents: all one-to-one contacts of two bodies that keep the countable functions, counted without the theorem.
# A contact keeps F x F exactly if it keeps the projector K x K (K = projector on F).  Exact integers, complete search by backtracking.
from fractions import Fraction as Fr
from itertools import combinations_with_replacement as cwr, product, permutations
def projector(basis,N):
    B=[]
    for v in basis:
        v=[Fr(x) for x in v]
        for b in B: c=sum(x*y for x,y in zip(v,b))/sum(y*y for y in b); v=[x-c*y for x,y in zip(v,b)]
        if any(v): B.append(v)
    return [[sum(b[i]*b[j]/sum(y*y for y in b) for b in B) for j in range(N)] for i in range(N)],len(B)
def autos(M,limit=200000):
    N=len(M); ids={}; C=[[ids.setdefault(x,len(ids)) for x in r] for r in M]; sig=[tuple(sorted(r))+(C[i][i],) for i,r in enumerate(C)]; out=[]
    def go(T):
        k=len(T)
        if len(out)>=limit: return
        if k==N: out.append(tuple(T)); return
        for z in range(N):
            if z not in T and sig[z]==sig[k] and all(C[z][T[i]]==C[k][i] for i in range(k)): go(T+[z])
    go([]); return out
def kron(A,B): a,b=len(A),len(B); return [[A[i//b][j//b]*B[i%b][j%b] for j in range(a*b)] for i in range(a*b)]
def parts(T,a,b):   # the property of the theorem
    u=lambda x,y:divmod(T[x*b+y],b)
    return all((u(x,y)[1]!=u(x2,y2)[1] or u(x2,y)[1]==u(x,y)[1]) and (u(x,y)[0]!=u(x2,y2)[0] or u(x2,y)[0]==u(x,y)[0]) for x in range(a) for y in range(b) for x2 in range(a) for y2 in range(b))
def connected(K):
    S={0};st=[0]
    while st:
        i=st.pop()
        for j,x in enumerate(K[i]):
            if x!=0 and j not in S: S.add(j); st.append(j)
    return len(S)==len(K)
W={}
for N in (3,4):
    for f in cwr(range(0,6),N-1):                      # two independent looks: 1 and a number f
        f=(0,)+f
        if len(set(f))==N: W[('1,f',f)]=[[1]*N,f]
for n in product(range(-4,5),repeat=3):                # four contents, three looks: everything at right angles to n
    n=n+(-sum(n),)
    if any(n) and list(n)==sorted(n) and abs(n[3])<=6 and sum(x!=0 for x in n)>2:
        b=[[1]*4]+[[int(i==a)*n[c]-int(i==c)*n[a] for i in range(4)] for a in range(4) for c in range(a)]; W[('perp',n)]=b
tot=good=0; kinds={}
for (k,f),b in W.items():
    N=len(f); K,d=projector(b,N); one=autos(K); con=connected(K); A=autos(kron(K,K)); ok=all(parts(T,N,N) for T in A); tot+=len(A)
    key=(N,d,"no ordinary part" if con else "ordinary part"); c=kinds.setdefault(key,[0,0,0,0]); c[0]+=1; c[1]+=len(A); c[2]+=ok; c[3]+=len(A)==2*len(one)**2
for k,c in sorted(kinds.items()): print(f"{k[0]} contents, {k[1]} looks, {k[2]}: {c[0]} worlds, {c[1]} contacts in all; only exchanges of parts in {c[2]}; number = 2*(changes of one body)^2 in {c[3]}")
sq,_=projector([[1]*4,[1,1,0,0],[1,0,1,0]],4); tri,_=projector([[1]*3,[0,1,3]],3)
print("square with square:",len(autos(kron(sq,sq))),"contacts; unlike bodies (4 and 3 contents):",len(autos(kron(sq,tri))),"contacts, all turns of each:",len(autos(sq))*len(autos(tri)))
# linear bodies: body of n bits, countable = signs (-1)^(s.x) for s in S; contact = linear map of the 2n-bit labels keeping S x S
def lin(S,n):
    S=sorted(S); P=[s|(t<<n) for s in S for t in S]; PS=set(P); N=2*n
    basis=[1<<i for i in range(N)]
    # use a basis made of labels in S x S
    bas=[]; span={0}
    for p in P:
        if p not in span: bas.append(p); span|={x^p for x in span}
    if len(span)<1<<N: return None
    res=0; bad=0
    def go(img,i,mp):
        nonlocal res,bad
        if i==len(bas):
            res+=1
            low=(1<<n)-1; L=lambda v:mp[v]
            # refinement: labels of body 1 split into those sent to body 1 and to body 2, and both pieces are labels of body 1
            inv={v:k for k,v in mp.items()}
            if any((inv[mp[s]&low]>>n) for s in S) or any((inv[mp[s]&(low<<n)]>>n) for s in S): bad+=1
            return
        for q in P:
            if q in mp.values(): continue
            new={a^bas[i]:b^q for a,b in mp.items()}
            if all((a in PS)==(b in PS) for a,b in new.items()): go(img+[q],i+1,{**mp,**new})
    go([],0,{0:0}); return res,bad
from itertools import combinations
seen=set()
def canon(S,n):
    best=None
    for v in permutations(range(1,1<<n),n):
        m={0:0}
        for i,x in enumerate(v): m.update({a|(1<<i):b^x for a,b in list(m.items())})
        if len(set(m.values()))<1<<n: continue
        t=tuple(sorted(m[s] for s in S)); best=t if best is None or t<best else best
    return best
for n in (2,3):
    for r in range(n,1<<n):
        for c in combinations(range(1,1<<n),r):
            S=(0,)+c; k=(n,canon(S,n))
            if k in seen: continue
            seen.add(k); stab=[h for h in range(1,1<<n) if all(s^h in S for s in S)]
            if stab: continue
            x=lin(S,n)
            if x: print(f"{n}-bit body, {len(S)} labels {S}: no ordinary part; {x[0]} linear contacts, {x[1]} not an exchange of parts")
