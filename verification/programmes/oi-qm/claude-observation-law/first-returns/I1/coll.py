from show import step,energy,canon,orbit,rep
from collections import Counter,defaultdict
import sys
G0=({(0,0):2},{(0,1):1,(1,0):1})
gl={canon(a,b,2)[:2]:t for t,(a,b) in enumerate(orbit(*G0,2,7))}
# all four directions
from show import syms
glset={}
for pm,sg in syms(2):
    f=lambda w:{tuple(sg[i]*p[pm[i]] for i in range(2)):a for p,a in w.items()}
    for t,(a,b) in enumerate(orbit(f(G0[0]),f(G0[1]),2,8)):
        a2,b2=orbit(a,b,2,8)[-1]
        k=canon(a,b,2);k2=canon(a2,b2,2)
        glset[k[:2]]=(k2[2][0]-k[2][0],k2[2][1]-k[2][1])
def comps(u,v):
    pts=set(u)|set(v);out=[]
    while pts:
        q=[pts.pop()];c=set(q)
        while q:
            x,y=q.pop()
            n=[p for p in pts if abs(p[0]-x)<=2 and abs(p[1]-y)<=2]
            for p in n: pts.discard(p);c.add(p);q.append(p)
        out.append(({p:a for p,a in u.items() if p in c},{p:a for p,a in v.items() if p in c}))
    return out
def drop(n,h=1):
    # one parity class: even sites in layer 0, odd in layer 1
    u={};v={}
    for i in range(n):
        for j in range(n):
            (u if (i+j)%2==0 else v)[(i,j)]=h
    return u,v
targets={'single':({(0,0):1},{}),'bar':({(0,0):1},{(1,0):1}),'sq2':drop(2),'sq3':drop(3),'sq4':drop(4)}
def add(a,b):
    o=dict(a)
    for p,x in b.items():
        o[p]=o.get(p,0)+x
        if o[p]==0:del o[p]
    return o
if __name__=="__main__":
    T=176
    for name in sys.argv[1:]:
        tu,tv=targets[name]
        cyc={}
        for t,(a,b) in enumerate(orbit(tu,tv,2,64)):
            k=canon(a,b,2); 
            if t and (a,b)==(tu,tv): per=t;break
            cyc[k[:2]]=cyc.get(k[:2],[])+[(t,k[2])]
        else: per=None
        C=Counter();ex={};n=0
        for D in (14,15):
          for df in range(-9,10):
            if (D+df)%2: continue
            sx=(-D+df)//2; sy=-D-sx
            for m in (1,-1):
              for lay in (0,1):
                # parity class: glider now-cell must be on even site if lay 0; lay 1 = start from phase 1
                g=orbit({(sx,sy):2*m},{(sx,sy+1):m,(sx+1,sy):m},2,1)[lay]
                p=next(iter(g[0]))
                if (p[0]+p[1])%2: continue
                n+=1
                u=add(tu,g[0]);v=add(tv,g[1]);E=energy(u,v,2)
                fu=orbit(*g,2,T)[-1]; tt=orbit(tu,tv,2,T)[-1]
                a,b=orbit(u,v,2,T)[-1]
                assert energy(a,b,2)==E
                if a==add(fu[0],tt[0]) and b==add(fu[1],tt[1]): C['no contact']+=1; continue
                cs=comps(a,b); ng=0;rest=[];Es=0
                for x,y in cs:
                    k=canon(x,y,2); Es+=energy(x,y,2)
                    if k[:2] in glset: ng+=1;dirn=glset[k[:2]]
                    else: rest.append((x,y))
                assert Es==E
                if len(rest)==1 or (len(rest)>=1 and False):
                    k=canon(*rest[0],2)
                    if k[:2] in cyc:
                        same=any(((tt==rest[0])) for _ in (0,))
                        lab='target intact same phase' if same else 'target intact shape, moved or rephased'
                    else: lab='target changed'
                elif not rest: lab='target gone'
                else: lab='%d static pieces'%len(rest)
                key=(ng,lab); C[key]+=1
                ex.setdefault(key,(sx,sy,m,lay,dirn if ng else None,rest[:1]))
        print(name,"E",energy(tu,tv,2),"period",per,"runs",n)
        for k,c in sorted(C.items(),key=str): print("   ",k,c,ex.get(k))
