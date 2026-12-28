import numpy as np
from itertools import product
P=1000003
I=np.eye(2,dtype=int);X=np.array([[0,1],[1,0]]);Z=np.diag([1,-1]);J=np.array([[0,-1],[1,0]])
L={'I':I,'X':X,'Z':Z,'J':J}
def w(s):
    r=np.eye(1,dtype=int)
    for c in s:r=np.kron(r,L[c])
    return r
# strings closed up to scalar: product of letters
import functools
def mulL(a,b):
    M=L[a]@L[b]
    for k,v in L.items():
        if (M==v).all(): return k,1
        if (M==-v).all(): return k,-1
def com(p,q):
    s1=s2=1;r=''
    for a,b in zip(p,q):
        k,u=mulL(a,b);_,v=mulL(b,a);s1*=u;s2*=v;r+=k
    return r if s1!=s2 else None
def close(g):
    cur=set(g)
    while True:
        n={c for p in cur for q in cur for c in [com(p,q)] if c}-cur
        if not n:return cur
        cur|=n
rng=np.random.default_rng(0)
def rep(name,g,n):
    A=close(g);v=rng.normal(size=2**n);r=np.linalg.matrix_rank(np.array([w(a)@v for a in A]))
    print(name,"dim",len(A),"of",2**(n-1)*(2**n-1),"| orbit dim",r,"of",2**n-1)
loc3=['JII','IJI','IIJ']
rep("pair, one-sided XJ,ZJ",['JI','IJ','XJ','ZJ'],2)
rep("3 cells 1<-2, 2<-3 (XJI, IXJ)",loc3+['XJI','ZJI','IXJ','IZJ'],3)
rep("3 cells XJI, IJX (middle always J)",loc3+['XJI','ZJI','IJX','IJZ'],3)
rep("3 cells JXI, IXJ (middle always X)",loc3+['JXI','JZI','IXJ','IZJ'],3)
rep("3 cells both kinds",loc3+['XJI','JXI','IXJ','IJX'],3)
loc4=['JIII','IJII','IIJI','IIIJ']
rep("4 cells star centre J",loc4+['XJII','ZJII','IJXI','IJZI','IJIX','IJIZ'],4)
# Lemma 2.18: JJ restricted to any 3-dim subspace is indefinite: eigenvalues (-1,-1,1,1), interlacing
print("eig JJ",np.linalg.eigvalsh(np.kron(J,J)))
