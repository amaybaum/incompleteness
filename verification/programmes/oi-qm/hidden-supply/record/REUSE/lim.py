# limit of the stream device: facts as linear forms; the device in the new order, observers add random contacts of their own
import random
from swap import Span
q=3;R=random.Random(4);O=[(0,3,1,2),(1,4,2,3),(0,2,3,4),(0,4,1,3)]
CO=[{k:(1,0),(k+1)%5:(0,1),(k+2)%5:(0,2),(k+3)%5:(2,0)} for k in range(4)]
def go(known,obs,cyc=4,extra=30):
    T=16*cyc//4+extra+cyc*4; n=10+T; e=lambda i:[int(i==k) for k in range(n)]; z=[0]*n; ad=lambda u,v,f:[(a+f*b)%q for a,b in zip(u,v)]
    b=[[e(2*i),e(2*i+1)] for i in range(5)]; S=Span(); fr=10
    lx,lp=z,z
    for i in range(5): lx=ad(lx,b[i][0],1); lp=ad(lp,b[i][1],1)
    for c in CO: # block prepared clean: the four checks are known
        f=z
        for j,(al,be) in c.items(): f=ad(ad(f,b[j][0],al),b[j][1],be)
        S.add(f)
    def cell(plan):
        nonlocal fr
        x,p=z,(z if known else e(fr)); fr+=1
        for j,al,be in plan: x=ad(ad(x,b[j][0],al),b[j][1],be); b[j][0]=ad(b[j][0],p,be); b[j][1]=ad(b[j][1],p,-al)
        S.add(x)   # shown; the cell is closed, p never shown
    ex=extra
    for c in range(cyc):
        for k in range(4):
            cell([(j,)+CO[k][j] for j in O[k]])
            if obs and ex and R.random()<.7:
                ex-=1; cell([(R.randrange(5),R.randrange(3),R.randrange(3)) for _ in range(R.randint(1,5))])
    return S.has(lx)+S.has(lp), any(S.has([(a*u+b_*v)%q for u,v in zip(lx,lp)]) for a,b_ in((1,0),(0,1),(1,1),(1,2)))
from collections import Counter
print('device alone: record digits known',Counter(go(0,0) for _ in range(20)))
print('observers join in, p unknown:',Counter(go(0,1) for _ in range(300)))
print('CONTROL stream p known:',Counter(go(1,1) for _ in range(300)))
