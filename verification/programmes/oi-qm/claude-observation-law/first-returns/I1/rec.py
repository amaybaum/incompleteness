from pair import orbits,step,sg
from collections import Counter
from math import log2
import sys
# 3a survival versus range
def split(xs,vs,g,R):
    for k in range(3):
        i,j=[q for q in range(3) if q!=k]
        if abs(xs[i]-xs[j])<=R and (xs[i]-xs[j],vs[i]-vs[j]) in g:
            d=2*xs[k]-xs[i]-xs[j]; rel=2*vs[k]-vs[i]-vs[j]
            if abs(d)>6*R and d*rel>0: return k,(i,j)
    a,b,c=sorted(range(3),key=lambda q:xs[q])
    if xs[b]-xs[a]>R and xs[c]-xs[b]>R and vs[a]<=vs[b]<=vs[c]: return 'free',None
    return None
for R in range(1,9):
    g,o=orbits(R); row=[]; und=0; tot=Counter()
    for u in range(1,9):
        n=s=same=0
        for P in (0,1):
            if 2*u<=P: continue
            for (r,w),oi in g.items():
                if (r,w)==(0,0) or (w-P)%2: continue
                v2=(P-w)//2
                for off in range(u*len(o[oi])):
                    xs=[0,r,-(4*R+2)-off]; vs=[v2,v2+w,u]; n+=1
                    for t in range(4000):
                        xs,vs=step(xs,vs,R)
                        if t>2:
                            q=split(xs,vs,g,R)
                            if q: break
                    else: und+=1; continue
                    if q[0]!='free':
                        s+=1
                        if q[0]==2 and g[(xs[1]-xs[0],vs[1]-vs[0])]==oi: same+=1
        row.append("%d(%d)"%(round(100*s/n),round(100*same/n))); tot['n']+=n;tot['s']+=s;tot['same']+=same
    print("R",R,"survive%(same orbit%) u=1..8:",row,"all %.1f%% same %.1f%% n=%d undecided %d"%(100*tot['s']/tot['n'],100*tot['same']/tot['n'],tot['n'],und))
# 3b recorder
R=3; g,o=orbits(R)
def run(mode):
    J=Counter(); ns=0; n=0
    for u in (3,4,5,6):
        for off in range(24):
            n+=1
            xs=[0,1] if mode!='nopair' else [10**7,2*10**7]; vs=[0,0]
            xs.append(-14-off); vs.append(u if mode!='nofirst' else -9)
            for t in range(200):
                xs,vs=step(xs,vs,R, 0 if (mode=='relay' and t>=60) else 1)
            # surviving pair?
            pr=None
            for i in range(3):
                for j in range(i):
                    if (xs[i]-xs[j],vs[i]-vs[j]) in g: pr=(j,i)
            if mode in('nopair','relay'): pr=(0,1)
            if not pr: continue
            ns+=1
            p=[xs[pr[0]],xs[pr[1]]]; q=[vs[pr[0]],vs[pr[1]]]
            p.append(-600 if q[0]+q[1]>=0 else -600); q.append(5)
            for t in range(1500): p,q=step(p,q,R,0 if mode=='relay' else 1)
            J[(u,q[2])]+=1
    T=sum(J.values()); a=Counter();b=Counter()
    for (x,y),c in J.items(): a[x]+=c;b[y]+=c
    I=sum(c/T*log2(c*T/(a[x]*b[y])) for (x,y),c in J.items())
    print(mode,"tried",n,"survived",ns,"I(command;probe exit velocity | survived)=%.3f bit"%I,"exits",dict(b))
for m in('object','nopair','nofirst','relay'): run(m)
