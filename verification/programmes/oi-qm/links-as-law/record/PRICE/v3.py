import numpy as np, itertools, math
I=np.eye(2);X=np.array([[0,1],[1,0]]);Z=np.diag([1,-1]);Y=np.array([[0,-1j],[1j,0]]);S=[I,X,Z,Y]
P=[np.kron(a,b) for a in S for b in S]
W=(np.kron(I,I)+np.kron(X,X)+np.kron(X,Z)+np.kron(Z,X)-np.kron(Z,Z)+np.kron(Y,Y))/4
st=[]
for i,j in itertools.combinations(range(1,16),2):
    if np.allclose(P[i] @ P[j],P[j] @ P[i]):
        for s,t in itertools.product((1,-1),repeat=2):
            M=(np.eye(4)+s*P[i]) @ (np.eye(4)+t*P[j])/4
            if not any(np.allclose(M,N) for N in st): st.append(M)
ch=[np.trace(W @ M).real for M in st];print("states",len(st),"least",min(ch).round(6),"greatest",max(ch).round(6),"eigenvalues of W",np.linalg.eigvalsh(W).round(4))
# two of them: W on (A,B),(A',B'); tensor contraction, states on (A,A') and (B,B')
w=W.reshape(2,2,2,2); st4=[M.reshape(2,2,2,2) for M in st]
def two(w1,w2):
    K=np.einsum('abcd,efgh->aecgbfdh',w1,w2).reshape(16,16)  # (A A' ; A A')(B B' ; B B')
    U=np.array([M.transpose(2,3,0,1).reshape(16) for M in st4]); return (U @ K @ U.T).real
r=two(w,w);print("two S=4 links: least",r.min().round(6),"cases below zero",(r<-1e-9).sum(),"of",r.size)
e=((np.eye(4)+P[5]+P[10]-P[15])/4).reshape(2,2,2,2); r=two(e,e);print("control two true pairs: least",abs(r.min()).round(6)); r=two(w,e);print("one S=4 link and one true pair: least",r.min().round(6))
H=(X+Z)/2**.5; g=[(I+s*M)/2 for s,M in ((1,X),(1,H))]
print("after x on the far side, chance of halfway question",(np.trace(W @ np.kron(g[1],g[0])).real/np.trace(W @ np.kron(I,g[0])).real).round(6),"(1+sqrt2)/2 =",round((1+2**.5)/2,6))
# signed permutations of three directions
from collections import Counter
Pm=[I,X,Z,Y]
def closure(gens):
    G={tuple(map(tuple,np.eye(3,dtype=int)))}
    while True:
        N={tuple(map(tuple,np.array(a) @ np.array(b))) for a in G for b in gens}|G
        if len(N)==len(G): return G
        G=N
shift=[np.diag(d) for d in ((1,-1,-1),(-1,1,-1))]
t_ord=np.array([[0,1,0],[1,0,0],[0,0,1]]);t_q=np.array([[0,1,0],[-1,0,0],[0,0,1]]);cyc=np.array([[0,0,1],[1,0,0],[0,1,0]])
def orders(G):
    c=Counter()
    for a in G:
        a=np.array(a);m=a;k=1
        while (m!=np.eye(3,dtype=int)).any(): m=m @ a;k+=1
        c[k]+=1
    return dict(sorted(c.items()))
for n,t in (("ordinary",t_ord),("quantum",t_q)):
    G=closure(shift+[t,cyc]);print(n,"group size",len(G),"det",Counter(round(np.linalg.det(np.array(a))) for a in G),"orders",orders(G))
print("both together",len(closure(shift+[t_ord,t_q,cyc])))
