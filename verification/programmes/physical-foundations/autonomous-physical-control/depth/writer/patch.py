"""Check physical square, timing and rank controls. No external dependencies."""
from collections import Counter
from itertools import product

def rank(rows):
    piv={}
    for z in rows:
        while z:
            k=z.bit_length()
            if k in piv:
                z^=piv[k]
            else:
                piv[k]=z
                break
    return len(piv)

def patch(n):
    # E,N,W,S coloured link endpoints at east and north neighbours
    edge=[]
    for i in range(n*n):
        if i%n<n-1:edge.append((i,i+1,0))
        if i//n<n-1:edge.append((i,i+n,1))
    return edge

def between(graph,start,end,excluded):
    seen={start}
    todo=[start]
    while todo:
        v=todo.pop()
        if v==end:return True
        nxt=graph[v]-seen-{excluded}
        seen.update(nxt)
        todo.extend(nxt)
    return False

def cut_test():
    n=3
    edges=patch(n)
    total=Counter()
    for mask in range(1<<len(edges)):
        graph=[set() for _ in range(n*n)]
        ports=[{} for _ in graph]
        incidence=[0]*len(graph)
        for j,(x,y,k) in enumerate(edges):
            if (mask>>j)&1:
                graph[x].add(y)
                graph[y].add(x)
                ports[x][k]=(y,j)
                ports[y][k+2]=(x,j)
                incidence[x]|=1<<j
                incidence[y]|=1<<j
        r=rank(incidence)
        for gaps in product(range(2),repeat=3):
            weights=[sum(gaps[k:])%2 for k in range(4)]
            routes=[sum(1<<j for k,(_,j) in port.items() if weights[k]) for port in ports]
            fail=rank(incidence+routes)>r
            witness=any(weights[k]!=weights[l] and between(graph,a,b,v)
                for v,port in enumerate(ports)
                for k,(a,_) in port.items() for l,(b,_) in port.items() if l>k)
            assert fail==witness
            total[gaps]+=int(fail)
    print("3-by-3 enabled subsets per timing",1<<len(edges))
    print("strict rank gains",sorted(total.items()))

# Four links in cyclic order. SW vertex is 0.
pairs=[(0,1,0),(1,3,1),(2,3,0),(0,2,1)]
def C(q,p,i,j):
    q[j]^=q[i]
    p[i]^=p[j]

def physical(a,h,tails,s,v,mask,gaps):
    q=[a,0,0,0];p=[h,*tails]
    q[0],p[0]=p[0],q[0]
    for i in range(3):C(q,p,i,i+1)
    ell=[1]*4
    r=[1]*4
    m=list(s)
    for k in range(4):
        for j,(i1,i2,k0) in enumerate(pairs):
            if (mask>>j)&1 and k in (k0,k0+2):
                i=i1 if k==k0 else i2
                r[i]^=q[j]
                p[j]^=m[i]
        if k<3:
            for _ in range(gaps[k]):
                ell=[u^w for u,w in zip(ell,r)]
    # Receiver placed only at vertex 0
    record=0
    if ell[0]:
        record^=r[0]
        m[0]^=v
    for i in reversed(range(3)):C(q,p,i,i+1)
    p[0],q[0]=q[0],p[0]
    assert q[1:]==[0,0,0] and p[0]==h
    assert m[0]==(s[0]^(ell[0]&v))
    return a==q[0],record,p[1:]

def controls():
    stats=Counter()
    for mask in range(16):
        for gaps in [(1,1,1),(2,2,2)]:
            count=Counter()
            # all 2*2*8*16*2 = 1024 inputs
            for row in product(range(2),repeat=10):
                a,h=row[:2]
                ok,rec,_=physical(a,h,row[2:5],row[5:9],row[9],mask,gaps)
                count[ok,rec==h]+=1
            if mask==15 or 0<mask<15:
                assert count[True,True]==(1024 if (mask==15 and gaps[0]==1)
                                         else 512 if mask==15 or (gaps[0]==1 and (mask&9)==9)
                                         else 0 if gaps[0]==2 and mask&9 in (1,8)
                                         else 256)
            else:assert count[True,True]==512
            stats[(gaps,count[True,True])]+=1
    print("square, correct rows out of 1024, number of layouts",sorted(stats.items()))
    # reuse all three auxiliary payloads and a new blank, arbitrary next specimen
    n=0
    for z in product(range(2),repeat=17):
        ok,rec,p=physical(*z[:2],z[2:5],z[5:9],z[9],15,(1,1,1))
        ok2,rec2,_=physical(*z[10:12],p,z[12:16],z[16],15,(1,1,1))
        assert ok and rec==z[1] and ok2 and rec2==z[11]
        n+=1
    print("two crossings, shared three auxiliaries, all correct",n)

if __name__=="__main__":
    if not __debug__:raise RuntimeError
    cut_test()
    controls()
