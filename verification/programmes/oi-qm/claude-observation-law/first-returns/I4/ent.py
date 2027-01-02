# exact enumeration of entropies: T uniform, supply uniform on a set; F arbitrary function of current slice
import itertools, math, sys
from collections import Counter
def H(C,N): return math.log2(N)-sum(v*math.log2(v) for v in C.values())/N
def run(F,q,n,T,sup,ts,Rs,tag):
    # sup: dict cell-> (p choices, c choices)
    ch=[]
    for i in range(n): ch.append(range(q) if i in T else sup[i][0])
    for i in range(n): ch.append(range(q) if i in T else sup[i][1])
    st=[(z[:n],z[n:]) for z in itertools.product(*ch)]
    lab=[tuple(z[0][i] for i in T)+tuple(z[1][i] for i in T) for z in st]
    N=len(st); HT=2*len(T)*math.log2(q); tm=max(ts); out=[]
    for t in range(tm+1):
        if t in ts:
            for R in Rs:
                def I(X):
                    y=[tuple(z[0][i] for i in X)+tuple(z[1][i] for i in X) for z in st]
                    return HT+H(Counter(y),N)-H(Counter(zip(lab,y)),N)
                a=I(R); b=I([i for i in range(n) if i not in R]); out.append(((a+b-HT)/math.log2(q),t,R,a/math.log2(q),b/math.log2(q)))
        st=[(c,tuple((f-x)%q for f,x in zip(F(c),p))) for p,c in st]
    e=[o[0] for o in out]
    print(tag,'states',N,'min excess %.6f max %.6f (units log q)'%(min(e),max(e)),'argmax t,R,I(R),I(Rc):',max(out)[1:]); return out
def ringF(L,al,q,nb): return lambda c: tuple(al*sum(c[j] for j in nb[i])%q for i in range(L))
