# the 32 surviving turn- contacts = quantum copy times diagonal phases (multiples of 90 degrees)?
import numpy as np, itertools
X=np.array([[0,1],[1,0]],complex);Z=np.diag([1,-1]).astype(complex);Y=1j*X @ Z;P=[np.eye(2),Z,X,Y]
B=[np.kron(a,b) for a in P for b in P]; C=np.array([[1,0,0,0],[0,1,0,0],[0,0,0,1],[0,0,1,0]],complex)
S=set()
for a,b,c in itertools.product(range(4),range(4),range(2)):
    U=C @ np.kron(np.diag([1,1j**a]),np.diag([1,1j**b])) @ np.diag([1,1,1,(-1)**c])
    r=[]
    for q in range(1,16):
        M=U @ B[q] @ U.conj().T; v=np.array([np.trace(M @ b).real/4 for b in B]); t=int(np.argmax(abs(v))); r.append(int(round(v[t]))*t)
    S.add(tuple(r))
F={tuple(map(int,l.split()[7:])) for l in open("found3.txt") if l[0]=="1" and l.split()[2]=="1"}
print("quantum",len(S),"survivors turn-",len(F),"same set",S==F)
O=[l.split() for l in open("found3.txt") if l[0]=="1" and l.split()[2]=="0"]; print("survivors turn+",len(O),"of them ordinary",sum(l[5]=="1" for l in O))
