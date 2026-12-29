# linked pair A-C (xx even, pp even); B holds C, D, E. "C decides whether D is added to E": E ^= x_C*x_D.
# state = list of (chance, link?, xC or None, xA or None, notes...). Exact, all branches.
from fractions import Fraction as F
from collections import defaultdict
h=F(1,2)
def askA_x(S):
    O=defaultdict(F)
    for (lk,xc,hid,E),p in S.items():
        if lk:
            if hid is None:
                for v in(0,1): O[(0,v,None,E)]+=p*h
            else: O[(0,hid,hid,E)]+=p
        else: O[(lk,xc,hid,E)]+=p
    return O
def askA_p(S): # x of C becomes undetermined; hidden value drawn anew if the world has one
    O=defaultdict(F)
    for (lk,xc,hid,E),p in S.items():
        if not lk: O[(lk,xc,hid,E)]+=p   # link already cut: nothing to change
        elif hid is None: O[(0,None,None,E)]+=p
        else:
            for v in(0,1): O[(0,None,v,E)]+=p*h
    return O
def decide(S,rule,slot,D=1):
    O=defaultdict(F)
    for (lk,xc,hid,E),p in S.items():
        E=list(E)
        def put(v,lk,xc,q):
            e=E[:]; e[slot]^=v&D; O[(lk,xc,hid,tuple(e))]+=q
        if rule=='hidden': put(hid,lk,xc,p)
        elif xc is not None: put(xc,lk,xc,p)
        elif rule=='no': put(0,lk,xc,p)
        elif rule=='draw':
            for v in(0,1): put(v,0,v,p*h)
    return O
def table(S):
    T=defaultdict(F)
    for (lk,xc,hid,E),p in S.items(): T[E]+=p
    return T
def dist(S,T): 
    a,b=table(S),table(T); return sum(abs(a[k]-b[k]) for k in set(a)|set(b))/2  # total difference of chances
for rule in('no','draw','hidden'):
    st={(1,None,None,(0,0)):F(1)} if rule!='hidden' else {(1,None,0,(0,0)):h,(1,None,1,(0,0)):h}
    once=dist(decide(st,rule,0),decide(askA_x(st),rule,0))
    m=decide(st,rule,0)
    w=decide(m,rule,1)
    s=max(dist(w,decide(g(m),rule,1)) for g in(askA_x,askA_p))
    tw=decide(decide(st,rule,0),rule,0)
    ctrl=max(dist(decide(st,rule,0,0),decide(g(st),rule,0,0)) for g in(askA_x,askA_p))
    print(rule,': signal, one decision',once,'; decide, far act, decide',s,'; link left after deciding twice',sum(p for k,p in tw.items() if k[0]),'; CONTROL D=0:',ctrl)
# exact quantum amplitudes: basis A C D E1 E2, reference
import cmath
def q(plan):
    V={(0,0,0,0):2**-.5,(1,1,0,0):2**-.5}; probs=None
    B=[(1.0,V)]
    for s in plan:
        N=[]
        for p,V in B:
            if s in(0,1):
                W={}
                for (a,c,*e),v in V.items(): e[s]^=c; W[(a,c,*e)]=v
                N.append((p,W))
            else:
                W=V
                if s=='p':
                    W=defaultdict(float)
                    for (a,c,*e),v in V.items():
                        for b in(0,1): W[(b,c,*e)]+=v*2**-.5*(-1)**(a*b)
                for o in(0,1):
                    X={k:v for k,v in W.items() if k[0]==o}; n=sum(v*v for v in X.values())
                    if n>1e-12: N.append((p*n,{k:v/n**.5 for k,v in X.items()}))
        B=N
    T=defaultdict(float)
    for p,V in B:
        for (a,c,*e),v in V.items(): T[tuple(e)]+=p*v*v
    return {k:round(v,6) for k,v in sorted(T.items()) if v>1e-9}
print('quantum reference: quiet',q([0,1]),' far x',q([0,'x',1]),' far p',q([0,'p',1]))
