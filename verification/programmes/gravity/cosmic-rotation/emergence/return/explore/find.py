import loop, itertools, time
from loop import *
from ev2 import thru
D1s=[(320,[1524,2752,3456]),(320,[1560,3456,2632]),(1624,[2832,2922,3106]),(80,[2586,2364,3190]),(200,[3310,2328,2946])]
O1={i:[leftouts(D,A,B) for A,B in((310,310),(514,310),(310,514),(514,514))] for i,(o,D) in enumerate(D1s)}
print(O1)
t0=time.time()
for line in open('r0c.txt'):
    if time.time()-t0>100: break
    w=line.split();j=w.index('C');D=list(map(int,w[w.index('D')+1:j]));C=list(map(int,w[j+1:]));off=int(w[2])
    if C[0]>2700 or D[0]>2700: continue
    ser,_,_,_=sim([310]+D,[310]+C,[],6400,2300,probes=(700,-701))
    r=[x[1] for x in decode(ser[700],700) if x[0]=='R'];L=[x[1] for x in decode(ser[-701],-701) if x[0]=='L']
    if len(r)!=2: continue
    s=thru(r[1:],(r[0]-8)%6)
    if s!=26: continue
    for m in range(4,8):
        t1=off+m*T
        if (t1+310-r[0]+8-s)%6: continue
        Z=(t1+310-r[0]+8-s)//6
        if Z%2==0: continue
        for i,(o,DD) in enumerate(D1s):
          for mm in (3,4,5):
            t2=t1+o+mm*T
            if t2-t1<max(DD)+1000 or 2*t1<t2+T-100: continue
            lst=L;ok=True;X=[]
            for tg in [t1+310]+sorted(t1+d for d in DD):
                x=solveR(tg,[lst],0)
                if x is None: ok=False;break
                _,lst=crossR(x,lst);X.append(x)
            if not ok: continue
            Ls=[lst+[t1+l for l in q] for q in O1[i]]
            a2=solveR(t2+310,Ls,72)
            if a2 is None: continue
            print('D0',D,'C0',C,'off',off,'r',r,'L',L,'t1',t1,'Z',Z,Z%4,'D1',DD,'t2',t2,'init',X,'A2',a2,[crossR(a2,l)[0]-t2 for l in Ls],flush=True)
