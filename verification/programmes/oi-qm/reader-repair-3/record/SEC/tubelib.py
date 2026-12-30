import sys,json;sys.path.insert(0,'SEC');from leave import *
d=json.load(open('SEC/'+[f for f in __import__('os').listdir('SEC') if f.endswith('_m3.json') and f.startswith('long')][0]));wx,wy,o,pz,h=(d[k] for k in('wx','wy','o','pz','h'))
ph={tuple(c):v for c,v in d['phase']}
def phase(x,y): # endless extension: each side line continued outwards, corner quadrants chosen
    if (x,y) in ph: return ph[x,y]
    ix=0<=x<wx;iy=0<=y<wy
    if ix: return ph[x,-1 if y<0 else wy]
    if iy: return ph[-1 if x<0 else wx,y]
    return Q[x>=wx,y>=wy]
def ins(c): return 0<=c[0]<wx and 0<=c[1]<wy
med=set(map(tuple,d['medium']))
class M2(Med):
    def __init__(s):
        s.T=s.P=4;s.o=o;s.CR=(10**9,10**9,pz);s.c={};s.nc={}
        s.I=[{(x,y,z):int((x,y,z) in med) for x in range(wx) for y in range(wy) for z in range(pz)}]
        for t in range(4):
            I=s.I[-1];s.I.append({c:I[c]^(F[sum(s.val(add(c,e),t) for e in N6)] if (sum(c)+t+o)%2 else 0) for c in I})
    def val(s,c,t):
        if ins(c): return s.I[t][c[0],c[1],c[2]%pz]
        u=t if (sum(c)+t+o)%2==0 else t-1  # written at tick u; every wall/outer cell flips each time
        v=phase(c[0],c[1])^(c[2]&1)          # value at tick 0
        k=(u+ (1 if (sum(c)+o)%2 else 0))//2 # number of writes since tick 0
        return v^(k&1)
    def step(s,X,t):
        t%=4;dn={}
        for c in X:
            if (sum(c)+t+o)%2==0:
                g=1-2*s.v(c,t)
                for e in N6: q=add(c,e);dn[q]=dn.get(q,0)+g
        Y=set(X)
        for q,k in dn.items():
            if k:
                n=s.cnt(q,t)
                if F[n]!=F[n+k]: Y.symmetric_difference_update((q,))
        return Y
    def key(s,c,t): return (max(-3,min(wx+3,c[0])),max(-3,min(wy+3,c[1])),c[2]%4,t,(c[0]+c[1])%2)
    def v(s,c,t):
        k=(c[0],c[1],c[2]%4,t)
        if k not in s.c: s.c[k]=s.val(c,t)
        return s.c[k]
    def cnt(s,c,t):
        k=(c[0],c[1],c[2]%4,t)
        if k not in s.nc: s.nc[k]=sum(s.v(add(c,e),t) for e in N6)
        return s.nc[k]
def add(a,b): return tuple(x+y for x,y in zip(a,b))
import itertools
