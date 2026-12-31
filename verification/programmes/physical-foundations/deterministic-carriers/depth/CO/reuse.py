# pointers used again without being read: compare deterministic parities of final records with the coherent quantum circuit
import itertools,random
from world import make
from fractions import Fraction
def mul(A,B,n):  # Pauli = (k, x, z) = i^k X^x Z^z
    return ((A[0]+B[0]+2*bin(A[2]&B[1]).count('1'))%4, A[1]^B[1], A[2]^B[2])
def quantum(seq,n,K):
    # qubits: room 0..n-1, pointer n..n+K-1. Heisenberg images of Z_ptr
    R=[]
    def P(p): x=p&((1<<n)-1); z=p>>n; return (bin(x&z).count('1')%4,x,z)
    # contact (k,p): Z_k -> Z_k P ; Q(room) -> Q * X_k^{[Q,P]}
    def conj(O,k,p):
        # split O = i^t * prod: rebuild from generators X_j, Z_j
        out=(O[0],0,0); Pp=P(p); T=n+K
        img=[]
        for j in range(T):
            for typ in 'X','Z':
                if not ((O[1] if typ=='X' else O[2])>>j&1): continue
                g=(0,1<<j,0) if typ=='X' else (0,0,1<<j)
                img.append((typ,j,g))
        img=[y for y in img if y[0]=='X']+[y for y in img if y[0]=='Z']
        for typ,j,g in img:
            if j<n:
                anti=(bin(g[1]&Pp[2]).count('1')+bin(g[2]&Pp[1]).count('1'))&1
                if anti: g=mul(g,(0,1<<(n+k),0),n)
            elif j==n+k and typ=='Z': g=mul(g,Pp,n)
            out=mul(out,g,n)
        return out
    for k in range(K):
        O=(0,0,1<<(n+k))
        for kk,p in reversed(seq): O=conj(O,kk,p)
        R.append(O)
    # room maximally mixed, pointers |0>: parity S deterministic iff product is pure Z on pointers
    det={}
    for S in range(1,1<<K):
        O=(0,0,0)
        for k in range(K):
            if S>>k&1: O=mul(O,R[k],n)
        if O[1]==0 and O[2]&((1<<n)-1)==0:
            assert O[0]%2==0; det[S]=O[0]//2
    return det
def model(seq,w,K,L0=0):
    # affine: m_k = const + [a, A_k] + sum h_j B_kj
    i=L0; c=[0]*K; A=[0]*K; B=[[0]*K for _ in range(K)]
    kick=[0]*K; shift=0   # a = a0 + shift + sum h_j kick_j
    for k,p in seq:
        c[k]^=w.om[shift][p]^w.f[i][p]; A[k]^=p
        for j in range(K): B[k][j]^=w.om[kick[j]][p]
        shift^=w.sh[i][p]; i=w.to[i][p]; kick[k]^=p
    det={}
    for S in range(1,1<<K):
        a=0;cc=0;b=[0]*K
        for k in range(K):
            if S>>k&1:
                a^=A[k];cc^=c[k];b=[x^y for x,y in zip(b,B[k])]
        if a==0 and not any(b): det[S]=cc
    return det
if __name__=='__main__':
    for n,rule in((2,'quantum'),(2,'toy')):
        w=make(n,rule)
        for K,T in((1,2),(1,3),(1,4),(2,2),(2,3),(2,4),(3,5),(4,6)):
            alls=list(itertools.product(range(K),range(1,w.N)))
            random.seed(1)
            it=itertools.product(alls,repeat=T) if len(alls)**T<60000 else (tuple(random.choice(alls) for _ in range(T)) for _ in range(20000))
            tot=bad=detn=0; ex=None; keys=0
            for s in it:
                q=quantum(s,n,K)
                for L0 in ((0,7) if len(alls)**T<4000 else (random.randrange(15),)):
                    m=model(s,w,K,L0); tot+=1
                    if q.keys()!=m.keys(): keys+=1
                    elif q!=m:
                        bad+=1; ex=ex or (s,L0,q,m)
                    detn+=bool(q)
            print(rule,'pointers',K,'contacts',T,'cases',tot,'with fixed parity',detn,'support differs',keys,'sign differs',bad,ex)
