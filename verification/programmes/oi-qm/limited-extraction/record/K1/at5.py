from at import *
print('---')
T=26
def mk(par,x,p,ly=None):
    rk,lk,ty,a,b,tx,vx=par
    w=W();h=w.add((0,0),(0,2),(0,2),x=x,slot=p);k=w.add((0,-5-lk+2),(0,rk),(0,lk),x=1);w.bond(k,h,(0,5))
    w.add((0,0),(0,2)); w.add((tx,ty),(0,a),(vx,b),x=1) if vx==0 else w.add((tx,ty),(vx,a),(vx,b),x=1)
    if ly is not None:w.add((0,ly),(0,2))
    return w
cand=[]
for rk in range(-2,2):
  for lk in range(-2,3):
    for a in range(-2,3):
      for b in range(-2,3):
        for ty in range(-1,-31,-1):
          for vx,tx in((0,0),(1,-8),(1,-12)):
            w=mk((rk,lk,ty,a,b,tx,vx),1,0);x0=1;t1=None
            for t in range(12):
                w.step()
                if w.s[0]==1 and w.x[0]==0: t1=t+1;break
            if t1 and not getattr(w,'hot',False): cand.append((rk,lk,ty,a,b,tx,vx))
print("starts in which the head, after getting its slot back, is turned:",len(cand),cand[:3])
found=None
for par in cand[:400]:
    for ly in range(-3,-80,-1):
        H=set();ok=True
        for x,p in product((0,1),repeat=2):
            w=mk(par,x,p,ly);h=[w.vis()]
            for t in range(T):
                f=[q is not None for q in w.s];z=list(w.z);w.step();h.append(w.vis())
                for L in(2,4):
                    if w.s[L] is not None and not f[L] and any(z[i][1]>=z[L][1] for i in range(5) if i not in(0,L) and not(i==2 and L==4 and z[2][1]>z[4][1])): ok=False
            ok&=not getattr(w,'hot',False)
            H.add(tuple(h))
            if not ok:break
        if ok and len(H)==4: found=(par,ly);break
    if found:break
print("found:",found)
if found:
    for x,p in product((0,1),repeat=2):
        w=mk(*(found[0],x,p,found[1]));print(" x,p=",x,p,"(head,tail,light1,turner,light2)",end=' ')
        for t in range(T):
            a=w.vis()[3];w.step()
            if w.vis()[3]!=a:print("t%d"%(t+1),*w.vis()[3],sep='',end=' ')
        print()
