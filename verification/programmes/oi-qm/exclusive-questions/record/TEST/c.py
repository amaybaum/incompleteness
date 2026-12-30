import itertools, random
from fractions import Fraction as Q
import numpy as np
# ---- toy cell: order (x,p,a,b); a known; b unknown (or known)
J = np.array([[0,1,0,0],[1,0,0,0],[0,0,0,1],[0,0,1,0]])
def det_by(rows, tgt, known):
    # is functional tgt fixed by the rows plus the known functionals?  span test over F2
    basis = {0}
    for r in list(rows) + list(known):
        basis |= {b ^ r for b in basis}
    return tgt in basis
X, P, A, B = 1, 2, 4, 8
def w(u, v):  # form on bit masks
    b = lambda n, i: (n >> i) & 1
    return (b(u,0)*b(v,1)+b(u,1)*b(v,0)+b(u,2)*b(v,3)+b(u,3)*b(v,2)) % 2
def count(sympl):
    n = 0; res = {k: [0,0,0,0] for k in ("one known","both known")}
    for r in itertools.permutations(range(1,16), 4):
        if sympl:
            if not (w(r[0],r[1])==1 and w(r[2],r[3])==1 and not any(w(r[i],r[j]) for i in (0,1) for j in (2,3))): continue
        s = {0}
        ok = True
        for v in r:
            if v in s: ok = False; break
            s |= {t ^ v for t in s}
        if not ok: continue
        n += 1
        for k, kn in (("one known",[A]),("both known",[A,B])):
            c1 = [det_by(r[:2],t,kn) for t in (X,P)]; c2 = [det_by(r[2:],t,kn) for t in (X,P)]
            fx, fp = c1[0] and c2[0], c1[1] and c2[1]
            res[k][0]+=fx; res[k][1]+=fp; res[k][2]+= fx and fp; res[k][3]+= (c1[0] and c1[1]) or (c2[0] and c2[1])
    return n, res
print("two-cell laws: [x fact, p fact, pair fact, pair in ONE region]")
print(" area-preserving", count(True)); print(" all linear     ", count(False))
# ---- four-cell encoding, exact integers
Xm = np.array([[0,1],[1,0]]); Zm = np.array([[1,0],[0,-1]]); I = np.eye(2,dtype=int)
def T(*m):
    o = np.array([[1]])
    for k in m: o = np.kron(o,k)
    return o
V = np.zeros((16,2),dtype=int); V[0,0]=V[15,0]=1; V[3,1]=V[12,1]=1
e = lambda M,N: np.array_equal(M @ V, V @ N)
print("encoding: X on 12, X on 34, Z on 13, Z on 24:", e(T(Xm,Xm,I,I),Xm), e(T(I,I,Xm,Xm),Xm), e(T(Zm,I,Zm,I),Zm), e(T(I,Zm,I,Zm),Zm), "| control, X on 13:", e(T(Xm,I,Xm,I),Xm))
# ---- blurred qubit questions
for s in (Q(1),Q(5,7),Q(7,10),Q(1,2)):
    print("sharpness", s, "joint table positive:", 2*s*s<=1, " upper bound 2*s^2<=1 violated:", 2*s*s>1)
# ---- erased-fact check: CNOT-type copy in the X basis, undone, leaves Z untouched
C = np.array([[1,0,0,0],[0,1,0,0],[0,0,0,1],[0,0,1,0]]); print("copy undone = nothing happened:", np.array_equal(C @ C, np.eye(4,dtype=int)))
# ---- additive rule: all (x,p), known random surroundings, cubic lattice
def step(u,v,q,rnd=False):
    s = sum(np.roll(u,d,a) for a in range(u.ndim) for d in (1,-1))
    return ((((s+1)//3) if rnd else s) - v) % q, u
rng = np.random.default_rng(1)
for rnd in (False,True):
  for q in (2,3,5,6,12):
    L=5; good=True; hold=[]
    for trial in range(3):
        u0=rng.integers(0,q,(L,)*3)*(trial>0); v0=rng.integers(0,q,(L,)*3)*(trial>0)
        seen=[{} for _ in range(6)]
        for x in range(q):
            for p in range(q):
                u=u0.copy(); v=v0.copy(); u[2,2,2]=x; v[2,2,2]=p
                for _ in range(2): u,v=step(u,v,q,rnd)
                for i,(a,b,c) in enumerate(((1,2,2),(3,2,2),(2,1,2),(2,3,2),(2,2,1),(2,2,3))):
                    seen[i].setdefault((int(u[a,b,c]),int(v[a,b,c])),set()).add((x,p))
        hold.append([len(s) for s in seen])
    print("rounded" if rnd else "additive","q",q,"distinct neighbour contents out of",q*q,hold)
