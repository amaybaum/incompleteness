# fully known devices, reversible law. world=(a,b,m,tape,r); U: a->m, b->tape, old m->a, incoming cell->b. copy: r^=m
from collections import deque
def run(L,ring,depth):
    def U(s):
        a,b,m,t,r=s
        if ring: return (m,t[-1],a,(b,)+t[:-1],r)
        return (m,0,a,t+(b,),r)            # incoming cells all 0, outgoing never returns
    ops=[lambda s:(s[1],s[0])+s[2:], lambda s:(1-s[0],)+s[1:], U, lambda s:s[:4]+(s[4]^s[2],)]
    st=tuple((a,b,0,(0,)*(L if ring else 0),0) for a in(0,1) for b in(0,1))
    seen={st};Q=deque([(st,0)]);res=set()
    while Q:
        s,d=Q.popleft(); rec=[(x[2],x[4]) for x in s]
        g=lambda ch: sum(abs(sum(c for c,v in zip(ch,rec) if v==u)) for u in set(rec))/4
        res.add((g((1,1,-1,-1)),g((1,-1,1,-1)),g((1,-1,-1,1))))
        if d<depth:
            for o in ops:
                n=tuple(o(x) for x in s)
                if n not in seen: seen.add(n);Q.append((n,d+1))
    return len(seen),sorted(res)
print("infinite tape (a,b,c):",run(0,False,9)); print("closed ring of 2 cells:",run(2,True,12))
