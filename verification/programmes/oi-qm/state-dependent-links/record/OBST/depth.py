# digits left after ONE further question at tick T+2n (n power of 2), by thickness R-T of the uncertain shell beyond the light distance
import sys; sys.path[:0]=['OBST']; sys.dont_write_bytecode=True
from region import fam,pat,I,ballpts
for T,n in((4,4),(4,8),(8,8),(8,16),(12,16),(16,16)):
    r={}
    for d in(1,2,3,4,6,8):
        R=T+d; tm=T+2*n; P=max((tm+R)//2+3,R+1); G=fam(P,tm); B=ballpts(R)
        w=I(pat(G,P,B,(0,0,0),T)); r[d]=(I(pat(G,P,B,(0,0,0),tm))^w).bit_count()
    print(f'T={T} further question at tick {T+2*n}; digits in w(T): {w.bit_count()}; left, by R-T:',r,flush=True)
