"""All supported masks in the specified narrow cone families.
Rows are ordered 00,01,10,11. NumPy arrays hold exact small integers."""
import itertools as it
from collections import Counter
import json
import math
import numpy as np
from itertools import product

def summary(rows):
    a=Counter(tuple(int(z) for z in row) for row in rows)
    valid={''.join(map(str,k)):v for k,v in sorted(a.items()) if set(k)<={0,1}}
    return dict(total=len(rows), valid=valid, invalid=len(rows)-sum(valid.values()))

D=list(product((0,1),repeat=2))
def launch(x,y,a,b,c,d,e,T=4):
 old={-3:-2,3:-2}
 z={-4:x-1+a,-2:x-1+b,0:c,2:y-1+d,4:y-1+e}
 rows=[old,z]
 for t in range(1,T+1):
    zn={w:v for w in range(-4-t,5+t,2) if (v:=(z.get(w-1,0)+z.get(w+1,0)+1)//3-old.get(w,0))}
    if any(abs(v)>3 for v in zn.values()):return
    old,z=z,zn
    rows.append(z)
 return rows

def signed(with_center):
    rows=[]
    escaped=0
    for key in product(range(-2,4),range(-2,4),range(-3,4) if with_center else [0],
                       range(-2,4),range(-2,4)):
        z=[launch(*d,*key) for d in D]
        if not all(z):escaped+=1
        else:rows.append([1-t[-1].get(0,0) for t in z])
    return dict(escape=escaped,**summary(rows))

pairs=list(it.product((0,1), repeat=2))
def dist(i): return min(i%4,(-i)%4)
def sites():
    return [(t,i,j,w,d) for t in range(5) for i,j in it.product(range(4),repeat=2) for w in range(-4,5)
      for d in range(1,8) if dist(i)+dist(j)+abs(w)<=4-t and (i+j+w+t)%2==0]
def tick(a,b):
 return ((sum(np.roll(b,d,axis) for d in [-1,1] for axis in (-3,-2,-1))+1)//3-a)%8
def go(s):
 loc=sites()
 t,i,j,w,d=np.array(loc).T
 c=np.full((4,len(loc),4,4,9),3,dtype='int16')
 p=c.copy()
 for k,(x,y) in enumerate(pairs):
    for u in range(4):
        for a,h in [(-3,x),(3,y)]:
            c[k,:,-u,u,a-s+4]=3+(-1)**u*h
            c[k,:,-u,u,a+s+4]=3+(-1)**u*(h-2)
            p[k,:,-u,u,a+4]=3-2*(-1)**u
 for z in range(5):
    b=np.flatnonzero(t==z)
    c[:,b,i[b],j[b],w[b]+4]=(c[:,b,i[b],j[b],w[b]+4]+d[b])%8
    if z<4:p,c=c,tick(p,c)
 out=4-c[:,:,0,0,4].T

 return summary(out)

def flip(n):
 L=4
 ports=[(j,w) for j in range(4) for w in [-4,-2,2,4]]
 loc=list(it.combinations(ports,n))
 c=np.full((4,len(loc),4,4,9),3,dtype='int16')
 p=c.copy()
 for k,(x,y) in enumerate(pairs):
    for u in range(4):
        for a,h in [(-3,x),(3,y)]:
            c[k,:,-u,u,a-1+4]=3+(-1)**u*h
            c[k,:,-u,u,a+1+4]=3+(-1)**u*(h-2)
            p[k,:,-u,u,a+4]=3-2*(-1)**u
 for i,sites in enumerate(loc):
    for j,w in sites:
        c[:,i,-j,j,w+4]=(c[:,i,-j,j,w+4]-2*(-1)**j*(1 if w in [-4,2] else -1))%8
 for _ in range(4):p,c=c,tick(p,c)
 out=4-c[:,:,0,0,4].T

 assert len(loc)==math.comb(16,n)
 return summary(out)

orders=np.array(list(it.product(range(8),repeat=4)))
latent=np.array(list(it.product([0,1],repeat=2)))
def run(shift,orders=orders):
 z=np.full((len(orders),4,4,4,9),3,dtype='int16')
 old=z.copy()
 for j in range(4):
    s=(-1)**j
    idx=(slice(None),slice(None),-j%4,j)
    for i,k in enumerate((0,2,6,8)):
        z[idx+(k,)]=(3+s*(latent[None,:,i//2]-1+orders[:,i,None]))%8
    z[idx+(4,)]=(3+s*shift)%8
    for k in [1,7]:old[idx+(k,)]=3-2*s
 for _ in range(4):
    old,z=z,((sum(np.roll(z,d,axis) for d in [-1,1] for axis in (2,3,4))+1)//3-old)%8
 return z[:,:,0,0,4]

if __name__=='__main__':
    stripes=summary(4-np.concatenate([run(d) for d in range(8)]))
    changes=[go(1),go(-1)]
    reversed_poles=[flip(i) for i in range(1,5)]
    assert stripes["total"]==8**5
    assert all(k not in row["valid"] for k in ["0110","1001"] for row in
               [stripes]+changes+reversed_poles)
    assert reversed_poles[0]["valid"]["1011"]==1
    print(json.dumps(dict(stripes=stripes,changes=changes,flips=reversed_poles,
                          signed=[signed(False),signed(True)]),sort_keys=True,indent=2))
