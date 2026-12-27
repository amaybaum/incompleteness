import numpy as np, itertools
rng=np.random.default_rng(0)
def J(d,i,j): m=np.zeros((d+1,d+1));m[i+1,j+1]=-1;m[j+1,i+1]=1;return m
def B(d,w): m=np.zeros((d+1,d+1));m[0,w+1]=m[w+1,0]=1;return m
def expm(Z,t): 
    v,U=np.linalg.eig(Z);return (U@np.diag(np.exp(t*v))@np.linalg.inv(U)).real
def vec(a):return np.r_[1,a]
def second(Z,d,n=4000):
    m=9
    for _ in range(n):
        a,b,c=[(lambda x:x/np.linalg.norm(x))(rng.normal(size=d)) for _ in range(3)]
        w=np.kron(vec(a),vec(b));z=Z@Z@w
        for f in(np.kron(vec(-a),vec(c)),np.kron(vec(c),vec(-b))): m=min(m,f@z)
    return m
for d in(2,3,4,5): 
    print(d,"turn x boost: min 2nd order",round(second(np.kron(J(d,0,1),B(d,0)),d),3)," turn x turn",round(second(np.kron(J(d,0,1),J(d,0,1)),d),3))
d=3 # quantum control: J_z x B_z + B_z x J_z (indices 0,1 = turn about axis 2)
print("d=3 mixed kinds, axis 2:",round(second(np.kron(J(3,0,1),B(3,2))+np.kron(B(3,2),J(3,0,1)),3),5)," unequal weights:",round(second(np.kron(J(3,0,1),B(3,2))+.5*np.kron(B(3,2),J(3,0,1)),3),5))
# rank of J in so(d): smallest kernel, largest kernel of nonzero elements
for d in range(2,8):
    A=rng.normal(size=(d,d));A=A-A.T;print("d",d,"kernel generic",d-np.linalg.matrix_rank(A),"of a single turn",d-2)
# separable boundary point with all product readings > 0: T=diag(1/2,1/2) discs, diag(1/3)*3 balls
for k in(2,3): print("cells",k,"trace norm",k*(1/k),"min product probability",(1-1/k)/4)
