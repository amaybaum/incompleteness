# C5, R3: own check. Weyl walk + (i) waiting partners e^{+-i th}; (ii) never-waiting partners +-iH on 8 corner labels (x spinor)
import numpy as np, itertools
s=[np.array(x,complex) for x in ([[0,1],[1,0]],[[0,-1j],[1j,0]],[[1,0],[0,-1]])];I=np.eye(2)
A=lambda k:np.linalg.multi_dot([np.cos(k[i])*I-1j*np.sin(k[i])*s[i] for i in range(3)])
co=np.array(list(itertools.product((1,-1),repeat=3)))
def ex(H,e):w,v=np.linalg.eigh(H);return v @ np.diag(np.exp(-1j*e/2*w)) @ v.conj().T
def W1(k,e,th):
    X=np.zeros((3,3));X[0,1:]=X[1:,0]=1;m=np.kron(ex(X,e),I);D=np.zeros((6,6),complex);D[:2,:2]=A(k);D[2:4,2:4]=np.exp(1j*th)*I;D[4:,4:]=np.exp(-1j*th)*I;return m @ D @ m
def W2(k,e):
    X=np.zeros((17,17));X[0,1:]=X[1:,0]=8**-.5;m=np.kron(ex(X,e),I);H=np.zeros((8,8),complex)
    for a in range(8):H[7-a,a]=np.exp(-1j*k @ co[a])
    D=np.zeros((34,34),complex);D[:2,:2]=A(k);D[2:18,2:18]=np.kron(1j*H,I);D[18:,18:]=np.kron(-1j*H,I);return m @ D @ m
e,th=.6,1.3
for nme,W,cp in (('waiting',lambda k:W1(k,e,th),1/(1+np.tan(e/2**.5)**2/np.sin(th/2)**2)),('never waiting',lambda k:W2(k,e),1/(1+2*np.tan(e/2**.5)**2))):
    c=[]
    for d in([1,0,0],[1,1,0],[1,1,1],[1,-1,1]):
        d=np.array(d)/np.linalg.norm(d);h=1e-4;w=np.sort(abs(np.angle(np.linalg.eigvals(W(h*d)))))[:3];c.append(round(w[0]/h,4))
    g=np.pi*np.arange(-4,4)/4;bad=0;low=9
    for k in itertools.product(g,repeat=3):
        k=np.array(k)
        nU=(abs(np.linalg.eigvals(A(k))-1)<1e-7).sum();w=np.sort(abs(np.angle(np.linalg.eigvals(W(k)))));bad+=nU!=(w<1e-6).sum()
        low=min(low,w[2])
    print(nme,'speed',c,'formula',round(cp,4),'grid points where number of light waves differs',bad,'of 512; lowest partner frequency %.3f'%low)
