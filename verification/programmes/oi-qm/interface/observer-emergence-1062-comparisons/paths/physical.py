"""Independent implementation by direct alternating-vertex sets in a 9 x 4 cross section."""
from itertools import product
from recorder import prepare,targets,codes
from wave import W,bits
from live import sample
import sys
if not __debug__:sys.exit('Keep assertions enabled.')

def cubes():
    result={}
    for x in range(-36,0):
        result[x]=[]
        for y,z in product(range(8),range(3)):
            sides=(set(),set())
            for i,j,k in product(bits,repeat=3):
                sides[(i+j+k)%2].add((x+i,y+j,z+k))
            result[x].append(sides)
    return result

CUBES=cubes()
def load(line,y0):
    return {(x-len(line),y0+i//4,i%4) for x,v in enumerate(line)
            for i in range(16) if v>>i&1}
def extract(s,start,stop,y0):
    return tuple(sum(1<<i for i in range(16) if (x,y0+i//4,i%4) in s)
                 for x in range(start,stop))
def step(s,lo):
    out=set()
    for x in range(lo,0):
        for a,b in CUBES[x]:
            if a<=s or b<=s:out.symmetric_difference_update(a|b)
    return {t for t in out if t[0]>lo}
def check():
    tests=0
    for b,c in product(bits,repeat=2):
        # Deliberately drive independent data on the two sides.
        data=((b,c),(1-b,1-c))
        raw=[codes[u]+codes[v] for u,v in data]
        s0=load(W[0]+prepare(raw[0]),0)|load(W[0]+prepare(raw[1]),5)
        for t0,pt in [(-1,None),(3,(-19,0,3)),(0,(-26,5,1)),(4,(-9,4,1))]:
            s=s0.copy()
            for t in range(19):
                if t==t0:s.symmetric_difference_update([pt])
                for j,y0 in enumerate((0,5)):
                    if pt and y0<=pt[1]<y0+4:continue
                    if t<18:
                        i,x=sample(t)
                        value=int((raw[j]+'0')[i])^(t%2)
                        assert extract(s,x,x+4,y0)==W[value]
                    if t in (9,18):
                        dest=sum((targets[a] for a in data[j][:t//9][::-1]),())
                        assert extract(s,-len(dest),0,y0)==dest
                if t<18:s=step(s,t-36)
            tests+=1
    print('Direct 9 x 4 lattice histories',tests,'PASS')
if __name__=='__main__':check()
