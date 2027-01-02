"""conseq.py long.json : every single flip of a cell of one period in the middle of the piece (all columns), both contents, every tick: value cells of the middle at round ends 40..N: right / wrong; plus pulses sent in from outside along every column"""
import sys,os; sys.path.insert(0,os.path.dirname(__file__)); from tfollow import *
from collections import Counter
d=json.load(open(sys.argv[1])); T=Tube(d); mid={tuple(p) for p in d['store']}; c=(min(p[2] for p in mid)+max(p[2] for p in mid))//2; N=120
def run(q,p,t0,cap=500):
    D=T.H[q][t0]^{p}; w=[];n=0
    for t in range(t0,N):
        D=T.step(D,t); E=D^T.H[q][(t+1)%4]; n=len(E)
        if n>cap: return 'spreads',w
        if (t+1)%4==0: w.append(len(E&mid))
    core=[x for x in E if -8<=x[2]<=d['h']+8]
    tail=w[-10:]
    return ('clean' if not core else 'value right, other cells stay changed' if not any(tail) else 'value wrong for ever' if all(tail) else 'value wrong again and again'),w
tab={}
for x in range(d['wx']):
    for y in range(d['wy']):
        for z in range(c,c+4):
            k='value cell' if (x,y,z) in mid else 'column of the value, other cell' if [x,y]==list(d['col']) else 'side column'
            for q in (0,1):
                for t0 in range(4):
                    tab.setdefault(k,Counter())[run(q,(x,y,z),t0)[0]]+=1
for k,v in tab.items(): print(k,dict(v))
r=Counter()
for x in range(d['wx']):
    for y in range(d['wy']):
        for z in range(-24,-20):
            for q in (0,1):
                for t0 in range(4): a,w=run(q,(x,y,z),t0); r['col %d%d content %d: %s, value %s'%(x,y,q,a,'touched' if any(w) else 'never touched')]+=1
for k,v in sorted(r.items()): print('from outside',k,v)
