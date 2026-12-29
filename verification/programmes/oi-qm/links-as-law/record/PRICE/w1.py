import numpy as np, itertools
I=np.eye(2);X=np.array([[0,1],[1,0]],complex);Z=np.diag([1,-1]).astype(complex);Y=np.array([[0,-1j],[1j,0]]);S=[I,X,Z,Y]
P=[np.kron(a,b) for a in S for b in S]; E=np.eye(4)
# W3
h=(X+Z)/2**.5;s=np.diag([1,1j]);cn=np.array([[1,0,0,0],[0,1,0,0],[0,0,0,1],[0,0,1,0]])
def act(U):
    M=np.array([[np.trace(P[i] @ U @ P[j] @ U.conj().T).real/4 for j in range(16)] for i in range(16)]); return np.rint(M).astype(np.int8)
gens=[act(np.kron(h,I)),act(np.kron(I,h)),act(np.kron(s,I)),act(np.kron(I,s)),act(cn)]
seen={np.eye(16,dtype=np.int8).tobytes()};fr=[np.eye(16,dtype=np.int8)]
while fr:
    n=[]
    for a in fr:
        for g in gens:
            b=g @ a;k=b.tobytes()
            if k not in seen: seen.add(k);n.append(b)
    fr=n
tot=[np.eye(16,dtype=int)[4*k]+np.eye(16,dtype=int)[k] for k in (1,2,3)]
def cons(M,ts): return all((M @ t==t).all() for t in ts)
A=[np.frombuffer(k,np.int8).reshape(16,16).astype(int) for k in seen]
keep=[M for M in A if cons(M,tot)]
sw=np.zeros((4,4));
for a in range(2):
    for b in range(2): sw[2*b+a,2*a+b]=1
print("simple contacts",len(A),"conserve all three sums:",len(keep),"exchange among them",any((M==act(sw)).all() for M in keep),"; conserve only the x sum:",sum(cons(M,tot[:1]) for M in A),"; pairing contact:",cons(act(cn),tot))
# W4: zero-sum pairs (A1B1),(A2B2); <A,B> = tr(A T(B))/4, T(B) flips every single arrow; plan sets are closed under T
sg=(E-P[5]-P[10]-P[15])/4; no=E-sg
sing=[4,8,12,1,2,3]
def leafs(depth,joint):
    # all observables as sums over branches; K = product of projections so far
    if depth==0: return [E,-E]
    sub=leafs(depth-1,joint); out=[E,-E]
    ins=[((E+P[i])/2,(E-P[i])/2) for i in sing]+([(sg,no)] if joint else [])
    seen={}
    for a in out: seen[np.round(a,6).tobytes()]=a
    for p,q in ins:
        L={};R={}
        for o in sub:
            l=p @ o @ p;r=q @ o @ q;L[(np.round(l,6)+0.0).tobytes()]=l;R[(np.round(r,6)+0.0).tobytes()]=r
        for l in L.values():
            for r in R.values():
                m=l+r;seen[(np.round(m,6)+0.0).tobytes()]=m
    return list(seen.values())
def vecs(O): return np.array([[np.trace(q @ o).real/4 for q in P] for o in O])
def smax(V):
    C=V @ V.T;b=-9
    for a in range(len(C)): 
        m=((C[a]+C).max(1)+(C[a]-C).max(1)).max();b=max(b,m)
    return b
for d,j in ((2,False),(2,True)):
    V=np.unique(np.round(vecs(leafs(d,j)),6),axis=0);print("steps",d,"question 'sum zero?'",j,"plans",len(V),"max S",round(float(smax(V)),4))
O3=leafs(3,True) if len(leafs(2,True))<700 else None
if O3:
    V=np.unique(np.round(vecs(O3),5),axis=0);print("3 steps plans",len(V))
    if len(V)<4500: print("max S",round(float(smax(V)),4))
