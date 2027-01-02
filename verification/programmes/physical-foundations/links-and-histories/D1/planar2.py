# Two like bodies, two counts each (z,x), one joint number j beyond the table.
# All sign patterns of a contact left by theorem B; look for a negative chance.
import numpy as np, itertools as it
s3=np.sqrt(3)
I=dict(ee=0,ez=1,ex=2,ze=3,zz=4,zx=5,xe=6,xz=7,xx=8,j=9)
def rot(k):
    t=np.pi/3*k; return np.array([[1,0,0],[0,np.cos(t),-np.sin(t)],[0,np.sin(t),np.cos(t)]])
W=[rot(k) @ np.array([1,1,0]) for k in range(6)]
def loc(k,l,rho):
    M=np.zeros((10,10)); M[:9,:9]=np.kron(rot(k),rot(l)); M[9,9]=rho**(k+l); return M
def contact(fp,fm,P,Q):
    T=np.zeros((10,10)); g=lambda a,b,v:T.__setitem__((I[b],I[a]),v)
    g('ee','ee',1);g('ze','ze',1);g('ez','zz',1);g('zz','ez',1)
    p,m=(fp+fm)/2,(fp-fm)/2
    g('ex','ex',p);g('ex','zx',m);g('zx','ex',m);g('zx','zx',p)
    (A,B)=(['xe','xz'],['xx','j'])
    for c in range(2):
        for r in range(2):
            T[I[B[r]],I[A[c]]]=P[r][c]; T[I[A[r]],I[B[c]]]=Q[r][c]
    return T
sp=[]
for s in it.product([1,-1],repeat=2):
    sp.append([[s[0],0],[0,s[1]]]); sp.append([[0,s[0]],[s[1],0]])
S0=np.zeros((10,10))
for a in range(3):
    for b in range(3): S0[3*b+a,3*a+b]=1
def swap(eta): S=S0.copy(); S[9,9]=eta; return S
starts=np.array([np.append(np.kron(a,b),0) for a in W for b in W]).T   # 10x36
eff=np.array([np.append(np.kron(a,b),0) for a in W for b in W])/4       # chances
def quantum_keys():
    # real quantum contacts |0><0|xA + s|1><1|xB, A in{1,Z}, B in {X,XZ}; letters as coefficients
    E=np.eye(2);Z=np.diag([1.,-1]);X=np.array([[0,1.],[1,0]]);Y=X @ Z  # iY up to sign, real
    L=[np.kron(a,b) for a in(E,Z,X) for b in(E,Z,X)]+[None]
    out={}
    for js in(1,-1):
        L[9]=-js*np.kron(Y,Y)   # Y_true x Y_true = -(iY)x(iY)
        for A in(E,Z):
            for B in(X,X @ Z):
                for s in(1,-1):
                    U=np.kron(np.diag([1.,0]),A)+s*np.kron(np.diag([0,1.]),B)
                    T=np.array([[np.trace(L[r] @ U @ L[c] @ U.T)/4 for c in range(10)] for r in range(10)])
                    out[tuple(np.rint(T*2).astype(int).ravel())]=(js,)
    return out
if __name__=="__main__":
    qk=quantum_keys(); print("real quantum contacts of this shape (j named both ways):",len(qk))
    res={}; N=0
    Rr={r:[loc(k,l,r) for k in range(6) for l in range(6)] for r in(1,-1)}
    for fp,fm in it.product([1,-1],repeat=2):
        for P in sp:
            for Q in sp:
                T=contact(fp,fm,P,Q); key=tuple(np.rint(T*2).astype(int).ravel()); isq=key in qk
                Ti=np.linalg.inv(T)
                lo1=min((eff @ T @ starts).min(),(eff @ Ti @ starts).min())
                for rho in(1,-1):
                    for eta in(1,-1):
                        N+=1; S=swap(eta); ops=[T,Ti,S @ T @ S,S @ Ti @ S]; lo=lo1
                        for A in ops:
                            s=A @ starts
                            for B in ops:
                                eB=eff @ B
                                for R in Rr[rho]:
                                    lo=min(lo,(eB @ (R @ s)).min())
                                    if lo<-1e-9: break
                                if lo<-1e-9: break
                            if lo<-1e-9: break
                        res[(fp,fm,str(P),str(Q),rho,eta)]=(lo,isq)
    ok=[(k,v) for k,v in res.items() if v[0]>-1e-9]
    print("patterns",N,"survive two contacts",len(ok),"of them quantum contacts with rho=eta=+1:",
      sum(1 for k,v in ok if v[1] and k[4]==1 and k[5]==1)," quantum contact with other rho/eta:",[k for k,v in ok if v[1] and not(k[4]==1 and k[5]==1)])
    for k,v in ok: print(k,round(v[0],4),v[1])
