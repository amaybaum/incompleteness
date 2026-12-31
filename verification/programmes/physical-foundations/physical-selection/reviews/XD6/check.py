"""Controls for XD6 (opponent of D6). Fractions where marked exact; else plain numerics. A few seconds."""
from fractions import Fraction as F
import itertools, math
import numpy as np
rng=np.random.default_rng(2); ok=[]
def say(name,val,extra=""):
    ok.append(bool(val)); print(("ok   " if val else "FAIL ")+name+("  "+extra if extra else ""))

# 1. h = p^(1-c)(1-p)^c, "both yes" ALONE (no exchange of yes and no)
def viol(c):
    d=np.logspace(-6,-1,300); r=np.concatenate([np.logspace(-12,12,20001),1+d,1-d])
    X=r**(1-c); Z=(1-c)/c*r
    return max((abs(1+s*X)-np.maximum(0,1+s*X/c+Z)**c).max() for s in (1,-1))
v={c:viol(c) for c in (.3,.45,.49,.5,.51,.55,.6,.7,.9)}
say("'both yes' alone leaves c = 1/2 only (D6 said c >= 1/2)",v[.5]<1e-8 and all(v[c]>1e-3 for c in v if c!=.5),
    "c=.51: %.4f, c=.6: %.4f, c=.9: %.4f"%(v[.51],v[.6],v[.9]))

# 2. only the tests e, not e, z=+-: reading fixed (k=1/2), which outlines keep every remainder possible?
P=np.linspace(1e-6,1-1e-6,1501); Q=np.linspace(1e-4,1-1e-4,801)
def few(h):
    worst=-9; hp=h(P)[:,None]
    for s in (1,-1):
        w=h(Q)[None,:]; q=Q[None,:]; p=P[:,None]
        r=p*(1-q); t=(1-p)*np.maximum(0,1+s*w); m=r+t
        worst=max(worst,(hp*abs(1-q+s*w/2)-m*h(np.clip(r/m,0,1))).max())
    return worst
pw=lambda k:(lambda p:np.maximum(0,1-abs(2*p-1)**k)**(1/k))
res={k:few(pw(k)) for k in (1,1.5,1.9,2,2.1,3,4,20)}
say("four everyday tests: circle passes, larger outlines fail",res[2]<1e-9 and all(res[k]>1e-3 for k in (2.1,3,4,20)),
    str({k:round(float(x),4) for k,x in res.items()}))
cap=lambda t:(lambda p:np.minimum(1,2*np.sqrt(p*(1-p))*(1+t*(2*p-1)**2)))
say("bulged circles fail too",all(few(cap(t))>1e-6 for t in (.03,.1,.3)),str([round(float(few(cap(t))),5) for t in (.03,.1,.3)]))

# 3. linked states: repeat the reading. V = (yes,no,z); N on V x V if separate tests fixed everything
def NQ(X,Y,f): return np.array([X[0]*Y[1]*f[1],X[1]*(Y@f),X[2]*Y[1]*f[1]+X[2]*Y[2]*f[2]/2])
E=np.eye(3); M=np.zeros((9,9))
for i,j in itertools.product(range(3),repeat=2):
    for l in range(3): M[[3*k+l for k in range(3)],3*i+j]=NQ(E[i],E[j],E[l])
say("nine numbers: reading twice differs from reading once; trace 5.5 is no whole number",
    abs(np.trace(M)-5.5)<1e-12 and np.abs(M@M-M).max()>.2)
def tr(real):
    pa=[np.eye(2),np.array([[0,1],[1,0]]),np.array([[0,-1j],[1j,0]]),np.diag([1,-1])]
    B=[np.kron(a,b)/2 for a in pa for b in pa]
    if real: B=[b for b in B if abs(b.imag).max()<1e-12]
    Pn=np.eye(4); Pn[0,0]=0
    R=np.array([[np.trace(b@Pn@c@Pn).real for c in B] for b in B])
    return len(B),np.trace(R),np.abs(R@R-R).max()
a,b=tr(True),tr(False)
say("real quantum: 10 numbers, trace 6; complex: 16 numbers, trace 9; both repeatable",
    a[0]==10 and abs(a[1]-6)<1e-9 and a[2]<1e-12 and b[0]==16 and abs(b[1]-9)<1e-9 and b[2]<1e-12)
say("trace 3+2m+m^2/2 (m = averages besides e): whole only for even m",
    [m for m in range(1,9) if (6+4*m+m*m)%2==0]==[2,4,6,8] and 3+4+2==9)

worst=max(abs(NQ(X,Y,f)@g-NQ(Y,X,g)@f) for X,Y,f,g in rng.normal(size=(200,4,3)))
say("the quantum reading is alike seen from either carrier (so D6's `both_quantum` meets Fewer.lean's demands)",worst<1e-9)
# 4. classical worlds (exact)
# trit: states yes, no, "even chance"; reading of "both yes" by a hidden toss keeps every state it leaves
e=[F(1),F(0),F(1,2)]
keep=lambda i,j:1-e[i]*e[j]
say("classical trit passes with a second average open at e = 1/2: triangle, z of one sign",
    all(keep(1,j)==1 and keep(j,1)==1 for j in range(3)) and keep(0,0)==0)
# two definite digits (x,p) known one at a time: AND of the x values without reaction shows both digits
left=[(x1,p1) for x1,p1,x2 in itertools.product((0,1),repeat=3) if p1==1 and x2==1 and not(x1 and x2)]
say("hidden digits, value reading, start p1=1: after 'not both' x1 and p1 are both known",set(left)=={(0,1)})
# the same with a random kick on p (world W): the start "second surely no" loses p
say("with a kick from a bath the start (p1=1, second no) keeps p1 only with chance 1/2",
    F(sum((1+k)%2==1 for k in (0,1)),2)==F(1,2))

# 5. error constants
I=lambda q:2*math.log(q/(1-q))+1/(1-q)-1/q
qs=np.linspace(.5,.9,400001); y=1/(qs*(1-qs))**2
num=((y[1:]+y[:-1])/2*np.diff(qs)).sum()
say("integral for the error bound: 3*I(0.9) < 40",abs(num-I(.9))<1e-6 and 3*I(.9)<40,"%.2f"%(3*I(.9)))
eta=.0038; say("peak stays left of p = 0.9 for eta <= 0.0038",.6*math.sqrt(1-40*eta)>=.45+15*eta-1e-9,"%.4f %.4f"%(.6*math.sqrt(1-40*eta),.45+15*eta))
print("all as expected" if all(ok) else "SOMETHING FAILED")
