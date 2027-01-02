"""W3 check, < 60 s.  Own program on the raw rounded rule in 3-D: X(t+1) = floor((S+1)/3) - X(t-1) mod 2, S = sum of the six neighbours of X(t).
Independent of lab.py, per.py, ver.py, unk.cpp, which use the law of the wrong cells.  Wrong cells are only used to write down the start and to read the result."""
import itertools, json, os, numpy as np
from math import log2
from collections import Counter
here=os.path.dirname(os.path.abspath(__file__)); good=True
def ok(n,c):
    global good; good&=bool(c); print(("ok   " if c else "FAIL ")+n,flush=True)
def bg(t,sh): x,y=np.indices(sh[1:3]); return ((t//2+x+y)%2).astype(np.uint8)[None,:,:,None]
def nxt(a,b):
    s=sum(np.roll(b,d,i) for i in (1,2) for d in (1,-1)); s[...,1:]+=b[...,:-1]; s[...,:-1]+=b[...,1:]
    return ((s+1)//3+a)%2            # -a = a mod 2
def run(W,T,see,act={}):             # W: wrong cells on slices 0,1 (even numbers of columns, periodic sideways with blank margin)
    a,b=W[0]^bg(0,W[0].shape),W[1]^bg(1,W[1].shape); out=[see(W[0]),see(W[1])]
    for t in range(2,T+1):
        a,b=b,nxt(a,b).astype(np.uint8)
        for f in act.get(t,[]): f(b)
        out.append(see(b^bg(t,b.shape)))
    return np.array(out)
rng=np.random.default_rng(5)
# --- 1. the reader without downward echo (Turn.lean)
d=json.load(open(os.path.join(here,'turn.json'))); A=np.zeros((12,4,4,5),np.uint8)
for t,x,y,z in d['w0']: A[t,x,y,z+2]=1
ok("the picture used in Turn.lean is this device, period 6", (A[:6]==A[6:]).all() and int(open(os.path.join(here,'lit.txt')).read(),16)==sum(1<<(((t*4+x)*4+y)*5+z) for t,x,y,z in np.argwhere(A[:6]).tolist()) and open(os.path.join(here,'lit.txt')).read().strip() in open(os.path.join(here,'Turn.lean')).read())
def turn(words,T,sp=12,more=()):
    L=T+66; W=[np.zeros((len(words),8,8,2*L+1),np.uint8) for _ in (0,1)]
    for t in (0,1):
        for z in range(-L,L+1): W[t][:,2:6,2:6,z+L]=A[(t-max(abs(z)-2,0))%12][:,:,min(max(z,-2),2)+2]
        for j in range(words.shape[1]):
            z=t-3-j*sp
            if z>=-L: W[t][:,4,4,z+L]^=words[:,j]
        for s,x,y,z in more:
            if s==t: W[t][:,2+x,2+y,z+L]^=1
    return W,L
words=np.array(list(itertools.product((0,1),repeat=6)),np.uint8); T=84
W,L=turn(words,T); D=run(W,T,lambda D:D[:,:,:,L-20:L+60].copy())        # height h is index h+20
ok("6-bit words: contact (2,1,0) at tick 12j+4 = not (bit j)", all((D[12*j+4,:,4,3,20]==1-words[:,j]).all() for j in range(6)))
ok("bit j stands above in column (2,0) at height t-12j-5", all(((D[t,:,4,2,15+t-12*j]^D[t,0,4,2,15+t-12*j])==words[:,j]).all() for j in range(6) for t in range(12*j+5,T+1) if t-12*j-5<60))
E=D^D[:,:1]; low=sum(int(E[t][:,:,:,:20].sum())-sum(int(words[:,j].sum()) for j in range(6) if -20<=t-3-12*j<0) for t in range(T+1))
ok("below height 0 nothing but the arriving signals ever depends on the word", low==0)
W2,_=turn(words,T,sp=4); B=run(W2,T,lambda D:D[:,4,3,L].copy()); ok("control: one place every 4 ticks is too dense, some bit is misread", not all((B[4*j+4]==1-words[:,j]).all() for j in range(6)))
# two pasts, same endless later word; random actions later; and one wrong cell ahead
fut=rng.integers(0,2,(1,12)).astype(np.uint8); pair=np.concatenate([np.array([[0,1,1],[1,0,0]],np.uint8),np.repeat(fut,2,0)],1); T=170
W,L=turn(pair,T); sl=lambda D:(D[0,:,:,:L+3]!=D[1,:,:,:L+3]).any(); hits=0
for k in range(12):
    cells=[(int(rng.integers(32,60)),int(rng.integers(0,8)),int(rng.integers(0,8)),int(rng.integers(-4,3))) for _ in range(6)]; act={}
    for t,x,y,z in cells: act.setdefault(t,[]).append(lambda b,x=x,y=y,z=z:b.__setitem__((slice(None),x,y,z+L),b[:,x,y,z+L]^1))
    r=run(W,T,sl,act); hits+=r[36:].any()
ok("two pasts, same later word: 12 sets of 6 random changes near the device after both have gone: difference never seen again below height 3",hits==0)
back=[c for c in ((0,1,0,20),(0,3,0,20),(1,2,1,21),(0,2,1,21),(1,1,0,30)) if run(turn(pair,T,more=[c])[0],T,sl)[60:].any()]
print("     one wrong cell prepared ahead beside the exit brings the difference back for",len(back),"of 5 places tried"); ok("control: with something prepared ahead the past does come back",len(back)>0)
# --- 2. recovery on request: reader, distant AND gate as mirror, two helper signals from above
P=lambda n,z:(z<0 and z+n>=0 and (z+n)%4==0) or (z>0 and z+2<=n and (n-z)%4==2) or (z==0 and n%2==0 and n>=2)
def device(X,rec,h=28,s=2,LL=8,T=132,gate=True,help_=(0,1),mirror2=False):
    c=T+4; Z=2*T+h+14; W=[np.zeros((len(X),10,8,Z),np.uint8) for _ in (0,1)]
    for n in (0,1):
        for h0,f in ((c,lambda x,y:(x,y)),)+(((c+h,lambda x,y:(6-x,6-y)),) if mirror2 else ()):
            if n==0: W[n][(slice(None),)+f(1,1)+(h0,)]^=1
            for z in range(-3,4):
                if P(n,z): W[n][(slice(None),)+f(1,3)+(h0+z,)]^=1
                if P(n,-z): W[n][(slice(None),)+f(2,2)+(h0+z,)]^=1
        if gate:                       # six source cells of record U2, contact (4,3), helper lane (4,4)
            for x,y,z in (((5,3,0),(6,3,1),(6,3,-1)) if n==0 else ((6,3,0),(6,2,-1),(7,3,1))): W[n][:,x,y,c+h+z]^=1
        for j in range(X.shape[1]):
            for v,e in ((1,0),(0,s)):
                z=c+n-2*(1+j*LL+e)
                if z>=0: W[n][:,3,3,z]^=(X[:,j]==v).astype(np.uint8)
        for j in rec:
            for i in help_: W[n][:,4,4,c+2*h+2*(1+j*LL+i*s+j)-n]^=1
    return run(W,T,lambda D:D[:,2,3,c].copy())
X=np.array(list(itertools.product((0,1),repeat=6)),np.uint8)
E_=device(X,[]); fx=lambda R,K:[[t for t in range(len(R)) if (R[t]==X[:,j]).all()] for j in range(K)]
ok("reader alone, 64 words: bit j at the contact at tick 18j+3 and at no other tick",fx(E_,6)==[[18*j+3] for j in range(6)])
for r in (0,1,2):
    F=fx(device(X,[r]),6); print("     bit",r,"asked back: ticks",F)
    ok("bit %d is shown again 64 ticks after its reading, all other bits are read at fixed ticks"%r, F[r]==[18*r+3,18*r+67] and all(len(F[j])==1 for j in range(6) if j!=r) and (r==2 or max(F[5])>18*r+67))
ok("control: mirror without helpers returns nothing",fx(device(X,[],T=112),6)==[[18*j+3] for j in range(6)])
ok("control: helpers without mirror return nothing",fx(device(X,[1],gate=False,T=112),6)==[[18*j+3] for j in range(6)])
ok("control: helpers four ticks late return nothing useful",len(fx(device(X,[1],s=2,help_=(2,3),T=112),6)[1])==1)
# --- 3. two half-mirrors keep one bit going to and fro
one=np.array([[1],[0]],np.uint8); R=device(one,[],h=10,gate=False,mirror2=True,T=260); k=np.nonzero(R[:,0])[0]
print("     contact ticks:",k.tolist()); ok("two readers face to face: the bit is shown again every 2h+4 = 24 ticks",set(np.diff(k)[1:])=={24} and k[1]==25 and set(np.diff(np.nonzero(R[:,1])[0])[1:])=={24})
# --- 4. unknown surroundings: small case against unk.cpp (rho 0.1, T 8, ahead)
n=40000; T=8; Z=2*T+8; c=T+4; W=[np.zeros((2*n,8,8,Z),np.uint8) for _ in (0,1)]
for s in (0,1):
    f=(rng.random((n,5,5,T+1))<.1).astype(np.uint8)
    if s: f[:,2,2,0]=0
    W[s][:n,1:6,1:6,c+1:c+T+2]=f; W[s][n:]=W[s][:n]; W[s][n:,3,3,c+s]^=1
H=run(W,T,lambda D:D[:,3,3,c-1:c+1].copy()); key=[sum(int(H[t,i,(1 if t%2==0 else 0)])<<t for t in range(2,T+1)) for i in range(2*n)]
known=np.mean([key[i]!=key[i+n] for i in range(n)]); C=[Counter(key[:n]),Counter(key[n:])]
info=sum(m/(2*n)*log2(2*m/(m+C[1-w][q])) for w in (0,1) for q,m in C[w].items())
print("     known %.4f, unknown %.4f (unk.cpp: 0.8588, 0.3794)"%(known,info)); ok("same numbers as unk.cpp",abs(known-.8588)<.007 and abs(info-.3794)<.012)
print("all as expected" if good else "FAILED")
