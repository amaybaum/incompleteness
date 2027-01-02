# own check: striped background X_t(x,y,z)=(floor(t/2)+x+y) mod 2 at q=2, raw rule, torus 16x16x320 (errors stay away from the ends)
import numpy as np, random
A,B,L=16,16,320
x,y,z=np.indices((A,B,L))
bg=lambda t:(t//2+x+y)%2
def step(p,c): return c,((sum(np.roll(c,s,a) for a in range(3) for s in (1,-1))+1)//3-p)%2
bad=[]
def ck(n,ok,*i): print('ok  ' if ok else 'BAD ',n,*i); bad.extend([] if ok else [n])
p,c=bg(0),bg(1); ok=True
for t in range(2,12): p,c=step(p,c); ok&=np.array_equal(c,bg(t))
ck('the stripes solve the rule',ok)
def run(err,T,ph=0):   # err: list of (slice 0 or 1,x,y,z); ph = starting tick of the background
    p,c=bg(ph),bg(ph+1)
    for s,i,j,k in err: (c if s else p)[i,j,k]^=1
    out=[]
    for t in range(1,T+1):
        out.append(c!=bg(ph+t)); p,c=step(p,c)
    return out
ok=True
# an error on slice 0 with a clean slice 1 is the same history as one single error on slice 2, so it has run 58 cells at tick 60
for ph in range(4):
    for s,n in ((0,58),(1,59)):
        for i in (5,6):
            e=run([(s,i,7,160)],60,ph)[-1]
            ok&=e.sum()==2 and e[i,7,160+n] and e[i,7,160-n]
ck('one error, 4 phases: after n ticks exactly the two cells at distance n in its own column are wrong',ok)
rng=random.Random(3)
# columns no two of which are neighbours, and no column with more than two of them beside it
def columns():
    C=set(); cand=[(i,j) for i in range(2,14) for j in range(2,14)]; rng.shuffle(cand)
    nb=lambda i,j:((i+1,j),(i-1,j),(i,j+1),(i,j-1))
    for c in cand:
        if any(n in C for n in nb(*c)): continue
        D=C|{c}
        if all(sum(m in D for m in nb(*n))<=2 for n in nb(*c)): C=D
    return C
mx=0;ok=True;last=0;n_err=[]
for trial in range(8):
    C=columns(); W=6; err=[(s,i,j,160+k) for (i,j) in C for s in (0,1) for k in range(-W,W+1) if rng.random()<.5]
    d=run(err,100); n_err.append(len(err))
    for t,e in enumerate(d,1):
        ok&=not any(e[i,j].any() for i in range(A) for j in range(B) if (i,j) not in C)
        if e[:,:,160-W:161+W].any(): last=max(last,t)
ck('many errors at once in separated columns: other columns untouched, window restored',ok and last<=3*12+12,'errors per run',n_err,'last tick with a wrong cell in the window',last,'(theorem: 48)')
# control: neighbouring columns allowed
fail=0
for trial in range(8):
    err=[(s,i,j,160+k) for i in range(5,9) for j in range(5,9) for s in (0,1) for k in range(-6,7) if rng.random()<.5]
    e=run(err,100)[-1]; fail+=bool(e[:,:,154:167].any())
ck('control: dense errors in neighbouring columns are not cleared',fail==8,fail,'of 8')
print('all as expected' if not bad else 'FAILED')
