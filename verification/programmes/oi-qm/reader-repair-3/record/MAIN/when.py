"""when.py files: last round end at which the store (and any value cell) is still wrong after one flip of a store cell in round 1; both contents, all ticks"""
import sys,os; sys.path.insert(0,os.path.dirname(__file__)); from tfollow import *
for fn in sys.argv[1:]:
    d=json.load(open(fn)); d['E']=d['h_ext'] if d.get('h_ext') is not None else 0; T=Tube(d); st=set(T.store); A,B=T.H; dif=set().union(*[A[t]^B[t] for t in range(4)]); w=u=0; lv=True
    for p in st:
        for q in (0,1):
            for t0 in range(4):
                if (sum(p)+t0+T.o)%2: continue
                lv&=T.follow(q,p,t0)[0]=='leaves'; D=T.H[q][t0]^{p}
                for t in range(t0,64):
                    D=T.step(D,t)
                    if (t+1)%4==0:
                        E=D^T.H[q][0]
                        if E&st: w=max(w,(t+1)//4)
                        if E&dif: u=max(u,(t+1)//4)
    print('%-46s store %d, value cells %d | all leave %s | store last wrong at round end %d, any value cell %d'%(os.path.basename(fn),len(st),len(dif),lv,w,u),flush=True)
