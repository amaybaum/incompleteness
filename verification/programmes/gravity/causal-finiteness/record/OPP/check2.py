"""Second task: reversible growing worlds, against section 4 of MAIN.  Seconds.  Ends 'all as expected'."""
import itertools as I, random, math
bad=[]; random.seed(2)
def say(c,t,x=""):
    print("ok  " if c else "FAIL",t,x); bad.extend([] if c else [t])
def rk(v):
    piv={}
    for x in v:
        while x:
            h=x.bit_length()
            if h in piv: x^=piv[h]
            else: piv[h]=x; break
    return len(piv)
# A. stack below every site (1-D space, doubling): new (2r+e, m) <- old (r, 2m+e).  Bijection of cells
W=40; src={(2*r+e,m):(r,2*m+e) for r in range(-W,W) for m in range(W) for e in(0,1)}
say(len(set(src.values()))==len(src) and all((r,n) in set(src.values()) for r in range(-W,W) for n in range(2*W)),"A stack: every old cell used exactly once (one-to-one and onto)")
# A2. toy of MAIN with cells from the stack in place of blanks: rank of the patch stays full, dependence on the old visible cells dies out
def run(V,r,D,stack):
    M=96; k0=k=2*M; p=[1<<i for i in range(M)]; c=[1<<(M+i) for i in range(M)]; out=[]
    for d in range(D+1):
        n=len(c); a=n//2-V//2; P=p[a:a+V]+c[a:a+V]
        # information of patch on old visible cells when the stack is unknown and uniform = rank - rank of the stack part
        out.append((rk(P),rk(P)-rk([x>>k0 for x in P])))
        a=n//2-M//2; p,c=p[a:a+M],c[a:a+M]; q=[]
        for s in(p,c):
            t=[]
            for x in s:
                if stack: t+=[x,1<<k]; k+=1
                else: t+=[x,0]
            q.append(t)
        p,c=q
        for _ in range(r):
            n=len(c); p,c=c,[p[i]^c[i-1]^c[(i+1)%n]^c[i] for i in range(n)]
        p,c=p[r:len(p)-r],c[r:len(c)-r]
    return out
a=run(32,2,7,True); b=run(32,2,7,False)
say(all(x[0]==64 for x in a) and b[-1][0]==8,"A2 same toy, new cells from a stack: capacity fully used for ever; with blanks it falls to 8",f"{[x[0] for x in a]} {[x[0] for x in b]}")
say(a[-1][1]<8 and a[0][1]==64,"A2 and the patch forgets its old visible content",[x[1] for x in a])
# B. finite degree: a binary tree below every site, displacement at most one tree step.  node = word; site r -> sites 2r,2r+1
# the chain r, r0, r00,... : old root becomes root of the new site 2r; the chain keeps its place, everything else moves up one step
def new(r,w):
    if set(w)<={0}: return 2*r,w              # chain incl. root keeps its depth
    return 2*r+w[0],w[1:]
D=9; im={}
for w in (w for d in range(D+1) for w in I.product((0,1),repeat=d)): im.setdefault(new(0,w),[]).append(w)
full={(e,w) for e in(0,1) for d in range(D) for w in I.product((0,1),repeat=d)}
say(all(len(v)==1 for v in im.values()) and full<=set(im),"B tree: one-to-one and onto to depth 8, every value moves at most one step, one symbol per cell")
# C. state-dependent insertion without any reservoir: complete prefix codes 0->00, 10->01, 11->1  (one side of an origin)
code={'0':'00','10':'01','11':'1'}; inv={v:k for k,v in code.items()}
def app(s,t):
    o=[];i=0
    while i<len(s):
        for l in(1,2):
            if s[i:i+l] in t: o.append(t[s[i:i+l]]); i+=l; break
        else: break
    return ''.join(o)
pre=lambda t,n:{app(''.join(x),t)[:n] for x in I.product('01',repeat=2*n+1)}
say(pre(code,7)=={''.join(x) for x in I.product('01',repeat=7)} and all(app(app(''.join(x),code),inv)==''.join(x)[:len(app(app(''.join(x),code),inv))] for x in I.product('01',repeat=11)),"C code: all contents of 7 new cells occur, and the inverse is of the same kind")
def growth(t,steps=8,n=60000):
    s=''.join(random.choice('01') for _ in range(n)); g=[]
    for _ in range(steps):
        m=len(s); s=app(s,t); g.append(round(len(s)/m,3)); s=s[:200000]
    return g,s.count('0')/len(s)
f,z=growth(code); h,z2=growth(inv)
say(min(f)>1.1 and min(h)>1.1,"C a TYPICAL (uniform) start grows at every step, forwards and backwards in time",f"{f} {h}; share of 0 at the end {z:.2f} {z2:.2f}")
# D. links that act ever more rarely (link j at its own times 2^n + shift, for ever): the front still passes every link
def arrive(N,shift):
    t=0
    for j in range(N): n=0; t=next(2**n+shift[j] for n in range(10**4) if 2**n+shift[j]>t)
    return t
t=arrive(60,[random.randrange(5) for _ in range(60)])
say(t>2**20,"D links that act infinitely often, however rarely, give NO horizon: 60 cells crossed, at a finite (late) tick",f"about 2^{math.log2(t):.0f}")
print("all as expected" if not bad else f"PROBLEMS {bad}")
