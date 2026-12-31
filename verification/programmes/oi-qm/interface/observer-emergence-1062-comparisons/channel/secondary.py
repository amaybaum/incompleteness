"""Python 3.9+; run without -O. Exhaustive recurrence certificate for 3 by 4 channel."""
from itertools import product
from collections import Counter, defaultdict
import sys
sys.setrecursionlimit(100000)
assert __debug__

# Slice encoding by corners of squares.
D = [(33<<k,18<<k) for k in (0,1,2,4,5,6)]
def expand(m):
    out = 0
    for j,(a,b) in enumerate(D):
        if m>>j&1: out ^= a|b
    return out
def fire(a,b):
    return sum(1<<j for j,(p,q) in enumerate(D)
               if (a&p==p and b&q==q) or (a&q==q and b&p==p))
U=range(64)
F=[[fire(expand(a),expand(b)) for b in U] for a in U]
def edges(v): return tuple(F[a][b] for a,b in zip(v,v[1:]))
def sums(seq): return tuple(a^b for a,b in zip(seq,seq[1:]))
def nxt(q): return sums(edges(q))

# Tarjan's algorithm, retaining components having a cycle.
def components(g):
    low={}; stack=[]; active=set(); visit={}; group={}
    def dfs(i):
        visit[i]=low[i]=len(visit)
        stack.append(i); active.add(i)
        for j in g.get(i,()):
            if j not in visit:
                dfs(j)
                low[i]=min(low[i],low[j])
            elif j in active:
                low[i]=min(low[i],visit[j])
        if low[i]==visit[i]:
            parts=[]
            while True:
                j=stack.pop(); parts.append(j); active.remove(j)
                if i==j: break
            if len(parts)>1 or i in g.get(i,()):
                representative=min(parts)
                for j in parts: group[j]=representative
    for i in g:
        if i not in visit: dfs(i)
    return group

# Given allowed words of length k+1, obtain a necessary recurrent
# condition on words of length k+2 by pruning windows of length k.
def refine(words):
    while True:
        front=defaultdict(list)
        for u in words: front[u[1:]].append(u[0])
        graph=defaultdict(set)
        for u in words:
            for a in front[u[:-1]]:
                q=(a,)+u
                graph[u[:-1]].add(nxt(q))
        groups=components(graph)
        clean=set()
        for u in words:
            for a in front[u[:-1]]:
                q=(a,)+u
                if u[:-1] in groups and groups[u[:-1]]==groups.get(nxt(q)):
                    clean.add(q)
        new={q[:-1] for q in clean}&{q[1:] for q in clean}
        if new==words:
            print('Window size',len(u)-1,'cycle vertices',len(groups),'retained words',len(clean))
            return groups,clean
        words=new

words=set(product(U,repeat=2))
for k in range(1,5):
    groups,words=refine(words)
    if k==1:
        kind={x:min(y for y in U if groups.get((y,))==g) for (x,),g in groups.items()}
    if k==3: short_words=words

# SCC edge graph from 4-letter windows
blocks=defaultdict(set)
for w,g in groups.items(): blocks[g].add(w)
graph=defaultdict(set)
for q in words: graph[q[1:-1]].add(nxt(q))
special=[]; exceptions=[]
for g,V in blocks.items():
    for v in V:
        reach={v}
        for _ in range(12):
            reach={z for w in reach for z in graph[w]}
        if any(z[1:3]!=v[1:3] for z in reach):
            special.append(g)
            break
print("Exceptional SCC sizes", sorted(len(blocks[g]) for g in special))
L={10,11,17,19,25,26}
R={20,22,34,38,50,52}
for g in special:
    V=blocks[g]
    symbols={x for w in V for x in w}
    if symbols<=L or symbols<=R:continue
    assert symbols.isdisjoint(L|R)
    assert all(len(graph[w])==1 for w in V)
    assert len(V)==8
    v=g
    tr=[]
    for t in range(8):
        assert v not in tr
        tr.append(v)
        v=next(iter(graph[v]))
    assert v==g
    for j in range(4): assert any(w[j]!=v[j] for w,v in zip(tr,tr[4:]+tr[:4]))
    exceptions.append(V)
print('period-8 exception count',len(exceptions))
assert len(exceptions)==2 and len(special)==6
print("PASS")
