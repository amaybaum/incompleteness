"""Cost of the actual duties, without imposing a twin-start condition.
Source and apparatus must be independently loadable on the fixed graph.
Zero last bias, both records correct. Separate classes of initial laws."""
from device import V,T,X,Y,C,H,J,q,p,cmask,source,rb,basis,red,gram,layout,pull

def sequence(choice):
    adj = layout(choice)
    bare = [q((i-1)%12)^q((i+1)%12) for i in range(12)]+[0]*(V-12)
    def at(i,t): return pull(adj,q(i),t)
    jobs = [at(J,T), at(X,T)^q(0), at(Y,T)^p(0), at(C,T+1)^q(0)^p(0),
            at(H,T+1)^(q(0) if choice&1 else 0)^(p(0) if choice&2 else 0)]
    assert adj[H]&q(J) and not adj[C]&q(J)
    def cost(rows):
        assert all(red(h&cmask,rb)==0 for h in rows)
        b=basis(x&~cmask for x in rows)
        return [len(b),gram(b)//2]
    def advance(rows,g):
        # Propagate rows of the fundamental solution.
        a = []
        for i,x in enumerate(g):
            y=rows[V+i]
            while x:
                u=x&-x
                y^=rows[u.bit_length()-1]
                x^=u
            a.append(y)
        return a+rows[:V]
    size=2*V+24
    record = []
    system=reference=[q(i) for i in range(2*V)]
    required=[]
    lasts=None
    for t in range(size+T+1):
        for i in list(range(12))+list(range(V,V+12)):
            r = system[i]^reference[i]
            if t<=2*V:
                assert not system[i]&q(J)
            assert red(r&cmask,rb)==0
            required.append(r&~cmask)
        required=basis(required)
        if t>=6:
            row=[cost(required+jobs[:1]),cost(required+jobs[:3]),
                 cost(required+jobs[:4]),cost(required+jobs)]
            if row!=lasts:
                record.append([t]+row)
                lasts=row
        system=advance(system,adj)
        reference=advance(reference,bare)
    return dict(choice=choice,last_checked=t,changes=record)

if __name__=='__main__':
    import json
    assert __debug__
    print(json.dumps([sequence(c) for c in range(4)],separators=(',',':')))
