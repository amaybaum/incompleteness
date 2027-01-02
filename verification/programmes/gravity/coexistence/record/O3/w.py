# O3: world = raw 0/1 field on a torus, stripes background; signals and flips given as marks (cells that differ from the stripes)
import numpy as np, ctypes, itertools, os
_l=ctypes.CDLL(os.path.join(os.path.dirname(os.path.abspath(__file__)),'raw.so'))
_p=np.ctypeslib.ndpointer(dtype=np.uint64,flags='C')
_l.evolve.argtypes=[_p,_p]+[ctypes.c_int]*4
class W:
    def __init__(s,NX=16,NY=40,NW=10,o=(8,34,100)):
        s.NX,s.NY,s.NW,s.o=NX,NY,NW,o;s.t=0
        x,y=np.indices((NX,NY));f=np.uint64(0xffffffffffffffff)
        s.S=np.repeat((((x+y)%2)*1).astype(np.uint64)[:,:,None]*f,NW,2)
        s.P,s.C=s.bg(-1),s.bg(0)
    def bg(s,t): return s.S.copy() if (t//2)%2==0 else ~s.S
    def ix(s,c):
        z=(c[2]+s.o[2])%(64*s.NW);return ((c[0]+s.o[0])%s.NX,(c[1]+s.o[1])%s.NY,z>>6),np.uint64(1<<(z&63))
    def flip(s,c,old=False):
        i,b=s.ix(c);(s.P if old else s.C)[i]^=b
    def mover(s,col,ray,d):
        "d=+1: z=ray+t ; d=-1: z=ray-t ; placed at the present tick"
        z=ray+d*s.t;s.flip((*col,z));s.flip((*col,z-d),True)
    def run(s,n):
        if n>0:_l.evolve(s.P,s.C,s.NX,s.NY,s.NW,n);s.t+=n
        return s
    def mark(s,c,old=False):
        i,b=s.ix(c);return bool(((s.P^s.bg(s.t-1)) if old else (s.C^s.bg(s.t)))[i]&b)
    def has(s,col,ray,d=1):
        z=ray+d*s.t;return s.mark((*col,z)) and s.mark((*col,z-d),True)
    def copy(s):
        n=object.__new__(W);n.__dict__.update(s.__dict__);n.P=s.P.copy();n.C=s.C.copy();return n
    def marks(s,old=False):
        D=(s.P^s.bg(s.t-1)) if old else (s.C^s.bg(s.t));out=set()
        for a,b,w in zip(*np.nonzero(D)):
            v=int(D[a,b,w])
            while v:
                l=v&-v;out.add((int(a)-s.o[0],int(b)-s.o[1],int(w)*64+l.bit_length()-1-s.o[2]));v^=l
        return out
# one period (own derivation): carrier right mover, column (0,0), ray r at tick t. five gates (centre, tick after start, height above r+t)
GATES=dict(copy=((0,-1),4),turn=((0,1),12),vote=((0,-1),14),hop1=((0,-3),18),hop2=((-1,-4),24))
#   fresh left movers: name -> (column, meeting tick, meeting height - r)
FRESH=[('copy+',(1,-1),4,4),('copy-',(-1,-1),4,4),('turn+',(1,1),12,12),('turn-',(0,2),12,12),('vote',(0,-2),14,12),
       ('hop1+',(1,-3),18,14),('hop1-',(-1,-3),18,14),('hop2+',(-2,-4),24,18),('hop2-',(-1,-5),24,18)]
def fresh(n):
    out=[]
    for j in range(n):
        for nm,(x,y),m,h in FRESH: out.append((j,nm,(x-j,y-5*j),(h+m)-8*j+2*26*j))
    return out # ray v = z+t: height r+26j+h with r=-8j, tick 26j+m
def carrier(j): return (-j,-5*j),-8*j,26*j
def world(bit,n,skip=(),shift={},**k):
    w=W(**k)
    if bit:w.mover((0,0),0,1)
    for j,nm,c,v in fresh(n):
        if (j,nm) in skip: continue
        w.mover(c,v+shift.get((j,nm),0),-1)
    return w
if __name__=='__main__':
    import time
    n=6;t=time.time()
    for bit in(0,1):
        w=world(bit,n)
        for j in range(1,n+1):
            c,r,T=carrier(j);w.run(T-w.t);print(bit,j,w.has(c,r),len(w.marks()))
    print(time.time()-t)
    from collections import Counter
    # independent slow check of the raw rule
    w=W(6,8,1,(0,0,0));rng=np.random.default_rng(1);w.P[:]=rng.integers(0,2**63,w.P.shape,dtype=np.uint64);w.C[:]=rng.integers(0,2**63,w.P.shape,dtype=np.uint64)
    un=lambda A:np.array([[[int(A[i,j,0])>>z&1 for z in range(64)] for j in range(8)] for i in range(6)])
    p,c=un(w.P),un(w.C)
    for q in range(7): p,c=c,((sum(np.roll(c,s,a) for a in range(3) for s in(1,-1))+1)//3-p)%2
    w.run(7);print('numpy agrees',(un(w.P)==p).all(),(un(w.C)==c).all())
