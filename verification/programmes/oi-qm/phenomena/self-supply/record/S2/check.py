"""S2 checks on the raw rule (written separately from the search programs). Ends 'all as expected'."""
import numpy as np, itertools, subprocess, os
here=os.path.dirname(os.path.abspath(__file__)); rng=np.random.default_rng(7); ok=True
def say(name,cond,info=''):
    global ok; ok&=bool(cond); print(('ok   ' if cond else 'FAIL ')+name,info,flush=True)
def raw(P,C,q):   # full Z^3 rule on a torus, last three axes
    s=sum(np.roll(C,d,a) for a in (-1,-2,-3) for d in (1,-1)); return C,((s+1)//3-P)%q
# 1 all permutations of values: neighbours
for q in (2,3):
    perms=list(itertools.permutations(range(q))); n=np.array(list(itertools.product(range(q),repeat=6))); S=n.sum(1); good=[]
    for a in itertools.combinations_with_replacement(perms,6):
        g=((sum(np.array(a[i])[n[:,i]] for i in range(6))+1)//3)%q
        if all(len(set(g[S==s]))==1 for s in range(6*(q-1)+1)): good.append(a)
    say(f'q={q}: neighbour relabellings that keep the law: identity and reflection only',len(good)==2 and all(len(set(a))==1 for a in good),good and [a[0] for a in good])
for q in (4,5):
    perms=list(itertools.permutations(range(q))); n=np.array(list(itertools.product(range(q),repeat=4))); S=n.sum(1); k=0
    for a,b in itertools.product(perms,repeat=2):   # two neighbours relabelled, two others not, two at 0
        g=((np.array(a)[n[:,0]]+np.array(b)[n[:,1]]+n[:,2]+n[:,3]+1)//3)%q
        k+=all((g[S==s]==g[S==s][0]).all() for s in range(4*(q-1)+1))
    say(f'q={q}: relabelling two of the neighbours never works, {len(perms)**2} pairs',k==1)
# 2 reflection of ONE half-world on the raw rule, and a shift as failing control
q=3;N=8;g=np.indices((N,)*3).sum(0)%2
P,C=(rng.integers(0,q,(N,)*3) for _ in 'ab'); refl=lambda P,C,w,f:(np.where(g==w,f(P),P),np.where(g!=w,f(C),C))
def test(f,T=20):
    a=(P,C);b=refl(P,C,0,f)
    for t in range(1,T+1): a=raw(*a,q);b=raw(*b,q)
    c=refl(*a,T%2,f); return (c[0]==b[0]).all() and (c[1]==b[1]).all()
say('q=3: reflecting one half-world commutes with 20 ticks',test(lambda x:q-1-x)); say('control: shifting the values by 1 does not',not test(lambda x:(x+1)%q))
# 3 stripes: a quarter of the columns wholly unknown on L cells, both slices
def bg(t,N,Z): x,y,z=np.ogrid[:N,:N,:Z]; return np.broadcast_to((t//2+x+y)%2,(N,N,Z))
def stripes(mask,T,Z,B=6,N=8):
    P=np.repeat(bg(0,N,Z)[None],B,0)^(mask&rng.integers(0,2,(B,N,N,Z))); C=np.repeat(bg(1,N,Z)[None],B,0)^(mask&rng.integers(0,2,(B,N,N,Z))); start=((P^bg(0,N,Z))|(C^bg(1,N,Z))).sum()
    side=0; act=mask.any(2)
    for t in range(2,T+2):
        P,C=raw(P,C,2); side+=((C^bg(t,N,Z))[:,~act]).sum()
    return start,side,((P^bg(T,N,Z))|(C^bg(T+1,N,Z)))
L=8;Z=80;N=8; m=np.zeros((N,N,Z),int); m[::2,::2,30:30+L]=1
st,side,d=stripes(m,2*L+2,Z)
say(f'stripes, 16 columns x {L} cells unknown on both slices: all known again at tick {2*L+2}, other columns never touched',st>0 and side==0 and d[...,30:30+L].sum()==0 and d.sum()>0,f'(wrong at start {st}, wrong far away {d.sum()})')
m=np.zeros((N,N,Z),int); m[2:4,2:4,30:32]=1; st,side,d=stripes(m,34,Z,B=64)
say('control: an unknown 2x2x2 block does not clean itself',d[...,28:34].sum()>0)
# 4 Rule 54: number of signals conserved, unknown column of L cells known again from tick 2L (even), 2L+1 (odd)
from col import clean_time
say('column: longest waiting time over all contents',[max(clean_time(L,w)[0] for w in (0,1)) for L in range(1,11)]==[2*L+L%2 for L in range(1,11)])
def upd(b,f): return tuple(b[i]^(b[i-1]|b[(i+1)%len(b)]) if i%2==f else b[i] for i in range(len(b)))
def num(b): n=len(b); return sum(b[i]&b[(i+1)%n] for i in range(n))+2*sum(b[i]&(1-b[i-1])&(1-b[(i+1)%n]) for i in range(n))
say('number of signals (pairs 11 + 2 x single 1) conserved, all rings of 12',all(num(upd(b,f))==num(b) for b in itertools.product((0,1),repeat=12) for f in (0,1)))
# 5 quiet box 2x2x1: reset inside exists, is never permanent, ignorance stays in the box
def box(states,T,shape=(2,2,1)):
    n=int(np.prod(shape));B=len(states);W=[np.zeros((B,)+tuple(s+4 for s in shape),int) for _ in 'ab']
    cells=list(itertools.product(*map(range,shape)))
    for s in (0,1):
        for i,c in enumerate(cells): W[s][:,c[0]+2,c[1]+2,c[2]+2]=states>>(s*n+i)&1
    P,C=W;out=[]
    for t in range(T+1):
        out.append(sum(((W_[:,c[0]+2,c[1]+2,c[2]+2])<<(s*n+i)) for s,W_ in ((0,P),(1,C)) for i,c in enumerate(cells))); tot=P.sum()+C.sum(); P,C=raw(P,C,2)
    return np.array(out)
O=box(np.arange(256),240)
say('quiet box: all 256 states stay different at every tick (nothing lost)',all(len(set(r))==256 for r in O))
k=0;perm=True
for s in range(256):
    if s&1: continue
    a=(O[:,s]&17)==(O[:,s|1]&17)          # both slots of cell 0 the same for both contents of its older slot
    if a.any(): k+=1; perm&=not a[121:].all()
say('quiet box: resets of a cell exist but none is permanent',k>0 and perm,f'({k} of 128 surroundings)')
lin=0;v=np.arange(256);par=np.array([bin(x).count('1')&1 for x in range(256)])
for r in O[1:]:
    for b in range(8):
        f=r>>b&1
        for msk in range(1,256):
            if bin(msk).count('1')>1: x=f^par[v&msk]; lin+=(x==x[0]).all()
say('quiet box wholly unknown but for one parity of 2 or more slots: never a raw value, 240 ticks',lin==0)
# 6 steady noise: deficit (bits below complete ignorance) falls by 1-delta every two ticks, exact distributions
def H(p): p=p[p>1e-300]; return -(p*np.log2(p)).sum()
M=O[1]; worst=0;eps=.07;dl=2*eps
def tick(p):
    r=np.zeros(256); np.add.at(r,M,p); r=r.reshape((2,)*8)
    for ax in range(4): r=(1-eps)*r+eps*np.flip(r,ax)      # high bits = newly written slice
    return r.reshape(256)
for k in range(300):
    p=rng.random(256)**rng.choice([1,4,20,100]); p/=p.sum(); 
    if k%3==0: p=np.zeros(256);p[rng.integers(0,256,rng.integers(1,9))]=1;p/=p.sum()
    D=8-H(p); D2=8-H(tick(tick(p))); worst=max(worst,D2/D)
say('noise on every newly written cell: deficit after two ticks <= (1-2 eps) x deficit',worst<=1-dl+1e-9,f'(largest ratio {worst:.3f}, bound {1-dl:.3f})')
# 7 the world melts under steady noise; sparse local noise on stripes does not melt it
for src in ('noise','export'):
    subprocess.run(['g++','-O3','-march=native','-o',f'{here}/{src}',f'{here}/{src}.cpp'],check=True)
last=lambda a:float(subprocess.run(a,capture_output=True,text=True).stdout.split('|')[0].split()[-1].split(':')[1].split('/')[0])
x=[last([f'{here}/noise',str(b),'9','1100']) for b in (0,1,2)]; say('noise 0.2% per tick everywhere: half of all cells wrong on quiet, stripes, 8x8',all(abs(a-.5)<.02 for a in x),x)
o=subprocess.run([f'{here}/export','1','6','1100','1'],capture_output=True,text=True).stdout; print('     '+o.strip())
say('noise 1.6% on a quarter of the columns of stripes: steady, other columns exact',o.count('(other cols 0)')==4)
print('all as expected' if ok else 'NOT as expected')
