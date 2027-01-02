# one supply only: random word from below, nothing from above, no copy. A fixed cell of the train shows the number of arrivals mod 3
from line import *
r=np.random.default_rng(2); W,NB,D=300,40,8       # one bit every D cells
x=r.integers(0,2,(W,NB),dtype=np.uint8); T=700; L=T+D*NB+40
o,n=start(L,W); put(o,n,L,up=[(7+D*m,x[:,m]) for m in range(NB)]); H=[o,n]
for t in range(2,T): o,n=step(o,n); H.append(n)
H=np.array(H); c=np.r_[[0]] 
z=3; cell=H[:,:,L+z]                               # (t, word)
tot=x.sum(1)
# phase of the 3-periodic train at the end, against the total count
ph=np.array([[t%3 for t in range(T-9,T) if cell[t,k]] for k in range(W)])
print('last 9 ticks: ones per word',set((ph>=0).sum(1)),'phase constant',(ph==ph[:,:1]).all())
print('phase - count mod 3 takes the values',set(((ph[:,0]-tot)%3).tolist()),'counts from',tot.min(),'to',tot.max())
# while the word still comes in: law wrong iff t - z - F = 0 mod 3; F = arrivals so far as seen at z
bad=0;ch=0
for k in range(W):
    f=[t for t in range(20,T) if cell[t,k]]; gaps=np.diff(f); ch+=(gaps!=3).sum(); bad+=((gaps!=3)&(gaps!=4)).sum()
print('gaps between flashes are 3 or 4 only:',bad==0,'number of 4-gaps',ch,'ones',tot.sum())
src=[int(np.flatnonzero([ (H[T-3:T,k,L-h]&1).sum()==3 for h in range(0,60)])[0]) if any((H[T-3:T,k,L-h]).sum()==3 for h in range(60)) else None for k in range(6)]
print('height of the source (lit at three ticks running), minus sign:',src,'count',tot[:6].tolist())
