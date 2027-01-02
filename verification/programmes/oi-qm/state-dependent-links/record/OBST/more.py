import sys,itertools; sys.path[:0]=['OBST']; sys.dont_write_bytecode=True
from region import fam,pat,I,ballpts
# (1) least number of unknown digits in any cell of the region, all ticks 1..34
for R in(5,9):
    tm=34; P=max((tm+2*R)//2+3,2*R+2); G=fam(P,tm); B=ballpts(R); m={}
    for z in itertools.combinations_with_replacement(range(0,R+1),3):
        if sum(z)<=R:
            for t in range(1,tm+1): c=I(pat(G,P,B,z,t)).bit_count(); m[t]=min(m.get(t,(9**9,)),(c,z[::-1]))
    print('R',R,'least unknown digits in a cell of the region, tick: (digits, place)',{t:m[t] for t in(1,2,3,4,5,6,8,10,12,16,24,32)},'overall',min(m.values()))
# (2) up to 3 further own-link questions, T=8, larger regions
T=8
for R in(12,16,20):
    tm=42; P=max((tm+R)//2+3,R+1); G=fam(P,tm); B=ballpts(R); w=I(pat(G,P,B,(0,0,0),T)); ps={t:I(pat(G,P,B,(0,0,0),t)) for t in range(tm+1) if t!=T}
    best=min(((lambda v:(v.bit_count(),J))(__import__('functools').reduce(lambda a,b:a^b,(ps[t] for t in J),w)) for m in(1,2,3) for J in itertools.combinations(ps,m)))
    print('T=8 R',R,'least left after up to 3 further questions at ticks 0..42:',best,flush=True)
