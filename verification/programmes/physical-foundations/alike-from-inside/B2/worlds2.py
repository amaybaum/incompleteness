"""Fates of an unused answer, better devices, stock and renewal, controls."""
from worlds import *
dev=cls(0)
def unread(mu,A):
    r={}
    for o,m in push(mu,A).items():
        for s,p in m.items(): r[s]=r.get(s,0)+p
    return r
def acts(n,l,hold=()): return [read(i,j,t,k,l) for i in range(n) for j in range(n) if i!=j and i not in hold and j not in hold for t in range(3) for k in range(6)]
print("== 3. An unused reading along 60 of a body prepared as even-0, against no reading")
print("   (demon: difference of spreads; inside: best adaptive plan of two readings with two fresh balls)")
for nm,l in(("one-to-one",0),("lossy",1)):
    m=prod(even(0),cls(1)); r=unread(m,read(0,1,1,0,l))
    for what,f in(("body alone",lambda s:(s[0],)),("used device alone",lambda s:(s[1],)),("body and used device",lambda s:s)):
        a,b=marg(m,f),marg(r,f); k=len(next(iter(a)))
        pa=lambda d:{s+t:p*q for s,p in d.items() for t,q in prod(dev,dev).items()}
        print(f" {nm:10s} {what:21s} demon {str(tv(a,b)):5s} inside {adv(pa(a),pa(b),acts(k+2,l),2 if k==1 else 1,{})}",flush=True)
print("== 4. A device prepared more sharply than the law allows (one ball whose mark is known), lossy mark world")
k1=prod(even(0),{0:F(1)},dev); k2=prod(even(1),{0:F(1)},dev)
print(" the ball with known mark used as device: adv between even-0 and even-60",adv(k1,k2,acts(3,1),2,{}))
print(" state of a body pressed by it: yes along 0 and 60 both certain:",yes(0,0),yes(0,1),"- a quantum body can't do that (the two chances add up to at most 1+cos30 = 1.866)")
lean=lambda e:{5:F(1,4)-e,0:H,1:F(1,4)+e}
for e in(F(1,100),F(1,20)):
    c=chance(prod(flat,lean(e),dev),[read(0,1,0,0,1),read(0,2,1,1,1)]); print(f" stock leaning by {e}: 0 then 60 differ {sum(p for h,p in c.items() if h[0]!=h[1])} instead of 1/4")
print("== 5. Which table? Lossy mark world with any stock (q, 1-2q, q)")
for q in(F(0),F(1,8),F(1,4),F(3,8),H):
    st=lambda c:{(c-1)%6:q,c%6:1-2*q,(c+1)%6:q}
    ev=lambda t:mix((H,st(t)),(H,st(t+3))); tr=mix(*[(F(1,3),st(c)) for c in(0,2,4)])
    A=[read(0,1,t,t,1) for t in range(3)]
    a=max(adv(prod(ev(s),st(0)),prod(ev(t),st(0)),A,1,{}) for s in range(3) for t in range(3)); b=max(adv(prod(tr,st(0)),prod(ev(t),st(0)),A,1,{}) for t in range(3))
    print(f" q={q}: 0 to 60 differ {q}, even mixtures tell apart {a}; mixture of thirds (yes along 0, 120, 240) against an even mixture {b}")
print("== 6. Where do fresh marks come from? Two kicks of 30 degrees from two ordinary fair coins")
def press(t):   # coins are ordinary records; s=(mark, c1, c2)
    return lambda s:((),((2*t+(2*s[1]-1)+(2*s[2]-1))//2%6,s[1],s[2]))
m=unread(prod({None:F(1)},{0:H,1:H},{0:H,1:H}),press(0)); print(" spread of the pressed mark, coins unseen:",{x:str(p) for x,p in sorted(marg(m,lambda s:s[0]).items())})
look=lambda s:((s[1],s[2]),s); print(" whoever reads the coins knows the place of the mark in",sum(sum(x.values()) for o,x in push(m,look).items() if len(marg(x,lambda s:s[0]))==1),"of the runs: a sharp device")
print("== 7. Arrow in the body, digit 0..3 in the device (yes if digit < 4cos^2(half the angle)); the body's old arrow is wiped")
def rd(j,t):
    def A(s):
        n=[4,3,1,0,1,3][(s[0]-t)%6]; a=s[j]<n; l=list(s); l[0]=(t if a else t+3)%6; return a,tuple(l)
    return A
arr=lambda t:{(t%6,):H,((t+3)%6,):H}; dig={d:F(1,4) for d in range(4)}
def start(t,*ds): return {s+d:p*q for s,p in arr(t).items() for d,q in prod(*ds).items()}
for n in(1,2,3): print(f" one device, even digit, used again and again, plans of {n} readings: adv",adv(start(0,dig),start(1,dig),[rd(1,t) for t in range(3)],n,{}))
def once(j,t):
    def A(s):
        if s[j] is None: return 'used',s
        o,s2=rd(j,t)(s); l=list(s2); l[j]=None; return o,tuple(l)
    return A
print(" three devices, each used once:",adv(start(0,dig,dig,dig),start(1,dig,dig,dig),[once(j,t) for j in(1,2,3) for t in range(3)],3,{}))
for d in range(4): print(f" digit known to be {d}: adv",adv(start(0,{d:F(1)}),start(1,{d:F(1)}),[rd(1,t) for t in range(3)],1,{}),end=";")
print("\n== 8. Controls")
# reciprocal two-valued matter: body (q,p), meters q=0,p even
half=lambda f:{s:F(1,2) for s in product((0,1),repeat=2) if f(s)}
Z=mix((H,half(lambda s:s[0]==0)),(H,half(lambda s:s[0]==1))); X=mix((H,half(lambda s:s[1]==0)),(H,half(lambda s:s[1]==1)))
print(" reciprocal matter, directions 0 and 90 only: even mixtures are the same spread:",tv(X,Z)==0)
best=max(sum(1 for u in(0,1) if True) and F(sum(p[0]!=p[2] for p in w),len(w)) for w in [[c for c in product((0,1),repeat=3) if (c[0]!=c[1])+(c[1]!=c[2])<=k] for k in(0,1)])
print(" ordinary bits, clean reading, 0/60 and 60/120 differing in 1/4 each: 0/120 differ in at most",F(1,4)+F(1,4),"; quantum 3/4")
def kick(t,d):
    def A(s):
        a=yes(s[0],t); y=(t+d)%6; return a,((y if a else (y+3)%6),)
    return A
# law with chance: kick -1,0,0,1 by the law; states of knowledge reachable from even-t
def lawread(mu,t):
    r={}
    for d,w in((-1,F(1,4)),(0,H),(1,F(1,4))):
        for o,m in push(mu,kick(t,d)).items():
            e=r.setdefault(o,{}); 
            for s,p in m.items(): e[s]=e.get(s,0)+p*w
    return r
same=True
ref=[{(x,):p for x,p in even(t).items()} for t in range(3)]
for t in range(3):
    R=[{o:m for o,m in lawread(z,t).items()} for z in ref]; same&=all(r==R[0] for r in R)
print(" law with its own chance: after one reading the three even mixtures have led to exactly the same records and spreads:",same,"- so all later plans agree; no stock is needed")
