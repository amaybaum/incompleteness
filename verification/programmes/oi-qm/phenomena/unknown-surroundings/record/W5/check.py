"""W5 check, numpy only, < 60 s.  Ends with "all as expected".  The Lean files are compiled by lean.sh (about 5 minutes)."""
import random, numpy as np
from cells import W, cells, raw, rndw
from gate import step, bg, U, ONE, NX, NY, OX, OY
def ok(name,c,*m):
    print('ok  ' if c else 'BAD ',name,*m,flush=True); assert c,name
r=random.Random(9)
# 1 closed field = line rule, every cell has exactly one description
bad=tot=0
for k in range(10):
    w=rndw(r,14);T=34;L=2*T+60;H=raw(w.up(),w.dn(),T,L)
    for t in range(1,T):
        for z in range(-T-6,T+7):
            q=cells(w,t,z);tot+=1;bad+=len(q)!=1 or q[0][-1]!=bool(H[t][L+z])
ok('closed field against the stepped line, 10 pairs of words',bad==0,tot,'cells')
w=W([3,4,7],[2,5]);v=W([3,4,8],[2,5]);T=34;L=2*T+60;H=raw(w.up(),w.dn(),T,L)
ok('control: field of another word does not fit',any(cells(v,t,z)[0][-1]!=bool(H[t][L+z]) for t in range(1,T) for z in range(-T,T)))
# 2 keep and use, raw rule in 3-D, 64 worlds at once, everything outside the rod of 12 columns and beyond |z| > Hr random
def device(Q,nb,T,words,copy=True,src=True,ring=True,seed=1,shift=0):
    rng=np.random.default_rng(seed);Hr=T+6;Z=2*Hr+13;c=Z//2
    m=[sum(words[k][i]<<k for k in range(64)) for i in range(nb)]
    w=[np.zeros((NX,NY,Z),U) for _ in(0,1)]
    def cell(t,y,z,msk):
        if abs(z)<=Hr: w[t][OX,OY+y,c+z]^=U(msk)
    if src: cell(0,0,0,2**64-1);cell(1,0,1,2**64-1);cell(1,1,0,2**64-1)
    for i in range(nb):
        q=4+2*Q*i;p=2*Q+7+2*Q*i+shift
        cell(0,0,q,m[i]);cell(1,0,q-1,m[i])
        if copy: y=(1+shift)%2;cell(0,y,-p,m[i]);cell(1,y,-p+1,m[i])
    X=[]
    for t in(0,1):
        R=rng.integers(0,2**64,(NX,NY,Z),dtype=np.uint64);b=np.where(bg(t,Z),ONE,U(0))^w[t]
        rod=np.zeros((NX,NY,Z),bool);rod[OX-1:OX+2,OY-1:OY+3,c-Hr:c+Hr+1]=True
        if not ring: rod[OX-1,OY,:]=False
        X.append(np.where(rod,b,R))
    out={}
    for t in range(2,T):
        X=[X[1],step(*X)]
        if (t-10)%(3*Q)==0 and t>=10+3*Q:
            j=(t-10)//(3*Q);y=(t+1)%2
            out[j]=int(X[1][OX,OY+y,c+3])^(2**64-1 if (t//2+y)%2 else 0)
    return out
def wrong(o,words): return sum((o[j]>>k&1)!=(words[k][j]&words[k][j-1]) for j in o for k in range(64))
W6=[[k>>i&1 for i in range(6)] for k in range(64)];RW=[[r.randint(0,1) for _ in range(12)] for _ in range(64)]
for Q in(4,5,8):
    o=device(Q,6,3*Q*5+12,W6);ok('keep and use, all 64 words of 6 bits, random outside; Q',wrong(o,W6)==0 and len(o)==5,Q)
o=device(4,12,3*4*11+12,RW);ok('64 random words of 12 bits',wrong(o,RW)==0 and len(o)==11)
ok('control: without the copy from below the answers fail',wrong(device(4,6,72,W6,copy=False),W6)>0)
ok('control: without the source they fail',wrong(device(4,6,72,W6,src=False),W6)>0)
ok('control: copy in the other class fails',wrong(device(4,6,72,W6,shift=1),W6)>0)
ok('control: one ring column random, fails',wrong(device(4,6,72,W6,ring=False),W6)>0)
ok('Q = 3 fails (theorem asks Q >= 4)',wrong(device(3,6,57,W6),W6)>0)
# 3 erasing: equal numbers from both sides.  Near field = lone field; the words are still in the outgoing trains
T=90;L=2*T+60;lone=raw([],[],T,L)[T];near=True;seen={};low={};fun=True
for a in range(1,64):
    for b in range(1,64):
        if bin(a).count('1')!=bin(b).count('1') or (a*b)%3==1: continue
        w=W([2+i for i in range(6) if a>>i&1],[2+i for i in range(6) if b>>i&1]);h=raw(w.up(),w.dn(),T,L)[T]
        near&=h[L-8:L+9]==lone[L-8:L+9];x=tuple(h[L+9:]);y=tuple(h[:L-8])
        fun&=seen.setdefault(a,x)==x and low.setdefault(b,y)==y
ok('erased: field within 8 cells of the source is the lone field',near,)
ok('the train above depends on the up word only, the train below on the down word only; different words give different trains',fun and len(set(seen.values()))==len(seen) and len(set(low.values()))==len(low),len(seen),len(low))
print('all as expected')
