# LX: independent check of D1/Loop.lean with 8x8 matrices: contact with the device named mirrored = transpose the device, contact, transpose back
import numpy as np
def proj(t): t=np.radians(t); return np.array([[1+np.cos(t),np.sin(t)],[np.sin(t),1-np.cos(t)]])/2
def kron(a): return np.kron(np.kron(proj(a[0]),proj(a[1])),proj(a[2]))
def tr(r,k): r=r.reshape([2]*6); return np.swapaxes(r,k,k+3).reshape(8,8)
def con(r,i,j,m):
    U=np.zeros((8,8))
    for x in range(8):
        b=[x>>2&1,x>>1&1,x&1]; b[j]^=b[i]; U[b[0]*4+b[1]*2+b[2],x]=1
    if m: r=tr(r,j)
    r=U @ r @ U.T
    return tr(r,j) if m else r
for m in (1,0):
    r=kron((300,0,180)); out=[]
    for i,j in ((0,1),(1,2),(0,2)):
        r=con(r,i,j,m); out.append(round(float(np.trace(r @ kron((300,300,0)))),9))
    print("mirrored" if m else "quantum ","after 1, 2, 3 contacts:",out," -3*sqrt(3)/32 =",round(-3*3**.5/32,9))
