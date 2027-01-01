"""First-reply comparison with both global and local stock equality, all supports in active cone."""
from cone import *
placements = {G:(0,-4,0),F:(0,-5,0),L:(0,0,-5)}
for kind in ['sensor','relocate']:
    results=[]
    for e,b in product((0,1),repeat=2):
        init=[(t,placements.get(z,z),d) for t,z,d in initial(kind,e,b,0) if d]
        assert all((sum(z)+t)%2==0 and sum(map(abs,z)) < (5 if t==-4 else 6) for t,z,d in init)
        raw=state(16,-4,init,[],[])
        rec,z=raw(-2,S),raw(-1,Z)
        assert rec==(4-e if kind=='sensor' else 3+b)
        assert z==(4 if kind=='sensor' else 3+b+e)
        row=[0,0]
        for d in choice:
            f=state(16,-4,init,list(ask([d])),[])
            row[d[-1]]+=hit(f,0,d)
        assert row==[4 if kind=='sensor' else (2,4,3)[e+b]]*2
        results.append([e,b,rec,z,*row])
    print(kind,'[E,b,S,Z,hits /4]',results)
