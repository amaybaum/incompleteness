import time
from layer import *
S4=[(0,1),(2,3)]
Wq=start(4,[link(4,0,2,'q'),blank(4,1),blank(4,3)]); Ws=start(4,[link(4,0,2,'s4'),blank(4,1),blank(4,3)])
W2=start(4,[link(4,0,2,'q'),link(4,1,3,'q')])
def corr(w,plan,a,b): return sum(p*(-1)**(s[a]^s[b]) for s,p in run(w,plan).items())
for nm,w,W in(('quantum pair',Layer(4,Wq,16),Wq),('S=4 link',Layer(4,Ws,16),Ws),('two quantum pairs',Layer(4,W2,16),W2),('ordinary',Ordinary(4,[(0,2)]),None),('CONTROL bad',Bad(4,Wq,16),Wq)):
    E=[corr(w,[('t',0)]*a+[('t',2)]*b,0,2) for a in(0,1) for b in(0,1)]
    print('==',nm,'agreement',[round(e,3) for e in E],'S =',round(max(abs(sum(E)-2*e) for e in E),4))
    for mode,L in(('plain',12),('plain',60),('left',12),('free',7)):
        t=time.time(); r=signals(w,4,S4,mode,150,L,W0=W); print('  ',mode,'up to',L,r)
    # outside notes: B reads, turns, reads; A turns before or not
    D=[]
    for far in(0,1):
        C=collections.Counter()
        for h in w.start():
            if far: h=w.act(h,('t',0))
            r=w.shown(h)[2]; h=w.act(h,('t',2)); r=(r,w.shown(h)[2]); C[r]+=1/len(w.start())
        D.append(C)
    print('   outside notes read-turn-read: signal',tv(*D))
    if hasattr(w,'L'): print('   labels met',len(w.L),'points per label',w.N)
# game of nine questions, two pairs, answers read from the shown digits
w=Layer(4,W2,16); T=lambda a:('t',a); C_=lambda a,b:('c',a,b)
row=[([T(0),T(1)],lambda x:(x[0],x[1],x[0]^x[1])),([],lambda x:(x[1],x[0],x[0]^x[1])),([T(1),C_(0,1),T(1),T(0),T(1)],lambda x:(x[0],x[1],x[0]^x[1]))]
col=[([T(2)],lambda x:(x[2],x[3],x[2]^x[3])),([T(3)],lambda x:(x[3],x[2],x[2]^x[3])),([C_(2,3),T(2)],lambda x:(x[2],x[3],1^x[2]^x[3]))]
for nm,v in(('layer',w),('ordinary',Ordinary(4,[(0,2),(1,3)]))):
    rng=random.Random(5); g=0;tot=0; idle=[]
    print('game',nm,[sum(p for s,p in run(v,row[r][0]+col[c][0]).items() if row[r][1](s)[c]==col[c][1](s)[r]) for r in range(3) for c in range(3)])
# after 3000 acts: long plan followed by its inverse, then the game
rng=random.Random(9); pl=[rng.choice([T(0),T(1),T(2),T(3),C_(0,1),C_(1,0),C_(2,3),C_(3,2),C_(0,2),C_(3,1)]) for _ in range(1500)]; pl=pl+pl[::-1]
print('game after 3000 acts',[round(sum(p for s,p in run(w,pl+row[r][0]+col[c][0]).items() if row[r][1](s)[c]==col[c][1](s)[r]),4) for r in range(3) for c in range(3)])
# un-deciding: turn c, c decides, turn c
q=exact(2,start(2,[blank(2,0),blank(2,1)]),[T(0),('d',0,T(1)),T(0)]); print('un-deciding, exact quantum: c=0 with chance',sum(p for s,p in q.items() if s[0]==0),'layer world',marg(run(Layer(2,start(2,[blank(2,0),blank(2,1)]),4),[T(0),('d',0,T(1)),T(0)]),(0,)))
