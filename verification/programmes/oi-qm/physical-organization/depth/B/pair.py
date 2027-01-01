"""Independent exact-cone direct reference. No sparse or displacement updates."""
from itertools import product
from collections import Counter

A=(0,0,0)
B=(0,0,2)
L=(0,0,1)
Q=tuple(product((0,1),repeat=3))

def around(v):
    x,y,z=v
    return ((x-1,y,z),(x+1,y,z),(x,y-1,z),(x,y+1,z),(x,y,z-1),(x,y,z+1))
def hull(goal,h):
    d={goal:around(goal)}
    out=[d]
    for i in range(h):
        d={**d,**{w:around(w) for nodes in d.values() for w in nodes}}
        out.append(d)
    return out
domains=hull(B,7)
def run(h,u,v,fix=None):
    x,y,j=u
    a,b,k=v
    # Literal representatives, including 7 in the independently chosen command cell.
    past=dict.fromkeys(domains[7],3)
    past[(0,0,-4)]=5
    past[(-2,0,0)]=3+x
    past[(0,-2,0)]=3+y
    past[(0,-2,-2) if j else (-2,0,-2)]=0
    past[(-1,-2,-1)]=past[(-2,-1,-1)]=2
    past[(-2,0,2)]=3-a
    past[(0,-2,2)]=3-b
    past[(1,-3,2) if k else (-3,1,2)]=7
    now=dict.fromkeys(domains[7],3)
    now[(0,0,-1)]=3+h
    now[(0,1,-2)]=now[(1,0,-2)]=2
    trace=[]
    for t in range(7):
        nxt={site:((sum(now[w] for w in nb)+1)//3-past[site])%8
             for site,nb in domains[6-t].items()}
        trace.append(nxt.copy())
        if t==4 and fix is not None:
            nxt[A]=3+fix
        past,now=now,nxt
    return trace

def main():
    for fix in [None,0,1]:
        count=Counter()
        for h,u,v in product((0,1),Q,Q):
            trace=run(h,u,v,fix)
            first=u[u[2]]
            selected=v[v[2]]
            bits=(first if fix is None else fix,selected)
            ans=trace[6][B]
            assert trace[4][A]==3+first
            assert ans==3+bits[0]*bits[1]
            entry=(trace[4][B],tuple(trace[5][s] for s in around(B)))
            count[(bits,ans,entry)]+=1
        print('link',fix,'total',sum(count.values()),'distinct',len(count))
        for e,c in sorted(count.items()): print(c,e)
if __name__=='__main__':
    main()
