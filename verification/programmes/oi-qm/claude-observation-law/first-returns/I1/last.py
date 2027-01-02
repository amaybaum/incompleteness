from deep import *
import itertools
def strip(a,b,cyc,c):
    # remove gliders far from c
    u={};v={};ng=0;rest=[]
    for x,y in comps(a,b):
        k=canon(x,y,2)[:2]
        p=next(iter(x)) if x else next(iter(y))
        if k in glset and max(abs(p[0]-c[0]),abs(p[1]-c[1]))>30: ng+=1;continue
        u.update(x);v.update(y);rest.append((k in cyc,k in glset))
    return u,v,rest,ng
def a12(names,nseq=25,nl=25):
    for name in names:
        random.seed(3);tu0,tv0=targets[name];cyc=cycset(tu0,tv0);tot=res=0;life=[];wait=[];alive=0
        for q in range(nseq):
            tu,tv=tu0,tv0;cont=0;dead=False
            for k in range(nl):
                p=list(tu)+list(tv);cx=round(sum(z[0] for z in p)/len(p));cy=round(sum(z[1] for z in p)/len(p))
                sgx,sgy=random.choice((1,-1)),random.choice((1,-1)); off=random.randint(-6,6);m=random.choice((1,-1));ph=random.randrange(8)
                D=random.choice((14,15)); a0=(D+off)//2; b0=D-a0
                g=gliderdir(cx-sgx*a0,cy-sgy*b0,sgx,sgy,m,ph)
                if not even(g): g=gliderdir(cx-sgx*a0-sgx,cy-sgy*b0,sgx,sgy,m,ph)
                a,b=run(add(tu,g[0]),add(tv,g[1]),40); f=run(*g,40)
                t=40
                while True:
                    a,b,rest,ng=strip(a,b,cyc,(cx,cy))
                    if len(rest)==1 and rest[0][0]: break
                    if t>=2400: dead=True;break
                    a,b=run(a,b,40);t+=40
                f=run(*g,t);k2=run(tu,tv,t)
                touched=not(a==k2[0] and b==k2[1])  # target itself altered in phase/place or excited
                if touched or t>240: cont+=1;tot+=1;wait.append(t);res+=not dead
                if dead: break
                tu,tv=a,b
            life.append(cont);alive+=not dead
        life.sort();wait.sort()
        print('12a',name,'restored/altering contacts %d/%d=%.2f'%(res,tot,res/max(1,tot)),'median contacts before permanent change',life[len(life)//2],'never changed',alive,'/',nseq,'wait median',wait[len(wait)//2],'max of restored',max([w for w in wait if w<2400] or [0]))
def b12():
    C=Counter();ex=None
    for dly in range(0,25,3):
        for (dx,dy) in ((1,1),(1,-1)):
            for o1 in range(-3,4):
                for o2 in range(-3,4):
                    s=[]
                    for (ax,ay),o,dl in (((1,1),o1,0),((dx,dy),o2,dly)):
                        D=14 if o%2==0 else 15; a0=(D+o)//2; g=gliderdir(-ax*a0,-ay*(D-a0),ax,ay,1,0)
                        if not even(g): g=gliderdir(-ax*(a0+1),-ay*(D-a0),ax,ay,1,0)
                        s.append(g)
                    if s[0][0]==s[1][0]: continue
                    u,v=run(add({(0,0):1},s[0][0]),s[0][1],dly) # first starts dly ticks earlier
                    if dly%2: u,v=run(u,v,1)
                    a,b=run(add(u,s[1][0]),add(v,s[1][1]),300)
                    ng,rest=classify(a,b,cycset({(0,0):1},{}))
                    key=(ng,len(rest),all(r[2] for r in rest)); C[key]+=1
                    if key!=(2,1,True) and ex is None: ex=(dly,(dx,dy),o1,o2,key)
    print('12b two gliders: (gliders out, standing pieces, all pieces are singles)',dict(C),'first other',ex)
    # E=11 glider
    u0={(0,0):-1,(0,2):-1,(1,1):-1};v0={(0,1):-2,(1,0):-1,(2,1):1}
    o=orbit(u0,v0,2,9);sh=canon(*o[9],2)[2];s0=canon(*o[0],2)[2];d=(sh[0]-s0[0],sh[1]-s0[1])
    shapes=set(canon(a,b,2)[:2] for a,b in orbit(u0,v0,2,18))
    C=Counter()
    for ph in range(18):
        for off in range(-6,7):
            for D in (20,21):
                a,b=orbit(u0,v0,2,ph)[-1]
                mv=lambda w:{(p[0]+off-d[0]*D,p[1]-d[1]*D):x for p,x in w.items()}
                g=(mv(a),mv(b))
                if not g[0] or not even(g): continue
                a,b=run(add({(0,0):1},g[0]),g[1],600)
                f=run(*g,600)
                if a==add(f[0],run({(0,0):1},{},600)[0]) and b==f[1] : C['no contact']+=1;continue
                pieces=[]
                for x,y in comps(a,b):
                    k=canon(x,y,2)[:2]
                    pieces.append('g8' if k in glset else 'g11' if k in shapes else 'E%d'%energy(x,y,2))
                C[tuple(sorted(pieces))]+=1
    print('12b E=11 glider, shift/9 ticks',d,dict(C))
def c12():
    q=5;ce=lambda z:(z+q//2)%q-q//2
    def site(b,nb):
        D=sum(ce(x-b) for x in nb)
        if D%2: return b
        y=(b+D//2)%q
        D2=sum(ce(x-y) for x in nb)
        return y if D2%2==0 and (y+D2//2)%q==b else b
    bad=sum(site(site(b,nb),nb)!=b for b in range(q) for nb in itertools.product(range(q),repeat=4))
    used=sum(site(b,nb)!=b for b in range(q) for nb in itertools.product(range(q),repeat=4))
    print('12c involution failures',bad,'of',q**5,'moving cases',used)
    mism=0;n=0;Lr=44
    for c in (0,3):
        for (sx,sy,m) in ((-8,-6,1),(-8,-6,-1),(-7,-7,1),(-9,-5,-1),(-6,-8,1)):
            g=gliderdir(sx,sy,1,1,m,0);u=add({(0,0):1},g[0]);v=g[1];n+=1
            A=[[(c+u.get((i-22,j-22),0))%q for j in range(Lr)] for i in range(Lr)];B=[[(c+v.get((i-22,j-22),0))%q for j in range(Lr)] for i in range(Lr)]
            for t in range(90):
                N=[[site(A[i][j],(B[(i+1)%Lr][j],B[i-1][j],B[i][(j+1)%Lr],B[i][j-1])) for j in range(Lr)] for i in range(Lr)]
                A,B=B,N;u,v=v,step(u,v,2)
            mism+=any(B[i][j]!=(c+v.get((i-22,j-22),0))%q for i in range(Lr) for j in range(Lr))
    print('12c collisions compared',n,'mismatches',mism)
if sys.argv[1]=='a': a12(sys.argv[2:])
if sys.argv[1]=='b': b12()
if sys.argv[1]=='c': c12()
