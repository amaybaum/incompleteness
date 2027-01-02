"""U2 check, < 60 s.  Raw rule in 3-D (gatecheck.py), reduced lanes (lanes.py), explicit field of the Lean proof (here)."""
import itertools, random, time, numpy as np
from gatecheck import run, check, Y3
from lanes import fires, expect
t0=time.time(); ok=True
def say(c,*m):
    global ok; ok&=bool(c); print('ok  ' if c else 'BAD ',*m)
r=random.Random(11)
def field(p,q,a,c,n,z,delay=1):
    """S(u,v) of Word.lean at slice n, height z (signals going up); own transcription"""
    if (n+z)%2: return False
    u,v=(n-z)//2,(n+z)//2; N=[0];A=[0]
    for i in range(len(a)): N.append(N[-1]+c[i]*delay); A.append(A[-1]+a[i])
    U=lambda j,k:p+j*q+N[k]
    V=lambda k,j:p+k*q+N[k]+1+A[j]-A[k+1]
    J=len(a)
    for j in range(J):
        for k in range(j+1):
            if a[j] and u==U(j,k) and (k==0 or v>=V(k-1,j)+1) and (k==j or v<=V(k,j)): return True
    for k in range(J):
        if c[k]:
            for j in range(k+1,J+40):   # after the last signal the echo simply runs on: bits 0 are appended
                aj=A[min(j,J)]; Uj=p+j*q+N[k]; Vj=p+k*q+N[k]+1+aj-A[k+1]
                if v==Vj and Uj-q+1<=u<=Uj: return True
    return False
def compare(Q,A,B,t1=2,delay=1):
    sp=dict(Y3,Q=Q,t1=t1); T=t1+Q*len(A)+2*len(A)+6; h,o=run(sp,(A,B),T); C=[x&y for x,y in zip(A,B)]
    L=0
    for n in range(T):
        for z in range(-T,T+1):
            L+= bool(h[n,-2-o[0],1-o[1],z-o[2]])!=field(t1//2,Q//2,A,C,n,z,delay)
            L+= bool(h[n,-1-o[0],2-o[1],z-o[2]])!=field(t1//2,Q//2,B,C,n,-z,delay)
    f=[int(t) for t in np.nonzero(h[:,-1-o[0],1-o[1],-o[2]])[0]]
    return L,f==expect(A,B,Q,t1)
for Q in (4,6,8):
    W=[([1]*5,[1]*5)]+[([r.randint(0,1) for _ in range(5)],[r.randint(0,1) for _ in range(5)]) for _ in range(2)]
    res=[compare(Q,A,B) for A,B in W]; say(all(x==(0,True) for x in res),'raw 3-D: both lanes = explicit field of Word.lean at every cell and slice, AND at 2(p+jq)+2N(j)+1; Q',Q)
say(compare(4,[1]*5,[1]*5,delay=0)[0]>0,'control: the same field without the delay does not fit')
for Q in (4,6,20):
    w=check(dict(Y3,Q=Q),3 if Q==4 else 2,2,14); say(w['verdict']=='ok' and w['words_that_disturb_other_columns']==0,'raw 3-D, all short words + random; Q',Q,'words',w['words'],'smallest gap',w['smallest_gap'])
w=check(dict(Y3,Q=2),2,0); say(w['wrong']>0,'Q = 2 fails, e.g.',w['first_wrong'])
say(check(dict(Y3,marks=Y3['marks'][1:],Q=6),2,0)['verdict']!='ok','control: a source cell removed, the gate fails')
say(check(dict(Y3,t1=25,Q=6),2,0)['verdict']!='ok','control: odd arrival tick, the gate fails')
for Q in (4,6,8,10,12,14,16,18,20):
    bad=0
    for x in range(1024):
        A=[x>>i&1 for i in range(5)];B=[x>>(5+i)&1 for i in range(5)]; f,s=fires(A,B,Q,2); bad+=f!=expect(A,B,Q,2) or not s
    for _ in range(3):
        A=[int(r.random()<.8) for _ in range(200)];B=[int(r.random()<.8) for _ in range(200)]; f,s=fires(A,B,Q,2); bad+=f!=expect(A,B,Q,2) or not s
    say(bad==0,'lanes: all 1024 pairs of 5 bits and 3 pairs of 200 bits right; Q',Q)
# odd Q: only bits 0,2,4.. are read, like a word of period 2Q
good=True
for Q in (3,5,7,9,21):
    for _ in range(100):
        A=[r.randint(0,1) for _ in range(8)];B=[r.randint(0,1) for _ in range(8)]; good&=fires(A,B,Q,2)[0]==[t for t in expect(A[::2],B[::2],2*Q,2)]
say(good,'odd Q: contact shows AND of the even-numbered bits only (period 2Q); odd-numbered bits pass unread')
# Y3's isolation test at Q = 8 : counts words with something else within 6 cells of a meeting; the answers are right all the same
def noniso(A,B,Q):
    T=100;p=1;q=Q//2;C=[x&y for x,y in zip(A,B)];N=0
    for j in range(len(A)):
        if C[j]:
            n=2*(p+j*q+N);N+=1
            for z in range(-6,7):
                if z and (field(p,q,A,C,n,z) or field(p,q,B,C,n,-z)): return True
    return False
for Q in (8,10):
    k=sum(noniso([x>>i&1 for i in range(5)],[x>>(5+i)&1 for i in range(5)],Q) for x in range(1024)); say((k>0)==(Q==8),'pairs of 5 bits with a meeting that is not isolated within 6 cells; Q',Q,':',k)
# one wrong signal in one lane
good=True
for _ in range(200):
    A=[r.randint(0,1) for _ in range(12)];B=[r.randint(0,1) for _ in range(12)];i=r.randrange(12);A2=A[:];A2[i]^=1
    f=fires(A2,B,4,2)[0]; good&=f==expect(A2,B,4,2)
say(good,'one signal added or removed in one lane, Q = 4: only that answer changes, later ones shift by 2 ticks')
print('time %.0f s'%(time.time()-t0)); print('all as expected' if ok else 'FAILED')
