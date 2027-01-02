# second, separately written check: two observers with disjoint site sets who may keep notes, q=2, additive law, explicit decoders, run forward
import numpy as np,random
T=4;r=2*T+1;N=2*r+3;c=N//2
P=[(i,j,k) for i in range(-r,r+1) for j in range(-r,r+1) for k in range(-r,r+1) if abs(i)+abs(j)+abs(k)<=r]
O=(0,0,0)
def forward(now,bef):           # arrays with last axis = trials
  h=[now]
  for t in range(T):
    s=sum(np.roll(now,d,a) for a in(0,1,2) for d in(-1,1)); now,bef=(s-bef)%2,now; h.append(now)
  return h
at=lambda n:tuple(a+c for a in n)
# response of each unknown (x, then every "before") by running it alone
M=len(P)+1; now=np.zeros((N,N,N,M),np.int8); bef=now.copy(); now[at(O)][0]=1
for i,n in enumerate(P): bef[at(n)][i+1]=1
H=forward(now,bef); px=0; pp=P.index(O)+1
rnd=random.Random(7); side={n:rnd.random()<.5 for n in P}
def decoder(s,hist):
  obs=[(t,n) for t in (range(T+1) if hist else (T-1,T)) for n in P if n!=O and side[n]==s and sum(map(abs,n))<=r-t]
  piv={}
  def red(v,w):
    while v:
      k=v.bit_length()
      if k not in piv: break
      v^=piv[k][0]; w^=piv[k][1]
    return v,w
  for i,(t,n) in enumerate(obs):
    v,w=red(int(''.join(map(str,H[t][at(n)])),2),1<<i)
    if v: piv[v.bit_length()]=(v,w)
  out=[]
  for k in(px,pp):
    v,w=red(1<<(M-1-k),0); out.append(None if v else [obs[i] for i in range(len(obs)) if w>>i&1])
  return out
for hist in(0,1):
  D=[decoder(s,hist) for s in(True,False)]
  print('notes over 0..4' if hist else 'one moment',[[None if d is None else len(d) for d in e] for e in D])
A,B=[{n for d in e for t,n in d} for e in D]; print('common sites',len(A&B),'record used',O in A|B)
g=np.random.default_rng(3); K=200; now=np.zeros((N,N,N,K),np.int8); bef=now.copy(); base=now.copy()
kn={n:int(g.integers(2)) for n in P}
for n in P:
  now[at(n)]=kn[n]; base[at(n)]=kn[n]; bef[at(n)]=g.integers(0,2,K)
x=g.integers(0,2,K); now[at(O)]=x; base[at(O)]=0; true=(x,bef[at(O)].copy())
F=forward(now,bef); Z=forward(base,np.zeros_like(bef))
for nm,e in zip(('first','second'),D): print(nm,'observer wrong answers x,p of 200:',[int((sum(F[t][at(n)].astype(int)-Z[t][at(n)] for t,n in d)%2!=w).sum()) for d,w in zip(e,true)])
