from dev import *
import sys,time
TH=.75
def device(w,sd,R=12,n0=.27,rounds=4,rest=1000,ctrl=None):
    rng=np.random.default_rng(9000+sd);D=one(R,n0,w,sd,int(rng.integers(2)))
    if ctrl=='J0': D.W.J=0
    D.go(100);ok=[0,0,0];out=np.zeros(2);last=int(D.mag()>0)
    for _ in range(rounds):
        b=1-last if ctrl!='J0' else int(rng.integers(2))
        if ctrl=='nopulse': D.go(400)
        elif ctrl=='mixed': D.go(400,(0,1.,.5,D.full))
        else: out+=D.go(400,(0,1.,b,D.full),count=[(0,D.full)])[0][[b,1-b]]
        D.go(60);ok[0]+=(D.mag()>0)==b and abs(D.mag())>=.5; D.go(rest); ok[1]+=(D.mag()>0)==b and abs(D.mag())>=.5
        ok[2]+=(read(D)>TH)==b; last=int(D.mag()>0) if ctrl in('nopulse','mixed') else b
    return ok,out
def gate(w,sd,x,y,ref,R=12,n0=.27):
    D=one(R,n0,w,sd,1-ref);D.go(100);write(D,400,ref);D.go(60);D.go(450,(0,.5,x,D.full),(2,.5,y,D.full));D.go(100)
    want=(x&y) if ref==0 else (x|y); return int((read(D)>TH)==want and (D.mag()>0)==want)
def copy(w,sd,a,b,T=1000,RA=16,RB=8,n0=.27):
    S=RA+12;l=6;lb=l+(RA-RB)//2;win=(lb,lb+RB,lb,lb+RB)
    D=Dev((RA+RB+20,S,S),[((l,)*3,RA,a),((l+RA+6,lb,lb),RB,b)],n0,w,sd);D.go(100);D.go(T,(0,1.,.5,win));return int((D.mag(1)>0)==a and abs(D.mag(1))>.5),int((D.mag(0)>0)==a and abs(D.mag(0))>.5)
if __name__=='__main__':
    t0=time.time();E=lambda:round(time.time()-t0)
    for w in(0.,.05,.10,.15):
        r=[device(w,sd) for sd in range(20)];s=np.sum([a for a,_ in r],0);o=np.sum([b for _,b in r],0)
        print('device w',w,'written, held 1000, read right of',20*4,s,'colours leaving during writing (sent colour, other)',(o/80).round(),E(),flush=True)
    for c in('nopulse','mixed','J0'):
        s=np.sum([device(.1,sd,ctrl=c)[0] for sd in range(20)],0);print('control',c,'w .1',s,'of 80',E(),flush=True)
    for w in(0.,.05,.10,.15):
        g={(ref,x,y):sum(gate(w,100+sd,x,y,ref) for sd in range(5)) for ref in(0,1) for x in(0,1) for y in(0,1)};print('gate w',w,'(reset to,x,y): right of 5',g,'total',sum(g.values()),'of 40',E(),flush=True)
    for w in(0.01,.05,.10,.15):
        g={(a,b):np.sum([copy(w,200+sd,a,b) for sd in range(5)],0).tolist() for a in(0,1) for b in(0,1)};print('copy w',w,'(a,old b): b=a, a kept, of 5',g,E(),flush=True)
