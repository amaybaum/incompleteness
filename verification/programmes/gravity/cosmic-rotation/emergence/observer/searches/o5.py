from observer import *
import random
def inject(words,T0s,s=100):
    """external sender adds each pulse at layer ~ -s when it is due; nothing else is touched"""
    z=np.arange(-900-0,80); f=lambda t: dev(z,t); t=min(T0s)-3*s-20
    ev={}
    for T0,o in zip(T0s,words):
        for g in (0,GO if o else GE,GQ): ev.setdefault(T0-3*s+g,[]).append((T0,g))
    a,b=f(t-1),f(t); i=int(np.flatnonzero(z==-4)[0]); j=slice(0,3); got=[]; 
    end=T0s[-1]+1000; idle=[]; m=z>-s-10
    while t<end:
        a,b=step(a,b);t+=1
        # open left end: outgoing pulses are removed far away
        if abs(b[:3]).any(): a[:12]=0;b[:12]=0
        for T0,g in ev.get(t,[]):
            pa,pb=pulse(z,t-1-T0,g),pulse(z,t-T0,g)
            n=np.flatnonzero((pa!=0)|(pb!=0)); assert not a[n[0]-3:n[-1]+4].any() and not b[n[0]-3:n[-1]+4].any()
            a=a+pa;b=b+pb
        for k,T0 in enumerate(T0s):
            if t==T0+430: r0=int(b[i]!=0)
            if t==T0+431: got.append(r0|int(b[i]!=0))
            if t==T0+955: idle.append(np.array_equal(a[m],dev(z,t-1)[m]) and np.array_equal(b[m],dev(z,t)[m]))
    return got==list(words),all(idle),len(idle)
if __name__=="__main__":
    random.seed(4)
    for _ in range(6):
        n=6; T=[random.randint(0,11)]
        for k in range(n-1): T.append(T[-1]+1260+random.randint(0,60))
        w=[random.randint(0,1) for _ in range(n)]; print(w,[x%4 for x in T],inject(w,T))
