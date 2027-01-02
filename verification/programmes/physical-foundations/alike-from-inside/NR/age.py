"""The world of ages. Ball = (mark 0..5, age, pointer). Contact (i served by j along t): if both ages are 0 the marks change places (the new mark of i turned by half if the answer is no) and the pointer of j notes the answer;
the age of j goes up by one in any case. With M: ages on a dial 0..M-1. Ages and pointers may be looked at freely at any time."""
from fractions import Fraction as F
from itertools import product
from worldsB2 import cls,even,yes
import sys
def con(s,i,j,t,M=None):
    x,d=s[i],s[j]; l=list(s); m,p=d[0],d[2]
    if d[1]==0 and x[1]==0:
        no=0 if yes(x[0],t) else 1; l[i]=((d[0]+3*no)%6,)+x[1:]; m=x[0]; p^=no
    a=d[1]+1
    l[j]=(m,a%M if M else a,p); return tuple(l)
def back(s,i,j,t):           # the contact run backwards (not an act of this world)
    x,d=s[i],s[j]; l=list(s); m,p=d[0],d[2]
    if d[1]==1 and x[1]==0:
        no=0 if yes(d[0],t) else 1; l[i]=(d[0],)+x[1:]; m=(x[0]+3*no)%6; p^=no
    l[j]=(m,d[1]-1,p); return tuple(l)
see=lambda s:tuple(b[1:] for b in s)
def start(k,hs): return {((x,0,0),)+tuple((y,0,0) for y in ys):w*ww(hs,ys) for x,w in even(k).items() for ys in product(*[sorted(h) for h in hs])}
def ww(hs,ys):
    w=F(1)
    for h,y in zip(hs,ys): w*=h[y]
    return w
def run(mu,plan,M=None):
    """fixed plan with every pointer and age noted after every step; returns chances of the whole protocol of looks"""
    r={}
    for s,w in mu.items():
        h=[]
        for g in plan: s=g(s) if callable(g) else con(s,*g,M); h.append(see(s))
        r[tuple(h)]=r.get(tuple(h),0)+w
    return r
tv=lambda a,b:sum(abs(a.get(k,0)-b.get(k,0)) for k in set(a)|set(b))/2
def best(mu,nu,G,n,M,memo):
    """largest advantage of all adaptive plans of n contacts, free looks after each"""
    if n==0 or mu==nu: return abs(sum(mu.values())-sum(nu.values()))/2
    k=(n,frozenset(mu.items()),frozenset(nu.items()))
    if k in memo: return memo[k]
    r=abs(sum(mu.values())-sum(nu.values()))/2
    for g in G:
        P={}
        for q,m in((0,mu),(1,nu)):
            for s,w in m.items(): z=con(s,*g,M); d=P.setdefault(see(z),({},{}))[q]; d[z]=d.get(z,0)+w
        r=max(r,sum(best(a,b,G,n-1,M,memo) for a,b in P.values()))
    memo[k]=r; return r
if __name__=="__main__":
    say=lambda *a:print(*a,flush=True)
    c=[cls(t) for t in range(3)]
    say("first test, fresh aligned balls: along (0,60),(0,120),(0,0) differ:",[str(sum(w for h,w in run(start(0,[c[0],c[t]]),[(0,1,0),(0,2,t)]).items() if h[-1][1][1]!=h[-1][2][1])) for t in(1,2,0)])
    tot=[F(0)]*4; A=lambda b,t:1 if yes(b[0],t) else -1
    for x,y,e in product(*[range(6)]*3):
        w=c[0].get(x,0)*c[1].get(y,0)*c[0].get(e,0)
        if w:
            s=con(((x,0,0),(y,0,0),(e,0,0)),0,1,1); z=1-2*s[1][2]; q=con(s,2,1,1)
            for n,v in enumerate((A(s[0],0)*z,A(s[0],2)*z,A(q[0],0)*A(q[2],0),A(q[0],2)*A(q[2],0))): tot[n]+=w*v
    say("17/8 experiment:",[str(v) for v in tot],"together",str(tot[0]+tot[1]+tot[2]-tot[3]))
    G=[(i,j,t) for i in range(3) for j in range(3) if i!=j for t in range(3)]; hs=[{1:F(1)},{2:F(1)}]
    say("endless ages, 3 balls, all adaptive plans of up to 4 contacts, free looks: largest difference",best(start(0,hs),start(1,hs),G,4,None,{}))
    for M in(2,3):
        say(f"dial of {M}: one-to-one on all contents:",len({con(s,0,1,1,M) for s in product(product(range(6),range(M),(0,1)),repeat=2)})==(12*M)**2,
            "; largest difference for plans of n contacts:",{n:str(best(start(0,hs),start(1,hs),G,n,M,{})) for n in range(1,M+2)})
    for M in(4,16,64,256):
        pl=[(0,1,1)]*M+[(1,2,2)]
        say(f"dial of {M}: read along 60, look, let the device serve on until its age is 0 again ({M} contacts), read IT along 120: difference",tv(*[run(start(k,[c[1],c[2]]),pl,M) for k in(0,1)]),
            "; one contact less:",tv(*[run(start(k,[c[1],c[2]]),pl[1:],M) for k in(0,1)]))
    b=lambda s:back(s,0,1,1)
    say("endless ages, but an act that runs a contact backwards: read along 60, look, back, read along 120: difference",tv(*[run(start(k,[c[1],c[2]]),[(0,1,1),b,(0,2,2)]) for k in(0,1)]))
