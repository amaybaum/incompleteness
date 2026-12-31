# repeated AND of two unknown streams meeting at an eternal source.  bit 1 = two movers, the second one 4m-2 cells behind
from ca import *
import itertools,random
S2=([(0,1,1)],[(1,0,0),(1,2,2)])
def run(A,Cc,Q,gap,z0,w0,single=False):
    a,b=set(S2[0]),set(S2[1])
    for j,(x,w) in enumerate(zip(A,Cc)):
        for k in ((0,) if single else (0,gap)):
            if x:b.add((2,3,z0-Q*j-k));a.add((2,3,z0-1-Q*j-k))
            if w:b.add((1,4,w0+Q*j+k));a.add((1,4,w0+1+Q*j+k))
    T=-z0+Q*len(A)+4*len(A)+40;F=[]
    for t in range(1,T):
        F+= [(t,r[2]) for r in b if r[:2]==(1,3)]
        a,b=b,step(a,b)
    ua,ub=set(S2[0]),set(S2[1])
    for t in range(1,T):ua,ub=ub,step(ua,ub)
    d={r for r in b^ub if r[:2] not in((2,3),(1,4))}
    return F,d,T
if __name__=='__main__':
    # find alignment for one use: exactly one firing at (1,3,1)
    good=[]
    for z0 in range(-30,-22):
      for w0 in range(24,36):
        if (z0+5+1)%2 or (w0+5+1)%2: continue
        F,d,T=run([1],[1],0,0,z0,w0,True)
        if len(F)==1 and not d: good.append((z0,w0,F))
    print(good)
    z0,w0,_=good[0]
    for gap in (6,10,14):
      for Q in (24,32):
        ok=0;tot=0;why=None
        for s in range(20):
            rnd=random.Random(s);A=[rnd.randint(0,1) for _ in range(16)];C=[rnd.randint(0,1) for _ in range(16)]
            F,d,T=run(A,C,Q,gap,z0,w0);n=sum(x&y for x,y in zip(A,C))
            exp=[];dl=0
            t0=good[0][2][0][0]
            for j,(x,y) in enumerate(zip(A,C)):
                if x&y: exp+=[t0+Q*j+dl,t0+Q*j+dl+gap+2];dl+=4
            g=([t for t,z in F]==exp) and not d; ok+=g;tot+=1
            if not g and not why: why=(A,C,F[:6],exp[:6],len(d))
        print('gap',gap,'Q',Q,ok,'of',tot,why)
