# three counts, tables tell everything (J = 0), contact runs back, 17/8: which signs are left?  letters e z x y
import numpy as np, itertools as it
E=dict(e=0,z=1,x=2,y=3); ix=lambda s:4*E[s[0]]+E[s[1]]
base={'ee':'ee','ze':'ze','ez':'zz','zz':'ez','ex':'ex','zx':'zx','xe':'xx','xx':'xe'}   # fixed by 17/8 (sign +)
# left free: ye<->yx, xz<->yy, yz<->xy, ey<->zy, each direction with a sign
free=[('ye','yx'),('xz','yy'),('yz','xy'),('ey','zy')]
def T(sg):
    M=np.zeros((16,16))
    for a,b in base.items(): M[ix(b),ix(a)]=1
    for (a,b),(s,t) in zip(free,zip(sg[::2],sg[1::2])): M[ix(b),ix(a)]=s; M[ix(a),ix(b)]=t
    return M
def dirs():
    L=[]
    for t in np.linspace(0,np.pi,9):
        for p in np.linspace(0,2*np.pi,16,endpoint=False): L.append([1,np.cos(t),np.sin(t)*np.cos(p),np.sin(t)*np.sin(p)])
    return np.unique(np.round(np.array(L),12),axis=0)
D=dirs(); pr=np.array([np.kron(a,b) for a in D for b in D]).T
def turn(ax,k):
    c,s=np.cos(np.pi/3*k),np.sin(np.pi/3*k); R=np.eye(4)
    if ax=='y': R[1,1]=c;R[1,2]=-s;R[2,1]=s;R[2,2]=c         # the 60 degree turn
    else: R[2,2]=0;R[2,3]=-1;R[3,2]=1;R[3,3]=0               # quarter turn about z
    return R
SW=np.zeros((16,16))
for a in range(4):
    for b in range(4): SW[4*b+a,4*a+b]=1
# quantum contact
s2=[np.eye(2),np.diag([1,-1]),np.array([[0,1],[1,0]]),np.array([[0,-1j],[1j,0]])]
C=np.array([[1,0,0,0],[0,1,0,0],[0,0,0,1],[0,0,1,0]]); P=[np.kron(a,b) for a in s2 for b in s2]
Q=np.array([[np.trace(P[r] @ C @ P[c] @ C.T).real/4 for c in range(16)] for r in range(16)])
th=np.kron(np.eye(4),np.diag([1,1,1,-1.])); M=th @ Q @ th
left=[]
for sg in it.product([1,-1],repeat=8):
    t=T(sg)
    if (pr[:,::7].T @ t @ pr[:,::5]).min()<-1e-9: continue
    if (pr.T[::3] @ (t @ pr[:,::3])).min()>-1e-9: left.append((sg,t))
name=lambda t:"quantum" if np.allclose(t,Q) else "mirrored device" if np.allclose(t,M) else "other"
print("sign patterns 256, no negative chance after one contact:",len(left),[(s,name(t)) for s,t in left])
sub=pr[:,::11]
for s,t in left:
    t2=SW @ t @ SW; out=[]
    for nm,A,Bm in(("same roles",t,t),("roles exchanged",t,t2)):
        for ax in('y','z'):
            for who in("body","device","both"):
                lo=min((pr.T[::7] @ (Bm @ np.kron(turn(ax,k) if who!="device" else np.eye(4),turn(ax,k) if who!="body" else np.eye(4)) @ A @ sub)).min() for k in((1,2) if ax=='y' else (1,)))
                out.append((round(lo/4,3),nm,ax,who))
    print(name(t),"lowest chance in contact, turn, contact:",min(out))
