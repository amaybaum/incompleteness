# own set-based simulator on marks (parity-free)
def nb(c):x,y,z=c;return ((x+1,y,z),(x-1,y,z),(x,y+1,z),(x,y-1,z))
def step(a,b):
    ms={};mz={}
    for c in b:
        for d in nb(c): ms[d]=ms.get(d,0)+1
        x,y,z=c
        for d in ((x,y,z+1),(x,y,z-1)): mz[d]=mz.get(d,0)+1
    ch={c for c in set(ms)|set(mz) if mz.get(c,0)-ms.get(c,0)>=1 or ms.get(c,0)-mz.get(c,0)>=3}
    return a^ch
def mover(a,b,x,y,d,ta,t=1,z0=0):
    z=z0-d*(ta-t); b.add((x,y,z)); a.add((x,y,z-d))
