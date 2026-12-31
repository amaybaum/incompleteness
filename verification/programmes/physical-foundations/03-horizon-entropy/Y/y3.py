# Y on D3: is k (charge = lifted outflow / q) seen by the SELECTED rule? The rule is linear mod q, so w -> u*w (u a unit) is an exact symmetry.
import numpy as np
def f(a,i): return np.roll(a,-1,i)-a
def b(a,i): return a-np.roll(a,1,i)
def curl(w): return np.stack([b(w[(i+2)%3],(i+1)%3)-b(w[(i+1)%3],(i+2)%3) for i in range(3)])
def div(w): return sum(b(w[i],i) for i in range(3))
def cen(x,q,c=0): return (x-c+(q-1)//2)%q-(q-1)//2+c
N,q=6,101;a=pow(3,-1,q)
def step(w0,w1): return w1,(a*sum(np.roll(w1,s,i) for i in(1,2,3) for s in(1,-1))-w0)%q
def K(w,c=0): return div(cen(curl(w),q,c))//q
rng=np.random.default_rng(0)
w0=rng.integers(-5,6,(3,N,N,N));w1=rng.integers(-5,6,(3,N,N,N))   # small numbers: no charge at t=0
U=40; v0,v1=w0*U%q,w1*U%q
out=[]
for t in range(5):
    k,l=K(w1),K(v1); out.append((t,int(abs(k).sum()),int(abs(l).sum()),int(k.sum()),int(l.sum()),bool(((U*w1-v1)%q==0).all())))
    w0,w1=step(w0,w1);v0,v1=step(v0,v1)
print("t, |k| total for w, for 40w, sums, still the same up to relabel:",out)
w=rng.integers(0,q,(3,N,N,N));print("random start: |k| cut 0",int(abs(K(w)).sum()),"places changed when cut moves by 5",int((K(w)!=K(w,5)).sum()),"of",N**3,";")
# E used in D's first run is -(change of curl), not curl: compare k of the two
w0=rng.integers(0,7,(3,N,N,N));q=7;a=pow(3,-1,q);w1=rng.integers(0,7,(3,N,N,N))
k1=K(w1);k2=div(cen(-(curl(w1)-curl(w0)),q))//q
print("same state q=7: charge of curl w vs of -change(curl w) differ at",int((k1!=k2).sum()),"of",N**3)
