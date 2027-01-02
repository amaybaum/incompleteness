# three bodies, every contact with a mirrored device (one law for all): each pair is quantum under another name, the loop isn't
import numpy as np, itertools as it
s=[np.eye(2),np.diag([1,-1]),np.array([[0,1],[1,0]]),np.array([[0,-1j],[1j,0]])]
L=np.array([np.kron(np.kron(a,b),c) for a in s for b in s for c in s]); lab=list(it.product(range(4),repeat=3))
def sup(U): return np.einsum('aij,jk,bkl,il->ab',L,U,L,U.conj(),optimize=True).real/8
def cn(c,t):
    U=np.zeros((8,8))
    for i in range(8):
        b=[(i>>2)&1,(i>>1)&1,i&1]; b[t]^=b[c]; U[b[0]*4+b[1]*2+b[2],i]=1
    return U
def mir(j): return np.diag([-1. if a[j]==3 else 1. for a in lab])
def R1(k): c,q=np.cos(np.pi/3*k),np.sin(np.pi/3*k); M=np.eye(4); M[1,1]=c;M[1,2]=-q;M[2,1]=q;M[2,2]=c; return M
def R(k): return np.kron(np.kron(R1(k[0]),R1(k[1])),R1(k[2]))
hexa=[np.array([1,np.cos(np.pi/3*k),np.sin(np.pi/3*k),0]) for k in range(6)]
pr=np.array([np.kron(np.kron(a,b),c) for a in hexa for b in hexa for c in hexa]).T
C={p:sup(cn(*p)) for p in it.permutations(range(3),2)}
for nm,f in(("quantum",lambda i,j:C[i,j]),("mirrored device",lambda i,j:mir(j) @ C[i,j] @ mir(j))):
    def low(seq):
        lo=9;ks=[(0,0,0),(1,0,0),(0,1,0),(0,0,1),(1,1,0),(0,1,1),(1,0,1),(1,1,1)]
        for k in ks:
            A=f(*seq[1]) @ R(k) @ f(*seq[0]) @ pr
            for l in ks if len(seq)==3 else [None]:
                lo=min(lo,(pr.T @ (A if l is None else f(*seq[2]) @ R(l) @ A)).min()/8)
        return lo
    print(nm,": one pair, both roles %.3f | chain 1-2, 2-3 %.3f | loop 1-2, 2-3, 1-3 %.3f"%(low([(0,1),(1,0)]),low([(0,1),(1,2)]),low([(0,1),(1,2),(0,2)])))
