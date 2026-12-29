import itertools, random, sys
from w import *
random.seed(4)
SQ=[['XI','IX','XX'],['IZ','ZI','ZZ'],['XZ','ZX','YY']]   # row products +1; column products +1,+1,-1
def turn(w,a,co): w.turn(a,[co(),0])
def ask(w,q,cells,note,co):   # one question, own note, own fresh turners
    for c,ch in zip(cells,q):
        if ch=='Y': w.phase(c);w.phase(c);w.phase(c)
        if ch in 'XY': turn(w,c,co)
    for c,ch in zip(cells,q):
        if ch!='I': w.pair(c,note)
    for c,ch in zip(cells,q):
        if ch in 'XY': turn(w,c,co)
        if ch=='Y': w.phase(c)
def run(r,c,order,sign,start=None):
    n=10; rnd=lambda: random.getrandbits(1)
    w=W(n,sign)
    if start: start(w)
    turn(w,0,rnd); w.pair(0,2); turn(w,1,rnd); w.pair(1,3)      # pairs 0-2, 1-3
    rowq=SQ[r]; colq=[SQ[i][c] for i in range(3)]
    def A():
        for i in range(3): ask(w,rowq[i],(0,1),4+i,rnd)
    def B():
        for i in range(3): ask(w,colq[i],(2,3),7+i,rnd)
    if order=='AB': A();B()
    elif order=='BA': B();A()
    else:
        for i in range(3): ask(w,rowq[i],(0,1),4+i,rnd); ask(w,colq[i],(2,3),7+i,rnd)
    # partner has transposed Y: yy of one pair is odd, but YY of two pairs even; no correction needed
    return w.x[4:7],w.x[7:10]
def game(sign,order,reps,start=None):
    tab=[]
    for r in range(3):
        for c in range(3):
            g=0
            for _ in range(reps):
                a,b=run(r,c,order,sign,start)
                g+= a[c]==b[r] and sum(a)%2==0 and sum(b)%2==(c==2)
            tab.append(g/reps)
    return tab
for o in('AB','BA','mixed'): print('law',o,game(True,o,60))
print('without sign term',game(False,'AB',60), 'A sum odd / B sum counted as loss')
def rowsok(sign):
    s=0
    for c in range(3):
        L=[sum(run(0,c,'AB',sign)[1])%2 for _ in range(60)]; s+=0; print('  column',c,'odd share',sum(L)/60,end='')
    print()
rowsok(True); rowsok(False)
def evenstart(w):
    fr=[random.getrandbits(1) for _ in range(w.n)]
    for _ in range(60):      # evenly mixed picture and digits by a long random contact walk with random coins
        k=random.random(); a,b=random.sample(range(w.n),2)
        if k<.35: w.turn(a,[random.getrandbits(1),0])
        elif k<.5: w.phase(a)
        else: w.pair(a,b)
t=game(True,'AB',150,evenstart); print('T9 links and digits mixed at the start: mean win',sum(t)/9,'+-',(.25/1350)**.5)
# three-cell paradox: XXX, XYY, YXY, YYX
def ghz(q,sign):
    w=W(6,sign); rnd=lambda: random.getrandbits(1)
    turn(w,0,rnd); w.pair(0,1); w.pair(0,2)
    for i in range(3): ask(w,q[i],(i,),3+i,rnd)
    return sum(w.x[3:])%2
for s in(True,False): print('three cells, sign term',s,{q:sum(ghz(q,s) for _ in range(100))/100 for q in('XXX','XYY','YXY','YYX')})
