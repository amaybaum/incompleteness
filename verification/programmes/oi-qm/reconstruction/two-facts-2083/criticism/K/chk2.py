import numpy as np, itertools
I=np.eye(2);X=np.array([[0,1],[1,0]]);Y=np.array([[0,-1j],[1j,0]]);Z=np.diag([1,-1]);k=np.kron
C=k((I+Z)/2,I)+k((I-Z)/2,X); g=lambda m:C @ m @ C.conj().T
L={'1':I,'X':X,'Y':Y,'Z':Z}
for a,b in itertools.product('1XYZ',repeat=2):
  m=g(k(L[a],L[b]))
  for c,d in itertools.product('1XYZ',repeat=2):
    t=np.trace(m @ k(L[c],L[d])).real/4
    if abs(t)>.5: print(a+b,'->',('-' if t<0 else '+')+c+d,end='  ')
print()
D=np.zeros(4);D[0]=1
P=np.diag(np.exp(1j*np.pi/4*np.diag(k(Z,I)+k(I,Z)+k(Z,Z)))); R=np.eye(4)-2*np.diag(D)
print('reflection ok',np.allclose(P/P[1,1],R))
rng=np.random.default_rng(1);w=9
for _ in range(20000):
  p=np.sort(rng.dirichlet([.3]*4))[::-1]; s=(p**2).sum()
  for j in (1,2,3):
    o=[i for i in (1,2,3) if i!=j]; q=p[o].sum()
    w=min(w,1-2*s+(p[0]-p[j])**2-q*p[0])
print('min of (1-2tr rr+(p1-pj)^2) - q p1 =',w)
A=rng.normal(size=(4,4))+1j*rng.normal(size=(4,4));r=A @ A.conj().T;r/=np.trace(r);d=rng.normal(size=4)+0j;d/=np.linalg.norm(d)
U=np.eye(4)-2*np.outer(d,d.conj());e=lambda M:(d.conj()@M @ d).real
print('variance formula',np.isclose(np.trace(r @ U @ r @ U).real,np.trace(r @ r).real-4*(e(r @ r)-e(r)**2)))
