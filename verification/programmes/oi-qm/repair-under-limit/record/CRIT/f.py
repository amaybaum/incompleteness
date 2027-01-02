# one fault anywhere inside a cycle, then clean cycles. Own simulation. Everything is affine: contents 0 decide; checked with random contents.
import itertools, random
from collections import Counter, defaultdict
word=[(1,0),(0,1),(0,-1),(-1,0),(0,0)]
g=[[word[(j-k)%5] for j in range(5)] for k in range(4)]
add=lambda k,j,c:(g[k][j][0]*c[1]-g[k][j][1]*c[0])%3
syn=lambda B:tuple(sum(add(k,j,B[j]) for j in range(5))%3 for k in range(4))
SH=[(a,b) for a in range(3) for b in range(3) if a or b]
T={}
for j in range(5):
    for s in SH: T[syn([s if i==j else (0,0) for i in range(5)])]=(j,s)
def shift(B,j,s,sg=1): B[j]=((B[j][0]+sg*s[0])%3,(B[j][1]+sg*s[1])%3)
def fix(B,r):
    if tuple(r) in T: j,s=T[tuple(r)]; shift(B,j,s,-1)
def ok(B,Z): # logical digits and checks as at the start
    d=[((B[j][0]-Z[j][0])%3,(B[j][1]-Z[j][1])%3) for j in range(5)]
    return sum(a for a,_ in d)%3==0 and sum(b for _,b in d)%3==0 and not any(syn(d))
# RAIL: slots 0..13. riders enter cell 1 at steps 1..4 (one after another), rider k is on cell s-k at step s (k=0..3)
def rail(B,r,ev=None):
    """ev=(slot,kind,data); slots: 0..8 before step slot+1; 9 collect done?; see below"""
    h=[0]*4; f=[0]*4
    def do(slot):
        if ev and ev[0]==slot:
            k,d=ev[1],ev[2]
            if k=='cell': shift(B,*d)
            elif k=='h': h[d[0]]=(h[d[0]]+d[1])%3
            elif k=='r': r[d[0]]=(r[d[0]]+d[1])%3
            elif k=='f': f[d[0]]+=d[1]
    for s in range(1,9):
        do(s-1)
        for k in range(4):
            c=s-1-k
            if 0<=c<5: h[k]=(h[k]+add(k,c,B[c]))%3; f[k]+=1
    do(8)                                            # after the ride, before collecting
    for k in range(4):
        if f[k]==5: r[k]=(r[k]+h[k])%3
    do(9)                                            # collected, before the repair
    fix(B,r); do(10)                                 # repaired, before the cleaning
    for k in range(4):
        if f[k]==5: r[k]=(r[k]-h[k])%3
    do(11)
def kick(B,a,ev=None):
    r=[0]*4; n=0; c=0
    def do():
        nonlocal n,c
        if ev and ev[0]==n:
            k,d=ev[1],ev[2]
            if k=='cell': shift(B,*d)
            elif k=='probe': a[0]=(a[0]+d[0])%3;a[1]=(a[1]+d[1])%3
            elif k=='c': c=(c+d)%3
            elif k=='r': r[d[0]]=(r[d[0]]+d[1])%3
        n+=1
    for k in range(4):
        for j in range(5):
            if g[k][j]==(0,0): continue
            do(); al,be=-g[k][j][1],g[k][j][0]
            a[0]=(a[0]+al*B[j][0]+be*B[j][1])%3; B[j]=((B[j][0]+be*a[1])%3,(B[j][1]-al*a[1])%3)
        do(); c=(c+a[0])%3; a[1]=random.randrange(3)
        do(); r[k]=c; a[0]=(a[0]-c)%3; c=0
    do(); fix(B,r); do(); return n
def trial(law,ev,Z,after=3):
    B=list(Z); r=[0]*4; a=[0,random.randrange(3)]; res=[]
    for t in range(after+1):
        e=ev if t==0 else None
        rail(B,r,e) if law=='RAIL' else kick(B,a,e)
        res.append(ok(B,Z))
    return res
random.seed(4)
def zs():
    out=[[(0,0)]*5]
    while len(out)<4:
        z=[(random.randrange(3),random.randrange(3)) for _ in range(5)]
        if not any(syn(z)): out.append(z)
    return out
for law in('RAIL','KICK'):
    evs=[]
    if law=='RAIL':
        for sl in range(12):
            evs+=[(sl,'cell',(j,s)) for j in range(5) for s in SH]+[(sl,'r',(k,e)) for k in range(4) for e in(1,2)]
            evs+=[(sl,'h',(k,e)) for k in range(4) for e in(1,2) if sl>=k+1 and sl<11]
    else:
        n=kick([(0,0)]*5,[0,0]); 
        for sl in range(n): evs+=[(sl,'cell',(j,s)) for j in range(5) for s in SH]+[(sl,'probe',s) for s in SH]+[(sl,'c',e) for e in(1,2)]+[(sl,'r',(k,e)) for k in range(4) for e in(1,2)]
    assert all(trial(law,None,z)==[True]*4 for z in zs())
    tab=defaultdict(Counter); per=defaultdict(Counter)
    for ev in evs:
        rr=[]
        for z in zs():
            for rep in range(6 if law=='KICK' else 1): rr.append(trial(law,ev,z))
        ever=[all(r[t] for r in rr) for t in range(4)]
        cls='right after this cycle' if ever[0] else 'right after the next clean cycle' if ever[1] else 'right later' if ever[3] else 'RUINED'
        if cls=='RUINED' and any(r[3] for r in rr): cls='RUINED (for some token/probe digits)'
        tab[ev[1]][cls]+=1; per[ev[1]][ev[0]]+=cls.startswith('RUINED')
    print(law,'single faults tried:',len(evs))
    for k in tab: print('  ',k,dict(tab[k]),' ruined by slot',[per[k][s] for s in sorted(per[k])])
# control: fault before slot 0 only -> all right (already in table slot 0). noise: chance e per cell and step slot
def noisy(e,cycles,runs=300):
    bad=0
    for _ in range(runs):
        B=[(0,0)]*5;r=[0]*4
        for t in range(cycles):
            evl=[(sl,'cell',(j,random.choice(SH))) for sl in range(11) for j in range(5) if random.random()<e]
            # several faults: run with a list
            h=[0]*4
            def do(sl):
                for ev in evl:
                    if ev[0]==sl: shift(B,*ev[2])
            for s in range(1,9):
                do(s-1)
                for k in range(4):
                    c=s-1-k
                    if 0<=c<5: h[k]=(h[k]+add(k,c,B[c]))%3
            do(8);fix(B,h);do(9);do(10)
        rail(B,[0]*4); bad+=not ok(B,[(0,0)]*5)
    return bad/runs
for e in(0.003,0.001,0.0003):
    print('RAIL, shift chance',e,'per cell and step: wrong after 10, 50 cycles',noisy(e,10),noisy(e,50),'| unrepaired pair in one bare cell, same time:',round(1-(1-e)**(11*10),3),round(1-(1-e)**(11*50),3))
