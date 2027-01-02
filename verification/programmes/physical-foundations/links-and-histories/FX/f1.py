# FX: F1's numbers from state vectors, own conventions. Directions in degrees from 0 (absolute, as in the protocol).
import numpy as np, itertools as I
from math import cos,sin,radians,sqrt
def ket(t): return np.array([cos(radians(t)/2),sin(radians(t)/2)])
def P(t): k=ket(t); return np.outer(k,k)
E2=np.eye(2); Z=np.diag([1.,-1.]); X=np.array([[0,1.],[1,0]]); sig=lambda t:2*P(t)-E2
K=np.kron; CT=K(P(60),E2)+K(P(240),X)                      # body, device
psi=CT @ K(ket(0),[1,0]); rho1=np.outer(psi,psi)
def rho(v): return (1+v)/2*rho1+(1-v)/2*K(E2,Z) @ rho1 @ K(E2,Z)
def dev(p,q,f=None):                                         # helper prepared p, meets device, asked q; f(answer,pointer after)
    op=sum((f(s,r) if f else s)*K((P(q) if s>0 else P(q+180)),(P(0) if r>0 else P(180))) for s in(1,-1) for r in(1,-1))
    M=CT.T @ op @ CT; M=M.reshape(2,2,2,2); return np.einsum('ij,jaib->ab',P(p),M)
Hh=dev(0,0); av=lambda r,A,B:np.trace(r @ K(A,B)); dirs=range(0,360,60)
S=lambda r,a,b,B1,B2:av(r,sig(a),B1)+av(r,sig(b),B1)+av(r,sig(a),B2)-av(r,sig(b),B2)
p=lambda r:av(CT @ r @ CT,P(0),E2)
for v in (0,.5,8/9,1): r=rho(v); print(f"v={v:.4f} averages",[round(float(av(r,sig(a),B)),5) for B in(Z,Hh) for a in(0,120)],"S",round(S(r,0,120,Z,Hh),6),"p",round(p(r),6))
def line(a,b,B1,B2): s0=S(rho(0),a,b,B1,B2); s1=S(rho(1),a,b,B1,B2)-s0; return s0,s1,(2-s0)/s1 if s1>1e-9 else None
print("same Z and H, body at (60,120): S = %.4f + %.4f v, above 2 for v > %.4f"%line(60,120,Z,Hh))
print("same Z and H, body at (0,60):   S = %.4f + %.4f v, above 2 for v > %.4f"%line(0,60,Z,Hh))
print("same Z and H, body at (60,0):  S = %.4f + %.4f v (falls with v)"%line(60,0,Z,Hh)[:2])
def best(ops):
    A=np.array([sig(a) for a in dirs]); ops=np.array(ops); t=[np.einsum('xijkl,aki,mlj->xam'.replace('x',''),rho(v).reshape(2,2,2,2),A,ops) for v in(0.,1.)]
    def top(v):
        C=(1-v)*t[0]+v*t[1]; return max((C[a]+C[b]).max()+(C[a]-C[b]).max() for a in range(6) for b in range(6))
    lo,hi=0.,1.
    for _ in range(40):
        m=(lo+hi)/2; lo,hi=(lo,m) if top(m)>2+1e-10 else (m,hi)
    return hi,top(1.)
one=[dev(a,b) for a in dirs for b in dirs]; fs=[dict(zip(I.product((1,-1),repeat=2),f)) for f in I.product((1,-1),repeat=4)]
two=[dev(a,b,lambda s,r:f[s,r]) for a in dirs for b in dirs for f in fs]
R=lambda k:np.array([[cos(radians(k)/2),-sin(radians(k)/2)],[sin(radians(k)/2),cos(radians(k)/2)]])
turn=[R(k).T @ M @ R(k) for M in two for k in dirs]
for n,o in (("pointer or one helper",[Z,-Z]+one),("helper's answer and pointer",[Z,-Z]+two),("device turned first",turn+[R(k).T @ Z @ R(k) for k in dirs])): print(n,": S>2 for v > %.6f, largest S at v=1 %.6f"%best(o))
print("2/(3 sqrt3) = %.6f"%(2/3/sqrt(3)))
for e in (0,1/16,.2):    # pointer flipped by chance
    r=(1-e)*rho1+e*K(E2,X) @ rho1 @ K(E2,X); s=S(r,0,120,Z,Hh); g=av(r,sig(0),Z)+av(r,sig(120),Z)+1.5*(2*p(r)-1)-.5*av(r,sig(0),E2)-av(r,sig(120),E2)
    print(f"pointer flipped with chance {e}: p={p(r):.4f} S={s:.4f} 3p-7/8={3*p(r)-.875:.4f} general identity={g:.4f}")
c=8/9; print("best guess of the pointer: %.4f %.4f"%(.5*(1+sqrt(1-.75)),.5*(1+sqrt(1-.75*c*c))))
# control with S=4
h=np.array([[1,1],[1,-1]])/sqrt(2); HH=K(h,h); V=np.diag([1,1j,1j,1]) @ HH; U=lambda x,y:K(E2,np.linalg.matrix_power(X,x*y)) @ HH; par=np.array([1,-1,-1,1])
W=lambda x,y,s:abs((U(x,y) @ V)[:,s])**2
print("control, S from the four starts:",[round(float(sum((-1)**(x*y)*par @ W(x,y,s) for x in(0,1) for y in(0,1))),6) for s in range(4)],"own sides even:",all(np.allclose([w[0]+w[1],w[0]+w[2]],.5) for x in(0,1) for y in(0,1) for s in range(4) for w in [W(x,y,s)]))
print("U_xy twice: side b flips with chance",{(x,y):[round(float(sum(abs((U(x,y) @ U(x,y))[j,s])**2 for j in range(4) if (j^s)&1)),6) for s in range(4)] for x in(0,1) for y in(0,1)})
print("half step on b, then U_xy: b flips with chance",{(x,y):[round(float(sum(abs((U(x,y) @ K(E2,h))[j,s])**2 for j in range(4) if (j^s)&1)),6) for s in range(4)] for x in(0,1) for y in(0,1)})
print("first use read and copied, then used again: b flips with chance",[round(float(sum(sum(abs(U(x,1)[j,k])**2*abs(U(x,1)[k,0])**2 for k in range(4)) for j in(1,3))),6) for x in(0,1)])
# weight of an event that joins excluded questions, as a COUNT: series a0,a1,b0,b1 written into an uncopied marker |h>, marker then asked "evenly spread over E?"
k2=lambda t,s:P(t if s>0 else t+180); bell=np.array([1,0,0,1])/sqrt(2); hs=list(I.product((1,-1),repeat=4))
C={h:K(k2(0,h[0]),E2) @ K(E2,E2) @ bell for h in hs}; C={h:K(E2,k2(-45,h[3])) @ K(E2,k2(45,h[2])) @ K(k2(90,h[1]),E2) @ K(k2(0,h[0]),E2) @ bell for h in hs}
E=[h for h in hs if h[0]*h[2]+h[0]*h[3]+h[1]*h[2]-h[1]*h[3]<0]; joint=np.array([C[h] for h in hs]).T                 # rows: pair; columns: marker
even=np.array([h in E for h in hs])/sqrt(len(E)); w=sum(C[h] for h in E); print("marker test: chance %.6f = weight/|E| = %.6f ; all marker states add up to %.6f"%(np.linalg.norm(joint @ even)**2,w @ w/len(E),(joint**2).sum()))
