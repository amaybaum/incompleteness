"""Two-device chain with outside hands (after a proposal and first run by the opponent of this line; own lane programme, 64 histories per word).
Facts come in their lane. The question hand flips cells of the question lane at height -Lq, the plan hand cells of the plan lane at height H+Lp,
all at clock times fixed in advance. Also: the record left in the lane, equal spacings, all four slots asked."""
import numpy as np, itertools, sys
from chain import starts, expected
U=np.uint64; H=60
one=[(c,a,b,F) for c,a,b in itertools.product((0,1),repeat=3) for F in itertools.product((0,1),repeat=4)]
def handtimes(cyc):
    """arrival ticks the two hands aim at: questions at height 0, plan signals at height H (244 ticks per cycle, nothing else known)"""
    q=[];m=[]
    for j,(c,y0,y1,F) in enumerate(cyc):
        for s in (0,1):
            t=20+244*j+48*s+2*s; q+=[t+24*c,t+24*c+12]
            for e in (0,1):
                g0,g1=F[2*e]^s,F[2*e+1]^s
                if g0 or g1: m.append(H+t+24*e+(0 if g0 and g1 else 12 if g1 else 14))
    return q,m
def run(items,T,looks=()):
    """items: (a,b,m start ticks, hand flips on a, on m as (slice,height)). firing ticks of both devices, ticks at which lane a is wrong at the heights looks"""
    K=len(items); W=(K+63)//64; L=2*T+H+80; z0=T+30; l=[np.zeros((2,L,W),U) for _ in range(3)]; hd={}
    for k,(ta,tb,tm,ha,hm) in enumerate(items):
        w,bit=k//64,U(1)<<U(k%64)
        for t in ta: l[0][0,z0-t,w]^=bit; l[0][1,z0-t+1,w]^=bit
        for t in tb: l[1][0,z0+t,w]^=bit; l[1][1,z0+t-1,w]^=bit
        for t in tm: l[2][0,z0+H+t,w]^=bit; l[2][1,z0+H+t-1,w]^=bit
        for i,h in ((0,ha),(2,hm)):
            for n,z in h: hd.setdefault((n,i,z0+z),np.zeros(W,U))[w]^=bit
    by={}
    for (n,i,z),v in hd.items(): by.setdefault(n,[]).append((i,z,v))
    f=[np.zeros(W,U)]*2; g=[np.zeros(W,U)]*2; R=[[] for _ in range(2+len(looks))]; shield=0
    def adv(a,pts):
        p,u=a; q=p.copy(); q[1:-1]^=u[:-2]|u[2:]
        for z,w in pts: q[z]=p[z]^((~w&(u[z-1]|u[z+1]))|(w&u[z-1]&u[z+1]))
        return np.stack([u,q])
    for n in range(T-1):
        for i,z,v in by.get(n+1,()): l[i][1,z]^=v
        a,b,m=l; e=(n+1)%2==0
        for i,z in enumerate(looks): R[2+i].append(a[1][z0+z].copy())
        for w,x,y,h in ((f,a,b,0),(g,a,m,H)):
            for d in (1,-1): shield+=int((w[1]&~(x[1][z0+h+d]|y[1][z0+h+d])).any())
        nf=f[0]^(a[1][z0]&b[1][z0]) if e else f[0]; ng=g[0]^(a[1][z0+H]&m[1][z0+H]) if e else g[0]
        l=[adv(a,((z0,f[1]),(z0+H,g[1]))),adv(b,((z0,f[1]),)),adv(m,((z0+H,g[1]),))]
        f=[f[1],nf]; g=[g[1],ng]; R[0].append(nf); R[1].append(ng)
    R=[np.array(r) for r in R]; off=[2,2]+[1]*len(looks)
    def ticks(r,k): return (np.nonzero((R[r][:,k//64]>>U(k%64))&U(1))[0]+off[r]).tolist()
    return ticks,shield
def chain(cycs,T,Lq,Lp,looks=()):
    it=[]
    for c in cycs:
        a,b,m=starts(c); q,p=handtimes(c)
        it.append(([] if Lq else a,b,[] if Lp else m,[(t-Lq,-Lq) for t in q] if Lq else [],[(t-Lp,H+Lp) for t in p] if Lp else []))
    return run(it,T,looks)
def bad(cycs,T,Lq,Lp):
    tk,sh=chain(cycs,T,Lq,Lp); return sum((tk(0,k),tk(1,k))!=tuple(expected(c)) for k,c in enumerate(cycs)),sh
if __name__=='__main__':
    two=list(itertools.product(one,repeat=2)); n=0;s=0
    for i in range(0,len(two),8192): x,y=bad(two[i:i+8192],570,10,50); n+=x;s+=y
    print('question hand 10 below device 1, plan hand 50 above device 2, all',len(two),'pairs: bad',n,'shield broken',s)
    S=[[x] for x in one]
    print('single cycles, question hand 5 below: bad',bad(S,330,5,0)[0],'| plan hand 10 above: bad',bad(S,330,10,10)[0],'| 20:',bad(S,330,10,20)[0],'| 30:',bad(S,330,10,30)[0],'of 128')
    # one device, question by hand, three cycles of 60 ticks (slots 12): is the answer in the distance of the pair that leaves?
    Hs=list(itertools.product(itertools.product((0,1),repeat=3),repeat=3))
    for lead in (5,10):
        it=[]
        for h in Hs:
            b=[];q=[]
            for j,(c,y0,y1) in enumerate(h):
                b+=[30+60*j+12*y0,30+60*j+12*(2+y1)]; q+=[(30+62*j+12*(2*c+e)-lead,-lead) for e in (0,1)]
            it.append(([],b,[],q,[]))
        tk,_=run(it,300,(40,)); sel=rec=0
        for k,h in enumerate(Hs):
            sel+=tk(0,k)!=[30+62*j+12*(2*c+(y0,y1)[c])+1 for j,(c,y0,y1) in enumerate(h)]
            rec+=tk(2,k)!=sum([[70+62*j+24*c,70+62*j+24*c+(12 if (y0,y1)[c] else 14)] for j,(c,y0,y1) in enumerate(h)],[])
        print('one device, hand',lead,'below: wrong selection',sel,', record at height 40 without the right answer',rec,'of 512')
    # all four slots asked
    it=[(sum([[30+60*j+12*s for s in range(4)] for j in range(3)],[]),sum([[30+60*j+12*y0,30+60*j+12*(2+y1)] for j,(c,y0,y1) in enumerate(h)],[]),[],[],[]) for h in Hs]
    tk,_=run(it,300); print('all four slots asked: both facts wrong in',sum(tk(0,k)!=sum([[30+64*j+12*y0+1,30+64*j+12*(2+y1)+3] for j,(c,y0,y1) in enumerate(h)],[]) for k,h in enumerate(Hs)),'of 512')
    # equal spacings of the three streams
    rng=np.random.default_rng(4); C=[[one[i] for i in rng.integers(0,128,3)] for _ in range(256)]; it=[]
    for c in C:
        x=[[],[],[]]
        for j,y in enumerate(c):
            for i,l in enumerate(starts([y])): x[i]+=[t+240*j for t in l]
        it.append((*x,[],[]))
    tk,_=run(it,830); late=sum(any(t>240 for t in tk(0,k)) for k in range(256)); print('equal spacings 240: histories with any answer after cycle 0:',late,'of 256; with any act after it:',sum(any(t>310 for t in tk(1,k)) for k in range(256)))
    # third look, above device 2: both halves without the plan
    tk,_=chain(S,420,0,0,(H+30,)); D={}
    for k,c in enumerate(S):
        t=tk(2,k); cc,y0,y1,F=c[0]; D.setdefault((min(t[1]-t[0],t[3]-t[2])),set()).add((y0,y1)[cc])
    print('above device 2: smaller distance of the two pairs -> answers',D)
