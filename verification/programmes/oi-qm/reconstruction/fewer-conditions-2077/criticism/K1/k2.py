# independent check: linear conserved assignments, numeric Lie-matrix form mod P (not Pauli-commutator code of E)
import numpy as np
P=1000003
I=np.eye(2,dtype=complex);X=np.array([[0,1],[1,0]],complex);Y=np.array([[0,-1j],[1j,0]]);Z=np.diag([1,-1]).astype(complex)
def kr(*a):
    r=np.eye(1)
    for x in a:r=np.kron(r,x)
    return r
def space(g,T):
    n=len(g)*len(T);rows=[]
    C=[[ (-1j*(h@t-t@h)).ravel() for t in T] for h in g]
    for i in range(len(g)):
        for j in range(i,len(g)):
            M=np.zeros((g[0].size,n),complex)
            for a in range(len(T)):
                M[:,j*len(T)+a]+=C[i][a]; M[:,i*len(T)+a]+=C[j][a]
            rows.append(M)
    A=np.vstack(rows);A=np.vstack([A.real,A.imag]);A=A[np.abs(A).sum(1)>0]
    G=A.T@A; w=np.linalg.eigvalsh(G); 
    return int((w<1e-8).sum()), G
S=[X,Y,Z]
# hidden third qubit touched by cell 2 only
g=[kr(a,I,I) for a in S]+[kr(I,a,b) for a in S+[I] for b in S+[I]][:-1]
M0=[kr(a,I,I) for a in S]+[kr(I,a,I) for a in S]+[kr(a,b,I) for a in S for b in S]
d,G=space(g,M0); w,v=np.linalg.eigh(G); ph=v[:,0].reshape(len(g),len(M0))
print("hidden third qubit: dim",d,"| energy sits on law indices",sorted(set(np.nonzero(np.abs(ph)>1e-8)[0])),"readings",sorted(set(np.nonzero(np.abs(ph)>1e-8)[1])))
# complex pair
g=[kr(a,I) for a in S]+[kr(I,a) for a in S]+[kr(a,b) for a in S for b in S]
print("complex pair:",space(g,g)[0])
# real pair with ALL its readings
R=[I,X,Z];g=[kr(1j*0+Y,I),kr(I,Y)]+[kr(Y,a) for a in(X,Z)]+[kr(a,Y) for a in(X,Z)]
T=[kr(a,b) for a in R for b in R][1:]+[kr(Y,Y)]
print("real pair, all readings:",space(g,T)[0])
