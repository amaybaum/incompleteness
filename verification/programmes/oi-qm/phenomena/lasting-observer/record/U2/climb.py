"""adversarial long words: hill climbing on the smallest distance between two movers of the same direction in one lane.
Also checks the AND answers and ticks for every word tried."""
import random,sys,time
from lanes import expect
def low(x):  # smallest distance between set bits
    g=10**9; last=None
    while x:
        b=(x&-x).bit_length()-1
        if last is not None: g=min(g,b-last)
        last=b; x&=x-1
    return g
def go(A,B,Q,m=2):
    n=len(A); T=m+n*Q+2*n+6; O=T+n*Q+m+8; ao=an=bo=bn=0
    for j in range(n):
        d=m+j*Q
        if A[j]: ao|=1<<(O-d); an|=1<<(O-d+1)
        if B[j]: bo|=1<<(O+d); bn|=1<<(O+d-1)
    c=1<<O; fn=0; fo=0; out=[]; g=10**9
    for s in range(1,T):
        for o,w in ((ao,an),(bo,bn)):
            up=(o<<1)&w&~(o>>1); dn=(o>>1)&w&~(o<<1)
            if s%2==0: g=min(g,low(up),low(dn))
        nf=fo^(((s&1)==0) and (an>>O)&1 and (bn>>O)&1)
        L,R=an<<1,an>>1; x=ao^((L|R) if not fn else ((L|R)&~c)|(L&R&c))
        L,R=bn<<1,bn>>1; y=bo^((L|R) if not fn else ((L|R)&~c)|(L&R&c))
        ao,an,bo,bn=an,x,bn,y; fo,fn=fn,int(nf)
        if fn: out.append(s+1)
    return g,out==expect(A,B,Q,m)
if __name__=='__main__':
    r=random.Random(5); t0=time.time()
    for Q in (4,6,8,10,12,14,16,18,20):
        n=200; ones=[1]*n
        fam=[(ones,ones),([0]*150+[1]*50,)*2,([1]*50+[0]*150,)*2,([1]*50+[0]*100+[1]*50,)*2,([1,0]*100,ones),([1]*100+[0]*100,[0]*100+[1]*100),([1,1,0]*66+[1,1],)*2]
        res=[go(a,b,Q) for a,b in fam]; tried=len(fam); wrong=sum(not x[1] for x in res); g=min(x[0] for x in res)
        # hill climbing, 40-bit words, then 200 bits random
        m=40; A=[r.randint(0,1) for _ in range(m)];B=[r.randint(0,1) for _ in range(m)]; best=go(A,B,Q)[0]
        for _ in range(60):
            a,b=A[:],B[:]
            for _ in range(r.randint(1,4)): w=r.choice((a,b)); w[r.randrange(m)]^=1
            x,ok=go(a,b,Q); tried+=1; wrong+=not ok
            if x<=best: A,B,best=a,b,x
        for _ in range(4):
            p=r.choice((.2,.5,.9)); a=[int(r.random()<p) for _ in range(n)]; b=[int(r.random()<p) for _ in range(n)]
            x,ok=go(a,b,Q); tried+=1; wrong+=not ok; g=min(g,x)
        print('Q',Q,'words tried',tried,'wrong',wrong,'smallest gap',min(g,best),'time %.0f'%(time.time()-t0),flush=True)
