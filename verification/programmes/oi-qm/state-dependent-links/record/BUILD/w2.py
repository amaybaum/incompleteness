# unevenness d of every hidden digit in the final one-pair world: exact largest signal; and entropy numbers and counts of OBST T3, T4
from final import *
from math import log2
import itertools
def ws(w0,LA,LB,oa,ob,d):
    b=w0.b; wt=[1.0]*(1<<b)
    for z in range(1<<b):
        for i in range(b): wt[z]*=(1-d[i])/2 if z>>i&1 else (1+d[i])/2
    pr=lambda t:sum(wt[z] for z in range(1<<b) if t>>z&1)
    ref={};L=[];st=[(w0,(),())]
    while st:
        w,pa,pb=st.pop();D=[]
        for bits in itertools.product((0,1),repeat=w.N):
            z=w.full
            for j,q in enumerate(bits): z&=w.m[1][j] if q else w.full^w.m[1][j]
            D.append(pr(z))
        L.append((pa,pb,D))
        if not pa: ref[pb]=D
        if len(pa)<LA: st+=[(w.cp().act(0,o),pa+(o,),pb) for o in oa]
        if len(pb)<LB: st+=[(w.cp().act(1,o),pa,pb+(o,)) for o in ob]
    return max(sum(abs(i-j) for i,j in zip(D,ref[pb]))/2 for pa,pb,D in L)
for d in([.1]+[0]*4,[0]+[.1]*4,[.1]*5,[.01]*5):
    print('unevenness (supply, note partners)',d[:2],'largest signal',round(ws(F(1,2),1,3,A1,ops(1,2),d),6))
h=lambda p:0 if p in(0,1) else -p*log2(p)-(1-p)*log2(1-p)
print('T3',[round(1-h((4+S)/8),4) for S in(2,8**.5,4)])
G=lambda n:(n+1)//3%2
print('T4 rounded: counts where the digit shows',[c for c in range(6) if G(c)!=G(c+1)],'additive',[c for c in range(6) if c%2!=(c+1)%2])
from math import comb
print('T4 five unknown: P(1) x32 for digit 0,1: rounded',[sum(comb(5,c)*G(c+x) for c in range(6)) for x in(0,1)],'additive',[sum(comb(5,c)*((c+x)%2) for c in range(6)) for x in(0,1)],'F(6-n)=F(n):',all(G(n)==G(6-n) for n in range(7)))
