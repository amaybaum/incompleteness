# full 3-D error law on the stripes (d-field), sparse: d_new = d_old xor (n>k or k>=n+3)
from collections import Counter
def step3(P,C):
    n=Counter();k=Counter()
    for x,y,z in C:
        n[x,y,z+1]+=1;n[x,y,z-1]+=1
        for a,b in((1,0),(-1,0),(0,1),(0,-1)): k[x+a,y+b,z]+=1
    N=set(P)
    for c in set(n)|set(k):
        if n[c]>k[c] or k[c]>=n[c]+3: N^={c}
    return C,N
def mv(col,z,s): return (*col,z-s),(*col,z)
def go(movers,T,err=()):
    P=set();C=set()
    for m in movers: a,b=mv(*m);P^={a};C^={b}
    for s,c in err: (C if s else P).symmetric_difference_update({c})
    for t in range(T): P,C=step3(P,C)
    return P,C
def clean(P,C):
    "free movers list if every cell is a free mover with no interplay, else None"
    R=[(c[0],c[1],c[2]) for c in C if (c[0],c[1],c[2]-1) in P];L=[c for c in C if (c[0],c[1],c[2]+1) in P]
    return R,L,len(P),len(C)
if __name__=='__main__':
    S=[(1,0),(-1,0),(0,1),(0,-1)]
    for dirs in ('RRR','RRL','RRRR','RRRL','RRLL'):
        for T in(20,40,80):
            P,C=go([(S[i],(-10 if d=='R' else 10),(1 if d=='R' else -1)) for i,d in enumerate(dirs)],T)
            print(dirs,T,len(P),len(C),Counter(c[:2] for c in C))
