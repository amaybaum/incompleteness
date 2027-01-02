from own import *
from collections import Counter
def closure(c0,f,home,cap=4000):
    # all message histories from state c0; f(c,b)->(state,decision). returns verdict
    seen={tuple(c0)};lev=[tuple(c0)];wrong=0;n=0;heal=None
    while lev and len(seen)<cap:
        nx=[];n+=1
        for c in lev:
            for b in(0,1):
                d,o=f(list(c),b);d=tuple(d);wrong+=(o!=b)
                if d not in seen: seen.add(d);nx.append(d)
        lev=nx
    h=len(home)//2
    dead=[c for c in seen if c[h-1]==0 or c[h]==0]
    return seen,wrong,dead,bool(lev),n
f=lambda c,b:(lambda r:(r[0],r[1][3]))(msg(c,b))
def classify(c0):
    seen,wrong,dead,openn,n=closure(c0,f,READY)
    others=seen-{tuple(READY),tuple(c0)}
    return seen,wrong,dead,openn
res=Counter();det={}
for k in range(96):
    for b in(0,1):
        c=READY[:];c[k//16]^=1<<(k%16)
        d,o=f(c,b)
        s=('right' if o==b else 'WRONG')+', '+('back to ready' if d==READY else 'dead' if 0 in d[2:4] else 'other state')
        res[b,s]+=1;det[k,b]=(s,d)
print('one flip in the ready state, one message:');[print(' ',k,v) for k,v in sorted(res.items())]
both=Counter()
for k in range(96): both[tuple(det[k,b][0] for b in(0,1))]+=1
print('by site (message 0 | message 1):');[print('  %3d  %s'%(v,k)) for k,v in both.most_common()]
print('per slice healed under both:',[sum(all(det[16*i+j,b][0]=='right, back to ready' for b in(0,1)) for j in range(16)) for i in range(6)])
print('per slice right+ready, msg0',[sum(det[16*i+j,0][0]=='right, back to ready' for j in range(16)) for i in range(6)],'msg1',[sum(det[16*i+j,1][0]=='right, back to ready' for j in range(16)) for i in range(6)])
# the not-ready-not-dead cases: what do ALL later message sequences do?
fate=Counter()
for (k,b),(s,d) in det.items():
    if 'other' in s:
        seen,wrong,dead,op=classify(d); fate[b,s,'reaches ready' if tuple(READY) in seen else 'never ready','can die' if dead else 'never dies','later wrong answers' if wrong else 'later all right',len(seen),op]+=1
for k,v in sorted(fate.items(),key=str):print('  later:',v,k)
# all damaged starts: full verdict over all sequences
V=Counter()
for k in range(96):
    c=READY[:];c[k//16]^=1<<(k%16);seen,wrong,dead,op=closure(c,f,READY)[:4]
    V['every sequence right' if not wrong else 'some sequence wrong','can die' if dead else 'cannot die',op]+=1
print('over ALL message sequences, 96 flips:',dict(V))
# flips at each moment of the cycle, core sites; and of the drive just written
T=Counter();D=Counter();one=Counter()
for b in(0,1):
    for t in range(5):
        for k in range(96+32):
            c=READY[:];o=[]
            for i,m in enumerate(M[b]):
                L=R=m
                if i==t:
                    if k<96:c[k//16]^=1<<(k%16)
                    elif k<112:L^=1<<(k-96)
                    else:R^=1<<(k-112)
                c=drive(c,L,R);o.append(cube(c[2],c[3]))
            s=('right' if o[3]==b else 'WRONG')+', '+('ready' if c==READY else 'dead' if 0 in c[2:4] else 'other')
            (T if k<96 else D)[b,t+1,s]+=1
for n,X,q in(('core flip before step t',T,96),('drive-mask flip at step t',D,32)):
    print(n,'(of %d)'%q)
    for b in(0,1):
        for t in range(1,6):print('  bit',b,'t',t,{k[2]:v for k,v in sorted(X.items()) if k[:2]==(b,t)})
# pauses: no drive (exterior blank, or residue left alone), then go on
for name in('blank','own residue left'):
    for wait in(1,2,3,5,20):
        s=[0,0x4812 if name!='blank' else 0]+READY+[mir(0x4812) if name!='blank' else 0,0]
        for _ in range(wait):s=step(s)
        c=s[2:-2];_,o0=msg(c,0);_,o1=msg(c,1)
        print('pause',name,wait,'ticks: state ready',c==READY,'central blank',0 in c[2:4],'then answers to 0,1:',o0[3],o1[3])
# message 1 against silence held; one arm late by one tick
for l in(0,1):
    a=M[l][0:]+[0x4812];c=READY;o=[]
    for i in range(6):c=drive(c,(M[l]+[0x4812])[i],([0x4812]+M[l])[i]);o.append(cube(c[2],c[3]))
    print('right arm one tick late, bit',l,o,'ready' if c==READY else 'central blank' if 0 in c[2:4] else hx(c))
