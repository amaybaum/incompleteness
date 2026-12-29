from lin import *
rng=np.random.default_rng(3)
def D(G,K,T,n,q):
    M=[i for i in range(n) if i not in T]; cols=M+[n+i for i in M]+T+[n+i for i in T]
    E,p=rref(np.vstack([G,K])[:,cols],q); k=2*len(M); return E[[i for i,c in enumerate(p) if c>=k]][:,k:]
if __name__=="__main__":
  for name,A,ql in (('ring8',torus(8,1),(2,3,5)),('d2L5',torus(5,2),(3,)),('d3L3',torus(3,3),(5,))):
      n=len(A)
      for q in ql:
          S=step(A,1,q); St=np.eye(2*n,dtype=np.int64); out={}
          for t in range(0,9 if n<20 else 5):
              for T in ([0],[0,1],[0,1,3]):
                  m=len(T)
                  for kind in ('c','p','rand','full','none'):
                      K=supply(kind,n,T,q,rng); d=D(St[n:],K,T,n,q); dd=D(St,K,T,n,q)
                      com=not np.any((d @ om(m) @ d.T)%q)
                      e=out.setdefault(kind,[0,{},0,0]); e[0]+=1; x=len(d)-m; e[1][x]=e[1].get(x,0)+1; e[2]+=com; e[3]+=len(dd)==2*m
              St=(S @ St)%q
          for k,v in out.items(): print(name,'q',q,k,'cases',v[0],'(shown minus m):',v[1],'commuting',v[2],'two slices show all',v[3])
  # clock
  def null(M,q):
      E,p=rref(M,q); n=M.shape[1]; fr=[c for c in range(n) if c not in p]; N=np.zeros((len(fr),n),dtype=np.int64)
      for a,c in enumerate(fr):
          N[a,c]=1
          for r,pc in enumerate(p): N[a,pc]=(-E[r,c])%q
      return N
  q=3;L=12;n=L;A=torus(L,1);S=step(A,1,q)
  for kind in ('full','c','p','none'):
      res=[]
      for t in range(1,9):
          St=np.eye(2*n,dtype=np.int64)
          for _ in range(t): St=(S @ St)%q
          S1=(S @ St)%q; T=[0,n]
          bad=[i for i in range(2*n) if i not in T and not (kind=='full' or (kind=='c' and i>=n) or (kind=='p' and i<n))]
          eq=np.vstack([(St-S1)[:,T].T%q,St[:,bad].T,S1[:,bad].T]); N=null(eq,q); res.append(rank((N @ St[:,T])%q,q))
      print('clockless decoder, whole ring 12, t or t+1, supply',kind,'quantities',res)
  # beam splitter, cells T,M ; order p_T,p_M,c_T,c_M
  U=np.array([[1,1,0,0],[0,0,1,1]]);V=np.array([[1,-1,0,0],[0,0,1,-1]])%q
  print('outputs orthogonal',not np.any((U @ om(2) @ V.T)%q))
  for kind in ('full','c','none'):
      K=supply(kind,2,[0],q,None); print('splitter',kind,D(U,K,[0],2,q).tolist(),D(V,K,[0],2,q).tolist())
