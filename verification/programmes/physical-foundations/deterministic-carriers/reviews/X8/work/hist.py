# Most general local memory: the offset a carrier adds to its answer is ANY function of its own whole history of labels (F_i(w,p)).
# Pointer = one record bit + kick digit; nothing else passes from carrier to carrier. Linear system over F2.
# way=1: carrier 2's offset may also depend on carrier 1's history (the pointer carries it on).
import itertools,sys
from quarter import mul,comm
class Lin:
    def __init__(s): s.p={}
    def add(s,v,c):
        while v:
            h=v.bit_length()-1
            if h in s.p: w,d=s.p[h]; v^=w;c^=d
            else: s.p[h]=(v,c); return True
        return c==0
def solve(n,T,tests,way=0):
    ix={}; S=Lin(); cnt=0
    def var(k): return 1<<ix.setdefault(k,len(ix))
    def rec(seq,group,C):   # group: label -> (sign, mask of records)
        nonlocal cnt
        if len(seq)==T: return None
        for p in tests:
            hist=[tuple(q[i] for q in seq if q[i]) for i in range(n)]
            c=0
            for i in range(n):
                if p[i]: c^=var((i,hist[i],p[i])+((tuple(q[0] for q in seq),p[0]) if way and i==1 and p[0] else ()))
            t=len(seq); C2=C+[c]
            if p in group:
                s,m=group[p]; v=c
                for j in range(t):
                    if m>>j&1: v^=C[j]
                cnt+=1
                if not S.add(v,s): return seq+(p,)
                g2=group
            else:
                g2={q:x for q,x in group.items() if comm(p,q)}
                for q,(s,m) in list(g2.items()):
                    l,ph=mul((q,2*s),(p,0)); g2[l]=(ph//2,m^(1<<t))
            r=rec(seq+(p,),g2,C2)
            if r: return r
        return None
    r=rec((),{(0,)*n:(0,0)},[])
    return r,cnt,len(ix)
nm=lambda s:[''.join('IXZY'[c] for c in q) for q in s] if s else 'solvable'
if __name__=='__main__':
    all2=[p for p in itertools.product(range(4),repeat=2) if any(p)]
    w2=[p for p in all2 if all(p)]
    for name,t in (('all tests',all2),('joint tests only',w2)):
        for T in (3,4):
            r=solve(2,T,t); print(name,'T',T,nm(r[0]),r[1:],flush=True)
    r=solve(2,4,all2,1); print('one way T 4',nm(r[0]),r[1:])
