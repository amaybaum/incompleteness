# Own rule code from the prose of C/REPORT2.md section 1; plain 0/1 bits. Only layout numbers are taken from both.py.
from itertools import product
MV={'E':(1,0),'W':(-1,0),'N':(0,1),'S':(0,-1)}
SL={'E':'N','N':'E','W':'S','S':'W'}; BS={'E':'S','S':'E','W':'N','N':'W'}
def tick(mov,rest,tag,log):
    new={}
    for (pos,d),c in sorted(mov.items(),key=lambda k:(k[0][0],'NSEW'.index(k[0][1]))):
        t=tag.get(pos)
        if t=='/': d=SL[d]
        elif t=='\\': d=BS[d]
        elif t=='H': c=(c[1],c[0])
        elif t=='M':
            Q=rest[pos]
            if d in'NS': c,rest[pos]=(c[0]^Q[0],c[1]),(Q[0],Q[1]^c[1])
            else: c,rest[pos]=Q,c
        elif t=='D':
            if d in 'ES':
                log.append(rest[pos][0])
                if rest[pos][0]: d='S' if d=='E' else 'E'
            elif d=='W': c,rest[pos]=rest[pos],c   # W is last in the order
        p=(pos[0]+MV[d][0],pos[1]+MV[d][1]); assert (p,d) not in new; new[p,d]=c
    return new
T0={(0,3):'M',(0,0):'M',(7,1):'M',(2,0):'M',(4,3):'D',(1,0):'H',(0,8):'H',(10,8):'H',(7,-5):'H',(-4,3):'\\',(-6,0):'\\',(0,-3):'\\',(4,-3):'/',(7,3):'\\',(10,1):'/'}
BA=dict(X=(-4,9),S=(-6,10),R=(0,13),J=(10,12),A=(7,-7)); s0=-45
TM=dict(record=('J',2),load_R=('X',0),link=('R',16),load_S=('S',18),take_R=('X',18),read=('A',15),take_S=('S',37))
def machine(runs,hid,bath=True,drop=()):
    """hid(i): i-th hidden bit. returns outputs O.q and door log"""
    n=iter(range(10**6)); f=lambda:hid(next(n)); tag=dict(T0); mov={}
    rest={s:(f(),f()) for s in((0,3),(0,0),(7,1),(2,0))}; rest[4,3]=(0,f())
    for l,b in BA.items():
        tag[b]='M'; rest[b]=(f(),f()) if bath else (0,0)
        for t in range(s0+1,38*len(runs)+30): mov[(b[0]-(t-s0),b[1]),'E']=(f(),f()) if bath else (0,0)
    for i,(h,j) in enumerate(runs):
        for k,(l,t) in TM.items():
            if k in drop: continue
            a=t+38*i-s0; x,y,d={'X':(-4,a-1,'S'),'S':(-6,a-6,'S'),'R':(0,a+3,'S'),'J':(10,a-2,'S'),'A':(7,1-a,'N')}[l]
            mov[(x,y),d]=(0,{'record':j,'load_S':h}.get(k,0))
    log=[];out=[];t=s0
    for i in range(len(runs)):
        while t<38*i+42: mov=tick(mov,rest,tag,log); t+=1
        out.append(rest[2,0][0])
    return out,log,next(n)
def check(runs,**k):
    # hidden bit i = bit i+1 of an integer mask, bit 0 = the constant 1; every hidden value is covered at once
    try: o,log,N=machine(runs,lambda i:2<<i,**k)
    except (AssertionError,TypeError): return False
    if any(v not in(0,1) for v in log): return False
    ok=all(v==h for v,(h,j) in zip(o,runs) if j); b=[]
    for v,(h,j) in zip(o,runs):
        if not j:
            v&=~1
            for y in b: v=min(v,v^y)
            ok&=v>0; b.append(v)
    return ok
import sys,random
D=list(product((0,1),repeat=2)); al=list(product(D,repeat=2))
if __name__=='__main__':
    # attack: every cell used by the observer first touches fresh fair surroundings, none of which is caught
    for again in(0,1):
        rows=[]
        for h,Q1,P1,Q2,P2,q3,p3,dq,dp in product((0,1),repeat=9):
            tag={(5,2):'M',(5,0):'/',(2,0):'D'}; rest={(5,2):(Q1,P1),(2,0):(0,dp)}
            mov={((5,3),'S'):(0,h),((3,2),'E'):(Q2,P2),((-5,0),'E'):(0,0),((5,5),'S'):(0,0)}
            if again: tag[-7,0]='\\' ; tag[-7,3]='M'; rest[-7,3]=(q3,p3)
            log=[]
            for _ in range(23 if again else 10): mov=tick(mov,rest,tag,log)
            tr=[pos for (pos,d) in mov if pos[1]<0]; path=int(bool(tr))
            S=[c for (pos,d),c in mov.items() if (d=='N' if again else (d=='W' and pos[0]<2)) ]
            S=S[-1] if not again else [c for (pos,d),c in sorted(mov.items()) if d=='N'][0]
            rows.append((path,h,S))
        n=len(rows)
        print('attack','with second fresh contact' if again else '','path fair:',sum(r[0] for r in rows)*2==n,' path=q of S:',sum(r[0]==r[2][0] for r in rows),'of',n,' p of S=h:',sum(r[1]==r[2][1] for r in rows))
    print('two runs, all hidden values:',sum(check(list(d)) for d in al),'of 16')
    for n in TM: print(' without',n,sum(check(list(d),drop=(n,)) for d in al))
    print(' surroundings known:',sum(check(list(d),bath=False) for d in al))
