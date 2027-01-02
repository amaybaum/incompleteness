"""Exact reduced lanes (big integers) of the Y3 gate, own program.  Bit position O+z = height z."""
import random, itertools, sys
def fires(A,B,Q,m,extra=0):
    """returns (list of slices with contact wrong, shield ok). A,B lists of bits; bit j would reach height 0 at slice m+jQ"""
    n=len(A); T=m+n*Q+2*n+6; O=T+n*Q+m+8; ao=an=bo=bn=0
    for j in range(n):
        d=m+j*Q
        if A[j]: ao|=1<<(O-d); an|=1<<(O-d+1)
        if B[j]: bo|=1<<(O+d); bn|=1<<(O+d-1)
    c=1<<O; fo=fn=0; out=[]; sh=True
    for s in range(1,T):              # an = slice s
        if fn:
            w=(an|bn)>>(O-1)
            if (w&5)!=5: sh=False
        nf=fo^(((s&1)==0) and (an>>O)&1 and (bn>>O)&1)
        L,R=an<<1,an>>1; x=ao^((L|R) if not fn else ((L|R)&~c)|(L&R&c))
        L,R=bn<<1,bn>>1; y=bo^((L|R) if not fn else ((L|R)&~c)|(L&R&c))
        ao,an,bo,bn=an,x,bn,y; fo,fn=fn,int(nf)
        if fn: out.append(s+1)
    return out,sh
def expect(A,B,Q,m):
    N=0;e=[]
    for j,(p,q) in enumerate(zip(A,B)):
        if p&q: e.append(m+j*Q+2*N+1);N+=1
    return e
if __name__=='__main__':
    r=random.Random(3)
    for Q in range(2,25):
        res=[]
        for n in (2,3,4,5):
            bad=badsh=0
            for A in itertools.product((0,1),repeat=n):
                for B in itertools.product((0,1),repeat=n):
                    f,s=fires(A,B,Q,2); bad+=f!=expect(A,B,Q,2) ; badsh+=not s
            res.append((n,bad,badsh))
        lb=0
        for k in range(10):
            p=r.choice([.1,.5,.9,1]);A=[int(r.random()<p) for _ in range(200)];B=[int(r.random()<p) for _ in range(200)]
            f,s=fires(A,B,Q,2); lb+=(f!=expect(A,B,Q,2) or not s)
        print('Q',Q,'(bits,wrong,shield broken)',res,'| 200-bit wrong',lb,'/10',flush=True)
