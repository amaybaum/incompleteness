# decisions on both sides by cells that are never turned or added to again: law against state vector; and pictures of one copied digit
import sys, itertools, random, time
import numpy as np
sys.path.insert(0,sys.argv[1])
from law import W
n=5;side=[0,0,0,1,1];rng=random.Random(9)
idx=np.arange(1<<n);bit=lambda c:(idx>>c)&1
def q(psi,o,mask=None):
    if o[0]=='turn':
        a=o[1];f=psi[idx^(1<<a)];r=np.where(bit(a)==0,psi+f,f-psi)/2**.5
    elif o[0]=='shift': r=psi*np.where(bit(o[1]),1j,1)
    else: r=psi[idx^(bit(o[1])<<o[2])]
    return r if mask is None else np.where(mask,r,psi)
def plan(freeze):
    p=[];fro=set();T=0
    for a in rng.sample(range(n),3): p.append((None,('turn',a)));T+=1
    for _ in range(6):
        a,b=rng.sample(range(n),2);p.append((None,('add',a,b)))
        if rng.random()<.4:p.append((None,('shift',rng.randrange(n))))
    dec=[]
    for _ in range(9):
        s=rng.randrange(2);C=[c for c in range(n) if side[c]==s]
        use=[c for c in dec if side[c]==s]
        if rng.random()<.6:
            c=rng.choice(C)
            if c not in dec: dec.append(c)
        elif use: c=rng.choice(use)
        else: c=None
        if freeze and c is not None: fro.add(c)
        t=[v for v in C if v!=c and not(freeze and v in fro)]
        if not t: continue
        k=rng.random();a=rng.choice(t)
        if k<.5 and T<8: o=('turn',a);T+=1
        elif k<.6: o=('shift',a)
        else: o=('add',rng.choice([v for v in C if v not in(a,)and v!=c] or [None]),a)
        if None in o: continue
        p.append((c,o))
    return p,T
def test(p,T):
    psi=np.zeros(1<<n,complex);psi[0]=1
    for c,o in p: psi=q(psi,o,None if c is None else bit(c)==1)
    P=np.abs(psi)**2;D=np.zeros(1<<n)
    for co in itertools.product((0,1),repeat=T):
        w=W(n);k=0
        for c,o in p:
            go=c is None or w.x[c]
            if o[0]=='turn':
                if go: w.turn(o[1],co[k],0)
                k+=1
            elif go:
                w.shift(o[1]) if o[0]=='shift' else w.add(o[1],o[2])
        D[sum(b<<i for i,b in enumerate(w.x))]+=2.**-T
    return np.abs(P-D).max()>1e-9
for fr,lim in((True,9),(False,6)):
    t0=time.process_time();tot=bad=two=0
    while time.process_time()-t0<lim:
        p,T=plan(fr);d={side[c] for c,_ in p if c is not None}
        tot+=1;two+=len(d)==2;bad+=test(p,T)
    print("deciders left alone" if fr else "CONTROL deciders free",": plans",tot,"with decisions on both sides",two,"chances differ in",bad,flush=True)
for m in range(3,9):
    s=frozenset(frozenset((0,j)) for j in range(1,m));S={s};f=[s]
    while f:
        g=f.pop()
        for v in range(m):
            N=[u for u in range(m) if frozenset((u,v)) in g]
            h=g^frozenset(frozenset(e) for e in itertools.combinations(N,2))
            if h not in S:S.add(h);f.append(h)
    print("cells",m,"pictures of one copied digit",len(S),"smallest largest number of links",min(max(sum(v in e for e in g) for v in range(m)) for g in S))
