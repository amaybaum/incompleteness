# modular run on a torus: smallest mover on every background c, every q from 2 to 12; whole-number values 0..q-1
import numpy as np
L=12
def run(q,c):
    a=np.full((L,)*3,c);b=a.copy()
    for p in((1,0,0),(0,1,0),(0,0,1)): a[p]=(c-1)%q
    b[0,0,0]=(c-2)%q
    A,B=a.copy(),b.copy()
    for t in range(10):
        S=sum(np.roll(b,s,ax) for ax in range(3) for s in(1,-1))
        a,b=b,((S+1)//3-a)%q
    m=lambda p:np.roll(p,(-2,-2,-2),(0,1,2))
    return (a==m(A)).all() and (b==m(B)).all()
for q in range(2,13): print(q,[c for c in range(q) if run(q,c)])
