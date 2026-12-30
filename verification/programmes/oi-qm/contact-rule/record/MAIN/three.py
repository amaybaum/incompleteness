# Three alike cells: the same contact between every ordered pair, turns everywhere. Which of the eight exchangeable contacts survive?
import itertools
E="1xpy"; Lab=[l for l in itertools.product(range(4),repeat=3) if any(l)]
def contact(a,b,c):   # 1y -> a xy ; px -> b yy ; py -> c yx ; the rest follows from being its own inverse and exchange symmetric
    m={(1,0):((1,0),1),(0,1):((1,1),1),(1,1):((0,1),1),(0,2):((0,2),1),(2,0):((2,2),1),(2,2):((2,0),1),(1,2):((1,2),1),(0,0):((0,0),1)}
    def two(u,v,s): m[u]=(v,s); m[v]=(u,s)
    two((0,3),(1,3),a); two((3,0),(3,2),a); two((2,1),(3,3),b); two((2,3),(3,1),c); return m
def on(m,i,j):
    f={}
    for l in Lab:
        (u,v),s=m[(l[i],l[j])]; n=list(l); n[i],n[j]=u,v; f[l]=(tuple(n),s)
    return f
def turn(i,ey):
    f={}
    for l in Lab:
        n=list(l); n[i]={0:0,1:2,2:1,3:3}[l[i]]; f[l]=(tuple(n),ey if l[i]==3 else 1)
    return f
subs=[s for s in itertools.product((0,1),repeat=3) if any(s)]
def good(st):
    d=dict(st)
    for q in itertools.product((1,2,3),repeat=3):
        v=[d.get(tuple(q[i]*s[i] for i in range(3)),0) for s in subs]
        for e in itertools.product((1,-1),repeat=3):
            if 1+sum(w*(e[0] if s[0] else 1)*(e[1] if s[1] else 1)*(e[2] if s[2] else 1) for w,s in zip(v,subs))<0: return False
    return True
for a,b,c,ey in itertools.product((1,-1),repeat=4):
    g=[on(contact(a,b,c),i,j) for i,j in itertools.permutations(range(3),2)]+[turn(i,ey) for i in range(3)]
    start=[frozenset((tuple(k if s else 0 for k,s in zip(ks,sb)),1) for sb in subs) for ks in itertools.product((1,2,3),repeat=3)]
    # signs of the start follow from the yes/no symmetry of x and p here: only the + representatives are used, all words are applied
    seen=set(start); todo=list(start); ok=True
    while todo and ok:
        st=todo.pop()
        for f in g:
            n=frozenset((f[l][0],f[l][1]*v) for l,v in st)
            if n not in seen:
                if not good(n): ok=False; break
                seen.add(n); todo.append(n)
    print("1y->%+dxy px->%+dyy py->%+dyx turn y %+d:"%(a,b,c,ey), "allowed, states found %d"%len(seen) if ok else "negative chance after %d states"%len(seen),flush=True)
