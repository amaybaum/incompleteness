"""k wrong cells at random heights 6..D on either side, either slice, any class, on the line of the two inner columns.  Is E at (cells above - cells below) in the end?"""
import numpy as np,sys
def sim(o,n,T):
    H=[]
    for s in range(T):
        m=np.zeros_like(n); m[1:-1]=o[1:-1]^((n[:-2]+n[2:])>n[1:-1]); o,n=n,m
        if s>=T-1: H.append((o.copy(),n.copy()))
    return H
def refs():
    o=np.zeros(261,int);n=o.copy();o[130]=1;n[130]=n[131]=1;r=set()
    for s in range(96):
        m=np.zeros_like(n);m[1:-1]=o[1:-1]^((n[:-2]+n[2:])>n[1:-1]);o,n=n,m
        if s>=88:r.add((tuple(o[125:136]),tuple(n[125:136])))
    return r
R=refs()
if __name__=="__main__":
  g=np.random.default_rng(3); D=200; T=3*D+200; W=D+T+20 if len(sys.argv)<2 else 700
  for k in (1,2,3,4,6,8,12):
      ok=one=0; N=300 if k<5 else 200
      for _ in range(N):
          o=np.zeros(2*W+1,int);n=o.copy();o[W]=1;n[W]=n[W+1]=1;net=0
          for j in range(k):
              h=int(g.integers(6,D))*(1 if g.random()<.5 else -1);(o if g.random()<.5 else n)[W+h]^=1;net+=np.sign(h)
          a,b=sim(o,n,T)[0]; pos=[q-W for q in range(W-60,W+61) if (tuple(a[q-5:q+6]),tuple(b[q-5:q+6])) in R]
          one+=len(pos)==1; ok+=pos==[net]
      print('marks',k,': one source left',one/N,' at the counted place',ok/N,' per mark',round((ok/N)**(1/k),3))
  