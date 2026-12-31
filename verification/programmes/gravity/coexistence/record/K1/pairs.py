# crossed tracks (one class): every pair of wrong cells, second one within +-2 in each axis of the first, same slice or the next one, 4 slices x 10 phases; T ticks, raw rule
import sys
from itertools import product
g=[[0,0,1,0,1,1,1,0,1,0],[1,1,0,1,0,0,0,1,0,1],[1,1,0,1,0,0,0,1,0,1],[0,0,1,0,1,1,1,0,1,0]]
NB=[(1,0,0),(-1,0,0),(0,1,0),(0,-1,0),(0,0,1),(0,0,-1)]
def go(t0,p,c,T,cap):
    p=set(p);c=set(c)
    for t in range(T):
        T0=g[(t0+t)%4];Tm=g[(t0+t-1)%4];Tp=g[(t0+t+1)%4]
        cand={}
        for x,y,z in c:
            n=(3*y+5*z)%10;d=1-2*T0[n]
            for a,b,e in NB: k=(x+a,y+b,z+e);cand[k]=cand.get(k,0)+d
        for r in p: cand.setdefault(r,0)
        nw=set()
        for (x,y,z),m in cand.items():
            n=(3*y+5*z)%10;S=2*T0[n]+T0[(n+3)%10]+T0[(n+7)%10]+2*T0[(n+5)%10]
            v=((S+m+1)//3-(Tm[n]^((x,y,z) in p)))%2
            if v!=Tp[n]: nw.add((x,y,z))
        p,c=c,nw
        if len(c)+len(p)>cap: return None
    return p,c
if __name__=='__main__':
    T=int(sys.argv[1]);from collections import Counter
    res=Counter();cls={}
    for t0 in range(4):
        for n0 in range(10):
            r0=next((0,y,z) for y in range(10) for z in range(2) if (3*y+5*z)%10==n0)
            for d in product(range(-2,3),repeat=3):
                odd=sum(map(abs,d))%2
                if d==(0,0,0): continue
                r1=tuple(a+b for a,b in zip(r0,d))
                # class: same slice needs even distance; next slice needs odd distance
                if odd: # r1 wrong on slice t0+1 additionally
                    st=go(t0,[],[r0],1,99);p,c=st;c=set(c)^{r1};o=go(t0+1,p,c,T,60)
                else: o=go(t0,[],[r0,r1],T,60)
                if o is None: k='grows beyond 60 cells'
                else:
                    a=len(o[0]|o[1]);k='at most %d places at the end'%(4 if a<=4 else 8 if a<=8 else 60)
                res[k]+=1
    print('pairs',sum(res.values()),dict(res))
