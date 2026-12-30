from loop import *
from full import best
from ev2 import thru
import time
P=848
D1s=[(320,[1524,2752,3456]),(320,[1560,3456,2632]),(1624,[2832,2922,3106]),(80,[2586,2364,3190]),(200,[3310,2328,2946])]
O1={};RR={}
for i,(o,D) in enumerate(D1s):
    O1[i]=[];RR[i]=[]
    for A,B in((310,310),(514,310),(310,514),(514,514)):
        ser,_,_,_=sim([A]+D,[B],[],6800,2300,probes=(700,-701))
        O1[i].append([x[1] for x in decode(ser[-701],-701) if x[0]=='L']); RR[i].append([x[1] for x in decode(ser[700],700) if x[0]=='R'])
sols=[]
t0=time.time()
for line in open('r0c.txt'):
    if time.time()-t0>90 or len(sols)>12: break
    w=line.split();j=w.index('C');D=list(map(int,w[w.index('D')+1:j]));C=list(map(int,w[j+1:]));off=int(w[2])
    if C[0]>2700 or D[0]>2700: continue
    ser,_,_,_=sim([310]+D,[310]+C,[],6400,2300,probes=(700,-701))
    r=[x[1] for x in decode(ser[700],700) if x[0]=='R'];L=[x[1] for x in decode(ser[-701],-701) if x[0]=='L']
    if len(r)!=2: continue
    s=thru(r[1:],(r[0]-8)%6)
    if s!=26: continue
    base=(6400-((6400-off)%1628 or 1628))%P
    for m in range(5,13):
        t1=base+m*P
        if (t1+310-r[0]+8-s)%6 or t1<4500: continue
        Z=(t1+310-r[0]+8-s)//6
        if Z%2==0: continue
        for i,(o,DD) in enumerate(D1s):
          tau0=(6000-((6000-o)%1628 or 1628))%P
          for mm in range(4,9):
            t2=t1+tau0+mm*P
            if t2-t1<max(DD)+900 or 2*t1<t2+T-100: continue
            lst=L;ok=True;X=[]
            for tg in [t1+310]+sorted(t1+d for d in DD):
                x=solveR(tg,[lst],0)
                if x is None: ok=False;break
                _,lst=crossR(x,lst);X.append(x)
            if not ok: continue
            a2=best(t2+310,[lst+[t1+l for l in q] for q in O1[i]],72,2)
            b2=best(t2+310,[[r[1]+26]+[t1+l for l in q] for q in RR[i]],0,0) or best(t2+310,[[r[1]+26]+[t1+l for l in q] for q in RR[i]],0,2)
            if a2 is None or b2 is None: continue
            sols.append((t2,t1,Z,D,C,DD,X,a2,b2,r))
for s in sorted(sols,key=str)[:12]: print(s)
