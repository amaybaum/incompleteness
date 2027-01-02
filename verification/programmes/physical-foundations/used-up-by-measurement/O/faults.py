"""One signal missing or shifted by 2 ticks in cycle 1 of 4 (cycles 0..3). Classes per cycle: right / missing / false (something at a wrong tick).
(1) one device, all signals in lanes, equal-delay code; (2) two-device chain. 'right' = right answer at the right place relative to the code,
allowing a common shift of whole cycles for the one-device case."""
import numpy as np, itertools
from hand import lanes
from chain import starts, simulate, expected
rng=np.random.default_rng(11)
def one():
    for kind in ('question signal missing','fact signal missing','question signal 2 ticks late','fact signal 2 ticks late'):
        a0=[];b0=[];info=[]
        for _ in range(200):
            h=rng.integers(0,2,(4,3)); A=[];B=[]
            for j,(c,y0,y1) in enumerate(h):
                t0=30+80*j; A.append([t0+12*2*c,t0+12*(2*c+1)]); B.append([t0+12*y0,t0+12*(2+y1)])
            i=rng.integers(0,2); L=A if 'question' in kind else B
            if 'missing' in kind: L[1].pop(i)
            else: L[1][i]+=2
            a0.append(sum(A,[]));b0.append(sum(B,[])); info.append(h)
        g,_=lanes(a0,b0,30+82*4+20); r=[[0,0,0] for _ in range(4)]
        for h,got in zip(info,g):
            n=0
            for j,(c,y0,y1) in enumerate(h):
                w=[t for t in got if 30+80*j<=t-1-2*n<30+80*j+60]
                e=30+80*j+2*n+12*(2*c+(y0,y1)[c])+1
                r[j][0 if w==[e] else 1 if not w else 2]+=1; n+=len(w)
        print('one device |',kind,'| cycles 0..3 right/missing/false:',r)
def two():
    import chain
    for kind in ('question','fact','plan'):
        cyc=[[(int(r[0]),int(r[1]),int(r[2]),tuple(int(v) for v in r[3:])) for r in rng.integers(0,2,(4,7))] for _ in range(48)]
        old=chain.starts
        def st(c,P=240,Q=12,H=60,base=20,_r=np.random.default_rng(3)):
            x=old(c,P,Q,H,base); k=('question','fact','plan').index(kind); n=len(old(c[:1],P,Q,H,base)[k]); m=len(old(c[:2],P,Q,H,base)[k])
            if m>n: x[k].pop(int(_r.integers(n,m)))
            return x
        chain.starts=st; (F,G),_=simulate(cyc,20+244*4+60); chain.starts=old
        R=[[0,0,0] for _ in range(4)];S=[[0,0,0] for _ in range(4)]
        for c,f,g in zip(cyc,F,G):
            ef,eg=expected(c)
            for j in range(4):
                lo=20+244*j-6; wf=[t for t in f if lo<=t<lo+244]; wg=[t for t in g if lo+60<=t<lo+304]
                R[j][0 if wf==ef[2*j:2*j+2] else 1 if set(wf)<set(ef[2*j:2*j+2]) else 2]+=1
                S[j][0 if wg==[eg[j]] else 1 if not wg else 2]+=1
        print('two devices | one',kind,'signal missing in cycle 1 | answers right/some missing/false',R,'| acts',S)
one(); two()
