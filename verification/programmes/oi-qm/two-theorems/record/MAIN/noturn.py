# 16 sign choices of the contact (pattern pi), three alike cells, contacts in all six directions, NO turn.
# Stabiliser-like bookkeeping: table = dict word->sign. Asks: is a chance ever negative (all product questions)?
import itertools
I,X,P,Y=0,1,2,3
pi={(0,0):(0,0),(1,0):(1,0),(0,2):(0,2),(1,2):(1,2),(0,1):(1,1),(1,1):(0,1),(2,0):(2,2),(2,2):(2,0),(3,0):(3,2),(3,2):(3,0),(0,3):(1,3),(1,3):(0,3),(3,1):(2,3),(2,3):(3,1),(2,1):(3,3),(3,3):(2,1)}
def signs(e,f,u,v):
    s={r:1 for r in pi}
    s[(3,0)]=s[(3,2)]=e; s[(0,3)]=s[(1,3)]=f; s[(3,1)]=s[(2,3)]=v; s[(2,1)]=s[(3,3)]=u
    return s
words=list(itertools.product(range(4),repeat=3))
def act(t,i,j,s):
    out={}
    for w in words:
        a,b=pi[(w[i],w[j])]; o=list(w); o[i]=a; o[j]=b; o=tuple(o)
        if o in t: out[w]=t[o]*s[(w[i],w[j])]
    return out
qs=list(itertools.product((1,2,3),repeat=3))
def neg(t):
    m=0
    for q in qs:
        subs=[(S,t.get(tuple(q[k] if S>>k&1 else 0 for k in range(3)),0)) for S in range(8)]
        for a in itertools.product((1,-1),repeat=3):
            c=sum(v*(a[0] if S&1 else 1)*(a[1] if S&2 else 1)*(a[2] if S&4 else 1) for S,v in subs if v)
            m=min(m,c)
    return m
for e,f,u,v in itertools.product((1,-1),repeat=4):
    s=signs(e,f,u,v); seen=set(); st=[]; bad=0
    for q in itertools.product((1,2,3),repeat=3):
        t={tuple(q[k] if S>>k&1 else 0 for k in range(3)):1 for S in range(8)}
        st.append((t,0)); seen.add(frozenset(t.items()))
    while st and not bad:
        t,d=st.pop()
        if neg(t)<0: bad=d+1; break
        for i,j in itertools.permutations(range(3),2):
            n=act(t,i,j,s); k=frozenset(n.items())
            if k not in seen: seen.add(k); st.append((n,d+1))
    print('e',e,"e'",f,'u',u,'v',v,'fails' if bad else 'PASSES all, tables:',len(seen))
