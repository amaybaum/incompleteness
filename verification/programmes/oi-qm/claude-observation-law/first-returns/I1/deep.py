from coll import *
import random
def run(u,v,T):
    for _ in range(T): u,v=v,step(u,v,2)
    return u,v
def cycset(tu,tv,n=64):
    s=set()
    for a,b in orbit(tu,tv,2,n): s.add(canon(a,b,2)[:2])
    return s
def classify(a,b,cyc):
    ng=0;rest=[]
    for x,y in comps(a,b):
        k=canon(x,y,2)[:2]
        if k in glset: ng+=1
        else: rest.append((x,y,k in cyc))
    return ng,rest
def width(x,y):
    p=list(x)+list(y); return max(max(q[i] for q in p)-min(q[i] for q in p)+1 for i in(0,1))
def gliderdir(sx,sy,sgx,sgy,m,ph):
    # glider moving (sgx,sgy)/4 per tick with corner cell at (sx,sy)
    g=({(sx,sy):2*m},{(sx,sy+sgy):m,(sx+sgx,sy):m})
    return orbit(*g,2,ph)[-1]
def even(g):
    if g[0]: p=next(iter(g[0])); return (p[0]+p[1])%2==0
    p=next(iter(g[1])); return (p[0]+p[1])%2==1
def a8():
    for name in ('bar','sq2','sq3','sq4'):
        tu,tv=targets[name];cyc=cycset(tu,tv);C=Counter();times=[];n=0
        for D in (14,15):
          for df in range(-9,10):
            if (D+df)%2: continue
            sx=(-D+df)//2; sy=-D-sx
            for m in (1,-1):
              for lay in (0,1):
                g=gliderdir(sx,sy,1,1,m,lay)
                if not even(g): continue
                a,b=run(add(tu,g[0]),add(tv,g[1]),176)
                ng,rest=classify(a,b,cyc)
                if ng: continue
                n+=1; t=176
                while t<6000:
                    a,b=run(a,b,40);t+=40; ng,rest=classify(a,b,cyc)
                    if ng: break
                if ng:
                    a,b=run(a,b,160); ng,rest=classify(a,b,cyc)
                times.append(t)
                C[(('emits',ng) if ng else 'no emission'),'restored' if len(rest)==1 and rest[0][2] else 'gone' if not rest else 'changed, width<=%d'%(10*((max(width(x,y) for x,y,_ in rest)+9)//10))]+=1
        print('8a',name,'absorbed',n,dict(C),'times',sorted(times))
def b8():
    for label,(dx,dy),(px,py) in (('head-on',(-1,-1),(12,12)),('right angle',(1,-1),(0,12))):
        C=Counter();ex={};n=0
        for off in range(-7,8):
            for m in (1,-1):
                for ph in range(8):
                    q=gliderdir(0,0,1,1,1,0)
                    if label=='head-on': sx,sy=px+off,py-off
                    else: sx,sy=px+off,py+off   # crossing course
                    h=gliderdir(sx,sy,dx,dy,m,ph)
                    if not even(h): h=gliderdir(sx+1,sy,dx,dy,m,ph)
                    n+=1
                    a,b=run(add(q[0],h[0]),add(q[1],h[1]),400)
                    f=run(*q,400);k=run(*h,400)
                    if a==add(f[0],k[0]) and b==add(f[1],k[1]): C['no contact']+=1;continue
                    ng,rest=classify(a,b,set())
                    st=[(energy(x,y,2),width(x,y)) for x,y,_ in rest]
                    key=(ng,'remainder pieces %d'%len(rest)); C[key]+=1; ex.setdefault(key,(off,m,ph,sorted(st)[:4]))
        print('8b',label,'runs',n)
        for k,c in sorted(C.items(),key=str): print('    ',k,c,ex.get(k))
def c8():
    random.seed(1)
    for name in ('single','bar','sq2','sq3','sq4'):
        tu0,tv0=targets[name];cyc=cycset(tu0,tv0);life=[];alive=0;shift=[];restored_contacts=0
        for q in range(60):
            tu,tv=tu0,tv0;cont=0;dead=False
            for k in range(40):
                p=list(tu)+list(tv);cx=round(sum(z[0] for z in p)/len(p));cy=round(sum(z[1] for z in p)/len(p))
                sgx,sgy=random.choice((1,-1)),random.choice((1,-1)); off=random.randint(-9,9);m=random.choice((1,-1));ph=random.randrange(8)
                D=random.choice((14,15)); a0=(D+off)//2; b0=D-a0
                g=gliderdir(cx-sgx*a0,cy-sgy*b0,sgx,sgy,m,ph)
                if not even(g): g=gliderdir(cx-sgx*a0-sgx,cy-sgy*b0,sgx,sgy,m,ph)
                a,b=run(add(tu,g[0]),add(tv,g[1]),176); f=run(*g,176);k2=run(tu,tv,176)
                if a==add(f[0],k2[0]) and b==add(f[1],k2[1]): tu,tv=k2;continue
                cont+=1
                ng,rest=classify(a,b,cyc)
                if len(rest)==1 and rest[0][2]:
                    tu,tv=rest[0][0],rest[0][1]; restored_contacts+=1
                else: dead=True;break
            life.append(cont)
            if not dead: alive+=1
            p=list(tu)+list(tv); shift.append(max(abs(sum(z[i] for z in p)/len(p)) for i in (0,1)))
        life.sort(); tot=sum(life)
        print('8c',name,'per-contact restoration %d/%d=%.2f'%(restored_contacts,tot,restored_contacts/max(1,tot)),'contacts before change: median',life[30],'max',life[-1],'unchanged after 40 launches',alive,'/60; largest displacement %.1f'%max(shift))
def d8():
    for tname in ('single','vacuum'):
        for first in (1,-1,0):
            tu,tv=targets['single'] if tname=='single' else ({},{})
            u,v=tu,tv
            if first:
                g=gliderdir(-8,-6,1,1,first,0); u,v=add(u,g[0]),add(v,g[1])
            a,b=run(u,v,176)
            rec=[(x,y) for x,y in comps(a,b) if canon(x,y,2)[:2] not in glset]
            a2,b2=run(a,b,1200); # keep going, exact period 4
            rec2=[(x,y) for x,y in comps(a2,b2) if canon(x,y,2)[:2] not in glset]
            for aim in ((-8,-6),(-7,-7),(-6,-8)):
                h=gliderdir(*aim,1,1,1,0)
                c,e=run(add(a2,h[0]),add(b2,h[1]),176)
                near=[(sorted(x.items()),sorted(y.items())) for x,y in comps(c,e) if width(x,y)<20 and max(abs(z) for p in list(x)+list(y) for z in p)<80]
                print('8d target',tname,'command',first,'record t176',rec,'t1376',rec2,'aim',aim,'after probe',near)
import sys
if sys.argv[0].endswith("deep.py"):
    for f in sys.argv[1:]: globals()[f]()
