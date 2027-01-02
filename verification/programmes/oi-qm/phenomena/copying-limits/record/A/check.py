"""Independent check (sparse dictionaries, raw rule on all of Z^3, vacuum outside what is listed). Under a minute."""
import ast,random,subprocess,os,sys
os.chdir(os.path.dirname(os.path.abspath(__file__)))
N6=[(1,0,0),(-1,0,0),(0,1,0),(0,-1,0),(0,0,1),(0,0,-1)]
def step(P,C,q,h=0):
    """values are stored as deviations from the constant background h; sums use representatives 0..q-1"""
    s={}
    for (x,y,z),v in C.items():
        for a,b,c in N6: k=(x+a,y+b,z+c); s[k]=s.get(k,0)+v
    X={}
    for k in set(s)|set(P):
        v=((6*h+s.get(k,0)+1)//3-(P.get(k,0)+h))%q-(2*h-h)%q
        if v: X[k]=v
    return X
def run(P,C,T,q=2,h=0):
    P={k:v for k,v in P.items() if v};C={k:v for k,v in C.items() if v}
    for _ in range(T): P,C=C,step(P,C,q,h)
    return P,C
res=[]
def say(name,got,want=True):
    res.append(got==want); print(("ok   " if got==want else "FAIL ")+name+": "+str(got))
S=(0,0,0)
def clones(aux_old,aux_new,where,T,q=2):
    n=0
    for p in range(q):
        for c in range(q):
            P=dict(aux_old);C=dict(aux_new);P[S]=p;C[S]=c;O,W=run(P,C,T,q); n+=all((O.get(w,0),W.get(w,0))==(p,c) for w in where)
    return n
one=lambda *k:{x:1 for x in k}
a=one((1,1,0)); say("q=2, one auxiliary cell, two clones at tick 3, states of 4",clones(a,a,[(1,0,0),(0,1,0)],3),4)
say("   control without it",clones({},{},[(1,0,0),(0,1,0)],3),1)
a=one((1,2,0),(-1,2,0)); say("q=2, two auxiliary cells, original kept and two clones at tick 4",clones(a,a,[S,(1,1,0),(-1,1,0)],4),4)
say("   control with one of the two only",clones(one((1,2,0)),one((1,2,0)),[S,(1,1,0),(-1,1,0)],4),1)
def period(P,C):
    a,b=dict(P),dict(C)
    for t in range(1,2000):
        a,b=b,step(a,b,2)
        if (a,b)==(P,C): return t
print("     return time of the whole world for (p,c)=00,01,10,11:",[period({**a,**({S:1} if p else {})},{**a,**({S:1} if c else {})}) for p in(0,1) for c in(0,1)])
for q,ws,P,C in map(ast.literal_eval,open("rawq.txt")):
    A={(x,y,z):v for x,y,z,v in P};B={(x,y,z):v for x,y,z,v in C}
    say(f"q={q}, raw exact clone(s) at {ws}, tick 5, {len(A)+len(B)} non-zero auxiliary values",clones(A,B,ws,5,q),q*q)
def six(q,h,drop=False):
    """every q: three neighbours on one side determine (p,c) at tick 2, and so do the other three"""
    side=[(1,0,0),(0,1,0),(0,0,1)]; r=[{},{}]
    off=[0,1,2]
    for p in range(q):
        for c in range(q):
            P={S:p-h};C={S:c-h}
            for sg in(1,-1):
                for e,o in zip(side,off):
                    k=tuple(2*sg*x for x in e); C[k]=o; P[k]=(2*h-(h+o))%q-h
            O,W=run(P,C,2,q,h)
            for j,sg in enumerate((1,-1)):
                key=tuple((O.get(tuple(sg*x for x in e),0),W.get(tuple(sg*x for x in e),0)) for e in side[:2 if drop else 3]); r[j].setdefault(key,set()).add((p,c))
    return all(len(v)==1 for d in r for v in d.values())
say("one cell broadcast at tick 2, q=3..24, background 0",all(six(q,0) for q in range(3,25)))
say("the same around the midpoint, q=20 and q=21",six(20,10) and six(21,10))
say("   control: two neighbours a side are not enough for q=4..24",any(six(q,0,True) for q in range(4,25)),False)
def F(k): return 2<=k<=4
def plane(n,m,drop=None,seed=0,junk=True):
    R=random.Random(seed); P={};C={}; lay=[(2,0),(2,1),(3,0),(-2,0)]
    p={(x,y):R.randint(0,1) for x in range(n) for y in range(m)};c={k:R.randint(0,1) for k in p}
    if junk:
        for x in range(-7,n+7):
            for y in range(-7,m+7):
                for z in range(-9,10): P[x,y,z]=R.randint(0,1);C[x,y,z]=R.randint(0,1)
    for x in range(-3,n+3):
        for y in range(-3,m+3):
            for z in range(-6,7): P[x,y,z]=int(any(l==(z,0) for i,l in enumerate(lay) if i!=drop));C[x,y,z]=int(any(l==(z,1) for i,l in enumerate(lay) if i!=drop))
            P[x,y,0]=p.get((x,y),0);C[x,y,0]=c.get((x,y),0)
    O,W=run(P,C,3); g=lambda D,z:{k:D.get((k[0],k[1],z),0) for k in p}
    def dec(cc,qq):
        cc={k:1-v for k,v in cc.items()}; pp={k:qq[k]^F(sum(cc.get((k[0]+a,k[1]+b),0) for a,b in((1,0),(-1,0),(0,1),(0,-1)))) for k in p}; return cc==c and pp==p
    return dec(g(O,2),g(O,-1)),dec(g(W,3),g(W,-2))
say("plane reader: both parts decode the complete state, 60 random patterns up to 6x7, random outside",all(plane(n,m,None,s)==(True,True) for n in range(2,7) for m in range(4,8) for s in range(3)))
say("   controls: leave out one layer slot at a time",[plane(6,6,i,1)==(True,True) for i in range(4)],[False]*4)
import pair
sol=((2816,'101000111000000'),(3136,'111111001110000')); cl=[(0,0),(2,0),(1,1)]
say("two-cell region in a wave-driven box: kept and cloned twice at tick 30, states of 16",pair.ok(sol,cl,36),16)
say("   control without auxiliary cells; with one wave symbol changed",(pair.ok(sol,cl,36,noapp=True),pair.ok(((2816,'100000111000000'),sol[1]),cl,36)),(1,0))
for f in("halves","grp","span","cert"): subprocess.run(["g++","-O3","-march=native","-w","-o",f,f+".cpp"],check=True)
o=subprocess.run("./halves 2 8 40 1",shell=True,capture_output=True,text=True).stdout; say("2x2x2 region, random known surroundings 8^3, tick 40: both halves determine all 2^16 states",o.count("INJECTIVE"),4)
o=subprocess.run("./halves 2 8 6 1",shell=True,capture_output=True,text=True).stdout; say("   control: too early (tick 6)",o.count("INJECTIVE")<4)
import numpy as np
def halves2(T,N=8,seed=4):
    R=np.random.default_rng(seed);M=N+2;P=np.zeros((512,M,M,M),bool);C=P.copy();i=slice(1,-1)
    P[:,i,i,i]=R.integers(0,2,(N,N,N));C[:,i,i,i]=R.integers(0,2,(N,N,N)); b=[(x,y,z) for x in(4,5) for y in(4,5) for z in(4,5)]
    for k in range(512):      # one staggered world varied at a time
        for j,(x,y,z) in enumerate(b): (C if (x+y+z)%2==k//256 else P)[k,x,y,z]=k>>j&1
        for (x,y,z) in b: (P if (x+y+z)%2==k//256 else C)[k,x,y,z]=0
    for _ in range(T):
        s=sum(np.roll(C,d,a).astype(np.uint8) for a in(1,2,3) for d in(1,-1)); X=P^((s>=2)&(s<=4)); X[:,[0,-1]]=0;X[:,:,[0,-1]]=0;X[:,:,:,[0,-1]]=0;P,C=C,X
    return [len({P[k][sl].tobytes()+C[k][sl].tobytes() for k in range(w*256,w*256+256)}) for w in(0,1) for sl in(slice(0,4),slice(6,None))]
say("the same with a second program and another random apparatus, tick 60",halves2(60),[256]*4)
o=subprocess.run("./span 1 4 5; ./grp 1 3 4 400; ./grp 1 4 5 400",shell=True,capture_output=True,text=True).stdout; print(o.strip()); say("wave-driven boxes: at least the alternating group on the giant orbit",o.count("at least Alt"),2)
o=subprocess.run('./cert 4 5 859262 20',shell=True,capture_output=True,text=True).stdout; print(o.strip()); say('   certificate found by a second program',o.count('prime length'),1)
o=subprocess.run([sys.executable,"ideal.py"],capture_output=True,text=True).stdout; print(o.strip()); say("ideal boundary control: base of the induction and five boxes",(o.count("True"),o.count("None"),o.count("False")),(7,0,0))
L="lean"  # core Lean 4.37.1 on the PATH
if os.path.exists(L):
    for f in("Plane.lean","AnyQ.lean"):
        r=subprocess.run([L,"-DwarningAsError=true",f],capture_output=True,text=True); say(f+" accepted, no sorry",(r.returncode,"sorry" in r.stdout),(0,False))
print("all as expected" if all(res) else "SOMETHING FAILED")
