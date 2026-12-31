# Square device, exact on rational directions, plus scan
import math,itertools
def T(a): z,x=a; return dict(A=(z,0),B=(z,0),C=((1,0),(0,x)))   # C[i][j]=E[(Z,X)_i (e,g)_j]
def undo(w,V=1): return (w['A'][0],V*w['C'][1][1])
def prod(a,b): return dict(A=a,B=b,C=((a[0]*b[0],a[0]*b[1]),(a[1]*b[0],a[1]*b[1])))
def legalpair(w): # A given each extreme square effect lies in the disc; B given each A direction lies in the square
    m=0
    for j in(0,1):
        for s in(1,-1):
            p=1+s*w['B'][j]; v=[w['A'][i]+s*w['C'][i][j] for i in(0,1)]; m=max(m,math.hypot(*v)-p)
    for k in range(720):
        d=(math.cos(k*math.pi/360),math.sin(k*math.pi/360));p=1+d[0]*w['A'][0]+d[1]*w['A'][1]
        for j in(0,1): m=max(m,abs(w['B'][j]+d[0]*w['C'][0][j]+d[1]*w['C'][1][j])-p)
    return m<1e-9
print("T legal on disc:",all(legalpair(T((math.cos(k/20),math.sin(k/20)))) for k in range(126)))
print("undo a1,a2,x+,x-:",[undo(T(a)) for a in((1,0),(-1,0),(0,1),(0,-1))])
print("undo of fresh A x corner:",max(math.hypot(*undo(prod((math.cos(k/20),math.sin(k/20)),b))) for k in range(126) for b in itertools.product((1,-1),repeat=2)))
def S(w,t0,t1,f0,f1):
    E=lambda t,f:sum(d*c*w['C'][i][j] for i,d in enumerate((math.cos(t),math.sin(t))) for j,c in enumerate(f))
    return E(t0,f0)+E(t0,f1)+E(t1,f0)-E(t1,f1)
w=T((0,1));print("S",S(w,math.pi/4,-math.pi/4,(1,0),(0,1)),"scan max",max(abs(S(w,i*math.pi/36,j*math.pi/36,f0,f1)) for i in range(72) for j in range(72) for f0 in((1,0),(0,1)) for f1 in((1,0),(0,1))))
