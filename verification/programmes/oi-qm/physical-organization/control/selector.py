"""Exact sparse evolution on Z^3, deviations from 3. No reflecting or periodic boundary."""
from itertools import product
from collections import defaultdict,Counter
import json
O=(0,0,0)
a,b,c=(-1,0,0),(0,-1,0),(0,0,-1)
def plus(v,w): return tuple(x+y for x,y in zip(v,w))
def times(i,v): return tuple(i*x for x in v)
dirs=[times(i,v) for v in (a,b,c) for i in [1,-1]]
P=times(2,c)
g,h1=plus(a,c),plus(b,c)
def mod(d): return (d+3)%8-3
def advance(old,cur):
    s=defaultdict(int)
    for (x,y,z),d in cur.items():
        if not d: continue
        s[x+1,y,z]+=d; s[x-1,y,z]+=d
        s[x,y+1,z]+=d; s[x,y-1,z]+=d
        s[x,y,z+1]+=d; s[x,y,z-1]+=d
    out={}
    for v in old.keys()|s.keys():
        d=mod((s[v]+1)//3-old.get(v,0))
        if d: out[v]=d
    return out
def inc(row,site,amt):
    row[site]=mod(row.get(site,0)+amt)
def stock(h):
    return {-2:{times(4,c):2},-1:{c:h,plus(P,a):-1,plus(P,times(-1,a)):-1}}
def trial(h,x,y,j,clamp=None,change=None,end=4,alter=None,inj=True):
    u=stock(h)
    if change is not None: inc(u[change[0]],change[1],change[2])
    if alter is not None:alter(u)
    for t in range(0,end+1):
        cur=u[t]=advance(u[t-2],u[t-1])
        if t==0 and clamp is not None:cur[P]=clamp
        if t==1 and inj:
            inc(cur,times(3,a),2*x);inc(cur,times(3,b),2*y)
        if t==2 and inj:inc(cur,(g,h1)[j],1)
    return u
def trace(u):
    return [u[t].get(v,0) for t,v in [(0,P),(1,c),(2,P),(2,times(2,a)),(2,times(2,b)),(3,a),(3,b),(3,c),(4,O)]]
univ=list(product(range(2),repeat=4))
def scores(f):
    ct=[0,0]; bad=[0,0]
    for h,x,y,j in univ:
        val=f(h,x,y,j)
        ct[j]+=int(val==(x,y)[j])
        bad[j]+=int(val not in (0,1))
    return {'hits_out_of_8':ct,'invalid':bad}
def run():
    print(json.dumps({'header':'h x y j | P0 c1 P2 X2 Y2 a3 b3 c3 O4','table':[list(r)+trace(trial(*r)) for r in univ]},indent=None))
    for z in [None]+list(range(-3,5)):
        print('clamp',z,scores(lambda *r:trace(trial(*r,clamp=z))[-1]))
    def no_support(u):
        u[-1]={c:u[-1][c]}
    def relocate(u):
        old=plus(P,a)
        u[-1][times(6,b)]=u[-1].pop(old)
    def no_brake(u):
        u[-2]={}
    for fn in (no_support,relocate,no_brake):
        print(fn.__name__,scores(lambda *r:trace(trial(*r,alter=fn))[-1]))
    print('scrambled_inverted',scores(lambda *r:trace(trial(*r,clamp=-r[0]))[-1]))
if __name__=='__main__':run()
