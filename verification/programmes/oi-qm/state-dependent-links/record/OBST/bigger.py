# T=8: digits left after one further own-link question, as a function of the radius R of the uncertain region
import sys; sys.path[:0]=['OBST']; sys.dont_write_bytecode=True
from region import fam,pat,I,ballpts
T=8
for R in(9,10,11,12,14,16,20):
    tm=40 if R<20 else 40; P=(tm+R)//2+3; P=max(P,R+1); G=fam(P,tm); B=ballpts(R); w=I(pat(G,P,B,(0,0,0),T))
    r=sorted(((I(pat(G,P,B,(0,0,0),t))^w).bit_count(),t) for t in range(T+1,tm+1))
    print('R',R,'digits in w(T)',w.bit_count(),'; left after one more question (digits, tick):',r[:3],flush=True)
