import numpy as np, itertools, time
rng=np.random.default_rng(5)
L=128
def nb(b): return sum(np.roll(b,j,axis=i) for i in range(3) for j in(1,-1))
def stepq2(a,b):
      s=nb(b); return b,(((s>=2)&(s<=4)).astype(np.int8)^a)
def content(h,t,V,par):
      # sites with (sum+t) parity == par at slices t-1,t
      c=0
      for r in V:
          s=t if (sum(r)+t)%2==par else t-1
          c=c*2+np.roll(h[s],[-x for x in r],axis=(0,1,2)).astype(np.int32)
      return c.ravel()
K=5
for S0 in (0,1):
  for name,V in(('111',[(0,0,0)]),('211',[(0,0,0),(1,0,0)]),('221',list(itertools.product((0,1),(0,1),(0,)))),('222',list(itertools.product((0,1),repeat=3)))):
      n=2**len(V); M=np.zeros((K,n,n)); t0=time.time()
      for rep in range(3 if n<200 else 12):
          h=[rng.integers(0,2,(L,L,L),dtype=np.int8) for _ in(0,1)]
          for i in range(K+6): h.append(stepq2(h[-2],h[-1])[1])
          for s in(1+S0,3+S0,5+S0):
              c0=content(h,s,V,0)
              for k in range(1,K+1): M[k-1]+=np.bincount(c0*n+content(h,s+k,V,0),minlength=n*n).reshape(n,n) if s%2==1 or True else 0
      P=M/M.sum(2,keepdims=True)
      TV=[.5*abs(p[:,None]-p[None]).sum(-1) for p in P]
      print(name,'max TV',[round(x.max(),4) for x in TV],'largest rise k->k+1',[round((TV[k+1]-TV[k]).max(),4) for k in range(K-1)],'min divisor',[round(np.linalg.solve(P[k],P[k+1]).min(),3) for k in range(K-1)],round(time.time()-t0),flush=True)
