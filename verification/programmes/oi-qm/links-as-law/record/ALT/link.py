# largest S with simple questions and adaptive plans; one or two S=4 links tested on simple joint questions
import numpy as np, itertools, random
I=np.eye(2);X=np.array([[0,1],[1,0]]);Z=np.diag([1,-1]);Y=1j * X @ Z
P=[I,X,Z,Y]
def kron(*a):
    r=np.eye(1)
    for m in a: r=np.kron(r,m)
    return r
two=[kron(P[a],P[b]) for a in range(4) for b in range(4)]
# --- binary questions by plans on two cells: ask G, then on each branch a second question or a fixed answer
obs=set()
E=np.eye(4)
for g in range(1,16):
    G=two[g]
    comm=[h for h in range(1,16) if h!=g and np.allclose(G @ two[h],two[h] @ G)]
    opts=[s*E for s in(1,-1)]+[s*two[h] for h in comm for s in(1,-1)]
    pl=(E+G)/2; mi=(E-G)/2
    for a in opts:
        for b in opts:
            O=pl @ a+mi @ b
            v=tuple(int(round(4*np.trace(O @ t).real/4)) for t in two)
            obs.add(v)
V=np.array(sorted(obs))/4.0
G=V @ V.T
assert np.allclose(np.diag(G),1)
best=0
for i in range(len(V)):
    s=(G[i]+G).max(1)+(G[i]-G).max(1)
    best=max(best,s.max())
print("two cells per side, shared on two full pairs: questions",len(V),"largest S",best)
# control: add one angled question on each side
t=np.zeros(16);t[4]=t[8]=2**-.5
t2=np.zeros(16);t2[4]=2**-.5;t2[8]=-2**-.5
W=np.vstack([V,t,t2]);G=W @ V.T
G2=V @ W.T
print("control with questions halfway between x and p on one side:",max(((G2[i]+G2).max(1)+(G2[i]-G2).max(1)).max() for i in range(len(V))))
# --- S=4 link: xx=xp=px=+1, pp=-1, yy=e
def stab(n):
    """all or random simple states as projectors from commuting signed generators"""
def randstab(n,rng):
    ops=[];lab=[]
    while len(lab)<n:
        u=[rng.randrange(4) for _ in range(n)]
        M=kron(*[P[a] for a in u])
        if all(np.allclose(M @ o,o @ M) for o in ops):
            # independent?
            grp=[tuple([0]*n)]
            for l in lab: grp=grp+[tuple(mul(a,b) for a,b in zip(l,g)) for g in grp]
            if tuple(u) in grp: continue
            lab.append(tuple(u));ops.append(M)
    R=np.eye(2**n)
    for o in ops: R=R @ (np.eye(2**n)+rng.choice([1,-1])*o)/2
    return R
def mul(a,b): return a^b   # labels 1=x,2=p,3=y
rng=random.Random(1)
def link(e): return (kron(I,I)+kron(X,X)+kron(X,Z)+kron(Z,X)-kron(Z,Z)+e*kron(Y,Y))/4
def full(sgn): return (kron(I,I)+kron(X,X)+kron(Z,Z)-kron(Y,Y))/4
# all two-cell simple states: every maximal commuting pair with signs
S2=[]
for a in range(1,16):
    for b in range(a+1,16):
        if np.allclose(two[a] @ two[b],two[b] @ two[a]):
            for s in(1,-1):
                for r in(1,-1): S2.append((E+s*two[a]) @ (E+r*two[b])/4)
for e in(1,-1,0):
    ch=[np.trace(link(e) @ s).real for s in S2]
    print("S=4 link, yy =",e,": least chance on all",len({tuple(np.round(s,3).ravel()) for s in S2}),"two-cell simple states",round(min(ch),4))
# four cells A A' B B' ; reorder link(AB) x link(A'B')
def perm4(M):  # from order A B A' B' to A A' B B'
    T=M.reshape([2]*8); return T.transpose(0,2,1,3,4,6,5,7).reshape(16,16)
bell=[kron(I,I),kron(X,X),kron(Z,Z),-kron(Y,Y)]
def bs(a,b): return (kron(I,I)+a*kron(X,X)+b*kron(Z,Z)-a*b*kron(Y,Y))/4
H=(X+Z)/2**.5
turn=kron(I,H)
def scan(M):
    m=9
    for a,b,c,d in itertools.product((1,-1),repeat=4):
        for U in(E,turn):
            m=min(m,np.trace(perm4(M) @ np.kron(bs(a,b),U @ bs(c,d) @ U.conj().T)).real)
    return m
for e in(1,-1,0):
    print("two such links yy =",e,"joint question on both sides, least chance",round(scan(np.kron(link(e),link(e))),4))
    print("   one such link and one quantum pair",round(scan(np.kron(link(e),full(1))),4))
print("control two quantum pairs",round(scan(np.kron(full(1),full(1))),4))
M1=perm4(np.kron(link(1),full(1)));M2=perm4(np.kron(link(1),link(1)))
r1=r2=9
for _ in range(1500):
    s=randstab(4,rng); r1=min(r1,np.trace(M1 @ s).real); r2=min(r2,np.trace(M2 @ s).real)
print("1500 random four-cell simple states: link+quantum pair",round(r1,5)," link+link",round(r2,5))
