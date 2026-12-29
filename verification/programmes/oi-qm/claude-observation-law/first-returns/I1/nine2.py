from deep import *
def a9():
    C=Counter();mx=0;edge=Counter();disp=Counter();kick=Counter()
    for tp in range(4):
        tu,tv=orbit({(0,0):1},{},2,tp)[-1]
        for off in range(-14,15):
            for ph in range(8):
                for m in (1,-1):
                    for D in (26,27):
                        if (D+off)%2: continue
                        sx=(-D+off)//2;sy=-D-sx
                        g=gliderdir(sx,sy,1,1,m,ph)
                        # same parity class as the target
                        tpar=(tp%2)  # odd phase: cell sits in next layer
                        if even(g)!=(tpar==0 and True or False) and tp%2==0: continue
                        if tp%2==1:
                            # target cell (0,0) sits in layer 'next' : class with odd now-cells
                            if even(g): continue
                        a,b=add(tu,g[0]),add(tv,g[1]);E=energy(a,b,2);assert E==10
                        f=g;tt=(tu,tv);touched=False
                        for _ in range(400):
                            nb=step(a,b,2)
                            for p,x in b.items():
                                for q in((p[0]+1,p[1]),(p[0]-1,p[1]),(p[0],p[1]+1),(p[0],p[1]-1)):
                                    for z in (a,nb):
                                        d=abs(x-z.get(q,0)); mx=max(mx,d)
                            a,b=b,nb
                        f=run(*g,400);tt=run(tu,tv,400)
                        if a==add(f[0],tt[0]) and b==add(f[1],tt[1]): C['no contact']+=1;edge[(off,0)]+=1;continue
                        edge[(off,1)]+=1
                        ng,rest=classify(a,b,cycset(tu,tv))
                        ok=ng==1 and len(rest)==1 and rest[0][2]
                        C['restored+glider' if ok else 'OTHER']+=1
                        if ok:
                            p=(list(rest[0][0])+list(rest[0][1]))[0]; disp[p]+=1
                            for x,y in comps(a,b):
                                k=canon(x,y,2)[:2]
                                if k in glset: kick[glset[k]]+=1
    print('9a',dict(C),'max neighbour difference',mx,'contact offsets',sorted(o for o,c in edge if c),'\n  target displacement',dict(disp),'\n  glider exit shift per 8 ticks',dict(kick))
def b9():
    for name in ('glider','single','bar','sq4'):
        n=ok=0;C=Counter()
        tu,tv=G0 if name=='glider' else targets[name];cyc=cycset(tu,tv)
        for ph in range(8 if name=='glider' else 4):
            u,v=orbit(tu,tv,2,ph)[-1]
            pts=list(u)+list(v);cx=round(sum(p[0] for p in pts)/len(pts));cy=round(sum(p[1] for p in pts)/len(pts))
            pu=(sum(next(iter(u)))%2) if u else 1-(sum(next(iter(v)))%2)
            for i in range(-2,3):
                for j in range(-2,3):
                    q=(cx+i,cy+j)
                    for dl in (1,-1):
                        a,b=dict(u),dict(v)
                        if sum(q)%2==pu: a=add(a,{q:dl})
                        else: b=add(b,{q:dl})
                        a,b=run(a,b,400);n+=1
                        k=[canon(x,y,2)[:2] for x,y in comps(a,b)]
                        if name=='glider': r=any(z in glset for z in k)
                        else: r=any(z in cyc for z in k)
                        ok+=r; C[(r,len(k))]+=1
        print('9b',name,'defects',n,'own kind present after 400 ticks',ok,'%.2f'%(ok/n),dict(C))
def c9b():
    for launch in (1,):
        for p in ((0,0.002,0.005,0.01,0.02) if launch else (0.01,0.05,0.1,0.2)):
            random.seed(7);life=[];form=0
            for s in range(40 if p<0.1 else 12):
                u={};v={}
                for i in range(-30,30):
                    for j in range(-30,30):
                        if random.random()<p:
                            (u if (i+j)%2==0 else v)[(i,j)]=random.choice((1,-1))
                if launch:
                    g=gliderdir(-40,-40+2*random.randint(-6,6),1,1,1,0);u=add(u,g[0]);v=add(v,g[1])
                t=0;alive=0;Tm=1000 if p<0.05 else 400
                while t<Tm:
                    u,v=run(u,v,25);t+=25
                    ng,_=classify(u,v,set())
                    if launch and ng==0:
                        for _ in range(8):
                            u,v=run(u,v,5);t+=5;ng,_x=classify(u,v,set())
                            if ng: break
                        if not ng: t-=40;break
                    if not launch and ng: form+=1;break
                life.append(t)
            life.sort()
            if launch: print('9c litter p',p,'glider present: median ticks',life[20],'quartiles',life[10],life[30],'still present at cap',sum(t>=Tm for t in life),'/40 cap',Tm)
            else: print('9c no launch p',p,'runs with a glider seen',form,'/',len(life),'cap',Tm)
for f in sys.argv[1:]:
    if f in('a9','b9','c9b'): globals()[f]()
