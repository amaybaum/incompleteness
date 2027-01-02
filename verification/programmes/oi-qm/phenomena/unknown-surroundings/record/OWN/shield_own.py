"""Own check of W7: many contents of small boxes, random outsides (bit-parallel, 64 outsides per word). A cell is protected up to tick T if its history is the same in all outsides. Raw rule."""
import numpy as np
g=np.random.default_rng(8); U=np.uint64
def step(p,c):
    n=[np.roll(c,d,a) for a in(1,2,3) for d in(1,-1)]          # bitwise counter
    o=t=f=np.zeros_like(c)
    for x in n: k=o&x; o=o^x; f=f|(t&k); t=t^k
    return c,p^((t&~f)|(f&~t&~o))          # 2,3 (t set, no carry) or 4 (f set, t=0, o=0)
def run(box,cont,T,L=16,words=1):
    B=cont; S=[g.integers(0,2**64,(B,L,L,L),dtype=U) for _ in(0,1)]; o=4; sl=tuple(slice(o,o+b) for b in box)
    for s in S: s[(slice(None),)+sl]=np.where(g.integers(0,2,(B,)+box)==1,~U(0),U(0))
    p,c=S; reach=np.full((B,)+box,99)
    for t in range(2,T+1):
        p,c=step(p,c); q=c[(slice(None),)+sl]; new=(q!=0)&(q!=~U(0)); reach=np.where((reach==99)&new,t,reach)
    return reach
ok=True
for box,cont,T in(((2,2,2),3000,3),((2,2,4),3000,5),((2,2,8),1500,9),((3,3,3),1500,12),((4,4,4),700,12)):
    r=np.concatenate([run(box,min(300,cont-i),T) for i in range(0,cont,300)]); print(box,"contents",cont,"latest entry anywhere",r.max(),"mean",r.mean().round(2),"corner latest",max(r[:,0,0,0].max(),r[:,-1,-1,-1].max())); ok&=r.max()<99
print("all as expected" if ok else "some cell not reached in time: look")
