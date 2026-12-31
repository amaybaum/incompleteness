"""One reversible law with 8 bits per cell (6 gas bits, spin now and one tick ago): a spin layer with threshold set {3}
and a gas of six moving bits.  Gas pairs collide only where the spin is 0.  The spin layer is not changed by the gas."""
import numpy as np
from rules import nb
from gas import collide,move,fit
def spin(X,P): return P^(sum(nb(X))==3),X
def tick(f,X,P):
    g=collide(f); f=[np.where(X==0,a,b) for a,b in zip(g,f)]
    X,P=spin(X.astype(np.int8),P.astype(np.int8)); return move(f),X.astype(np.int8),P.astype(np.int8)
def sound(L,n,s,r,rng):
    x=np.arange(L); ph=2*np.pi/L*(n[0]*x[:,None,None]+n[1]*x[None,:,None]+n[2]*x[None,None,:]); e=np.cos(ph)
    f=[rng.random((L,)*3)<.5+.15*e for _ in range(6)]; X=(rng.random((L,)*3)<r).astype(np.int8)^s;P=(rng.random((L,)*3)<r).astype(np.int8)^s
    k=2*np.pi/L*np.sqrt(sum(a*a for a in n)); T=int(1.6*2*np.pi/(k/3**.5)); out=[]
    for t in range(T+1):
        if t%4==0: out.append(sum((a*e).mean() for a in f)*2/6/.15)
        f,X,P=tick(f,X,P)
    r_,w,g=fit(np.array(out)); return round(w/k*3**.5,3),round(g,4),round(1-X.mean()-P.mean(),3)
def beam(s,r,age,rng,L=48,D=32):
    X=(rng.random((L,)*3)<r).astype(np.int8)^s;P=(rng.random((L,)*3)<r).astype(np.int8)^s
    for _ in range(age): X,P=spin(X,P); X=X.astype(np.int8)
    f=[rng.random((L,)*3)<.5 for _ in range(6)]; f[0][2]=True
    for _ in range(D): f,X,P=tick(f,X,P)
    return round(2*(f[0][2+D].mean()-.5),3)
if __name__=='__main__':
    rng=np.random.default_rng(11)
    print('sound in the joint law, spin errors 10 %: speed*sqrt3, damping, spin order')
    for n in ((1,0,0),(1,1,0)): print(n,sound(48,n,0,.1,rng))
    for age in (0,300): print('age',age,'share of a gas front after 32 cells: record 0',[beam(0,.1,age,rng) for _ in range(4)],'record 1',[beam(1,.1,age,rng) for _ in range(4)])
