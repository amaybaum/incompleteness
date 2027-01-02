from at import *
import random,time
print('---')
R=random.Random(3);T=26
def mk(par,x,p,tr=True):
    rk,lk,ty,tr_,tl,ly=par
    w=W();h=w.add((0,0),(0,2),(0,2),x=x,slot=p);k=w.add((0,-5-lk+2),(0,rk),(0,lk),x=1);w.bond(k,h,(0,5))
    w.add((0,0),(0,2)); 
    if tr:w.add((0,ty),(0,tr_),(0,tl),x=1)
    w.add((0,ly),(0,2)); return w
def go(par,tr=True):
    H=set();A=set()
    for x,p in product((0,1),repeat=2):
        w=mk(par,x,p,tr);h=[w.vis()];n=len(w.z)
        for t in range(T):
            f=[q is not None for q in w.s];z=list(w.z);w.step()
            for L in(2,n-1):
                if w.s[L] is not None and not f[L] and any(z[i][1]>=z[L][1] for i in range(n) if i not in(0,L) and not(i==2 and L!=2 and z[2][1]>z[L][1])): return 0,0
            h.append(w.vis())
        if getattr(w,'hot',False): return 0,0
        H.add(tuple(h));A.add((h[-1][0],h[-1][3]))
    return len(H),len(A)
c=0;n=0;t0=time.process_time();mx={}
while time.process_time()-t0<30:
    par=(R.randint(-2,1),R.randint(-2,1),R.randint(-40,-1),R.randint(-2,2),R.randint(-2,2),R.randint(-90,-3))
    r=go(par);n+=1;mx[r]=mx.get(r,0)+1
    if r[0]>=3 and c<1:
        c+=1;print("found",par,"histories, end pictures:",r,"without turner",go(par,False));
        for x,p in((1,0),(1,1),(0,1)):
            w=mk(par,x,p);print("  x,p=",x,p,end=': ')
            for t in range(T):
                a=w.vis()[3];w.step()
                if w.vis()[3]!=a:print("t%d"%(t+1),w.vis()[3],end='; ')
            print()
print(n,"plans; (histories,end pictures):",mx)
