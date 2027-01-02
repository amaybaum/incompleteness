"""Closed field of the source E with endless words, in free coordinates.
Up word = set S of slots (integers >= 2), down word = set R of slots >= 2.  F(n)=#S up to n, G(n)=#R up to n.
Up signal of slot n starts at height -(2n+2F(n)-1), down signal of slot m at 2m+2G(m)-2 (slice 0).  Neighbouring signals are >= 4 apart; every such word occurs."""
import bisect,random
class W:
    def __init__(s,S,R): s.S=sorted(S);s.R=sorted(R)
    def F(s,n): return bisect.bisect_right(s.S,n)
    def G(s,n): return bisect.bisect_right(s.R,n)
    def up(s): return [2*n+2*s.F(n)-1 for n in s.S]
    def dn(s): return [2*n+2*s.G(n)-2 for n in s.R]
def nd(t,h): return divmod(t-(2*h if h<=0 else h+1),3)
def cells(w,t,z):
    """all descriptors of cell (t,z), t>=1: (kind, data..., lit)"""
    o=[]
    for i in range(0,w.F(t)+1):
        for j in range(0,w.G(t)+1):
            for s in(0,1):
                h=z-s+i-j;n,d=nd(t,h);A=n-j;B=n+h-i
                if i!=w.F(A) or j!=w.G(B): continue
                if h<=0 and B<(1 if d==0 else 0): continue
                if h>=1 and A<(-1 if d==2 else 0): continue
                lamp=h==0 or (h<0 and d==1) or (h>0 and d==2)
                if s==0: o.append(('M',h,n,d,i,j,0,lamp)); continue
                sg=d<(2 if h<=0 else 1);U=w.F(A-1)==i-1;D=w.G(B+1)==j+1
                if sg and not U: continue
                if not sg and not(D and(h<=0 or A>=(1 if d==1 else 0))): continue
                o.append(('M',h,n,d,i,j,1,(h==1 or d==(2 if h<=0 else 1)) if U and D else lamp))
    k=t-z
    for m in range(-60,k+3):
        r=k-(2*m+2*w.F(m)-1)
        c=r==0 and w.F(m)==w.F(m-1)+1; e=2*m+4*w.F(m)+r
        if 0<=r and k<2*m+1+2*w.F(m+1) and 2*t<e+c: o.append(('L',m,r,c and 2*t<e))
    k=t+z
    for m in range(-60,k+3):
        r=k-(2*m+2*w.G(m)-2)
        c=r==0 and w.G(m)==w.G(m-1)+1; e=2*m-2+4*w.G(m)+r
        if 0<=r and k<2*m+2*w.G(m+1) and 2*t<e-2*c: o.append(('R',m,r,c))
    return o
def raw(up,dn,Tm,L):
    o=[0]*(2*L+1);n=o[:];o[L]=1;n[L]=n[L+1]=1
    for z in up:o[L-z]^=1;n[L+1-z]^=1
    for z in dn:o[L+z]^=1;n[L+z-1]^=1
    H=[o,n]
    for t in range(Tm):
        o,n=H[-2:];H.append([0]+[o[z]^(n[z-1]+n[z+1]>n[z]) for z in range(1,2*L)]+[0])
    return H
def rndw(r,m):
    p,q=r.choice([(1,1),(.5,.5),(.2,.8),(.8,.2),(.3,0),(0,.3),(.1,.1)])
    return W([n for n in range(2,m) if r.random()<p],[n for n in range(2,m) if r.random()<q])
if __name__=='__main__':
    r=random.Random(4);bad=tot=0
    for k in range(14):
        w=rndw(r,14);Tm=36;L=2*Tm+60;H=raw(w.up(),w.dn(),Tm,L)
        for t in range(1,Tm):
            for z in range(-Tm-6,Tm+7):
                q=cells(w,t,z);tot+=1
                if len(q)!=1 or q[0][-1]!=bool(H[t][L+z]):
                    bad+=1
                    if bad<5: print(t,z,q,H[t][L+z],w.S,w.R)
    print('cells',tot,'bad',bad)
