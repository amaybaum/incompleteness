"""X1: all checks (raw rule in 3-D wherever a native claim is made)."""
import subprocess as sp, itertools as I, re, random, os
from fractions import Fraction
here=os.path.dirname(os.path.abspath(__file__)); os.chdir(here)
from dev import device,copied,run
# 1 four-cell device in the infinite quiet lattice (sparse, no boundary): a, b, parity each copied, the pair never; five cells: the pair too
W=device(4,(0,3),{1:1,2:1},0,12); cells=[(x,0,0) for x in range(4)]
assert all(w[12]==w[0] for w in W.values()) and all(p|c<=set(cells) for w in W.values() for p,c in w)
r=copied(W,cells,12); n={k:len(v) for k,v in r.items()}; assert n=={'a':11,'b':11,'parity':1,'both':0},n
W5=device(5,(0,4),{1:1,2:1,3:1},0,12); r5=copied(W5,[(x,0,0) for x in range(5)],12)
assert all(w[12]==w[0] for w in W5.values()) and len(r5['both'])==16
print('1 four cells: copies per period',n,'| five cells: pair copied at',len(r5['both']),'(tick, cut) pairs; both devices return after 12 ticks')
# control: same preparation, additive rule: not confined, and the pair is copied
A=device(4,(0,3),{1:1,2:1},0,3,add=True); cl=sorted(set().union(*[p|c for w in A.values() for p,c in w[3:4]]))
def det(W,t,part,f):
    s={}
    return all(s.setdefault(tuple((c in w[t][0],c in w[t][1]) for c in part),f(*ab))==f(*ab) for ab,w in W.items())
P=[c for c in cl if c[1]>0]; Q=[c for c in cl if c[1]<0]; both=lambda a,b:(a,b)
assert len(cl)>4 and det(A,3,P,both) and det(A,3,Q,both); print('  control, additive rule: spreads to',len(cl),'cells by tick 3 and two disjoint sides hold the pair')
# 2 bracket of COPY-1 vanishes inside one parity world, not across
def br(f,g): return sum(f[r][0]*g[r][1]-f[r][1]*g[r][0] for r in f)
rnd=random.Random(1); R=[(x,y) for x in range(4) for y in range(4)]
def fn(w): return {r:((0,rnd.randint(-3,3)) if (sum(r)+w)%2==0 else (rnd.randint(-3,3),0)) for r in R}
assert all(br(fn(w),fn(w))==0 for w in(0,1) for _ in range(200)) and any(br(fn(0),fn(1)) for _ in range(20)); print('2 bracket: zero inside a world, non-zero across')
# 3 one-cell source (p,c): exhaustive laws; with independent worlds no parity copy without the complete copy
sp.run(['g++','-O2','-o','cell2','cell2.cpp'],check=True); sp.run(['g++','-O2','-o','world','world.cpp'],check=True)
for add in('1','0'):
    for n_ in('4','5'):
        o=sp.run(['./cell2',n_,add,'400','0'],capture_output=True,text=True,check=True).stdout; ind,cor=o.split('worlds independent')[1].split('with p+c lines')
        assert 'parity' not in ind and 'complete' in ind and 'never jointly' in cor and 'not full period 0' in o
        print('3 row',n_,'additive' if add=='1' else 'rounded ','| independent worlds: parity only together with everything | correlated:',re.search(r'never jointly +(\d+)',cor)[1],'laws copy c, p, parity but never the pair')
# 3b one correlated law again, raw 3-D: cells S, (p=c unknown), (1,1), (0,0)
W={}
for p,c in I.product((0,1),repeat=2): W[p,c]=[run([(x,0,0) for x,v in enumerate((p,u,1,0)) if v],[(x,0,0) for x,v in enumerate((c,u,1,0)) if v],24) for u in(0,1)]
def cop(f,t,P):
    for part in(P,[x for x in range(4) if x not in P]):
        s={}
        for k,ws in W.items():
            for w in ws:
                v=tuple(((x,0,0) in w[t][0],(x,0,0) in w[t][1]) for x in part)
                if s.setdefault(v,f(*k))!=f(*k): return False
    return True
cuts=[[x for x in range(4) if m>>x&1] for m in range(1,8)]; per=next(t for t in range(1,25) if all(w[t]==w[0] for ws in W.values() for w in ws))
res=[any(cop(f,t,P) for t in range(per) for P in cuts) for f in(lambda p,c:c,lambda p,c:p,lambda p,c:p^c,lambda p,c:(p,c))]; assert res==[True]*3+[False],res
print('3b raw 3-D, one correlated law, period',per,': c, p, parity copied',res[:3],'pair',res[3])
# 4 one-world search, small
o=sp.run(['./world','6','1','1','0','2000'],capture_output=True,text=True).stdout; m=re.search(r'never jointly +(\d+).*\n.*?complete +(\d+)|never jointly +(\d+)',o); print('4 row of six, one world, two-cell source:',re.search(r'never jointly +(\d+)',o)[1],'laws with the type limit,',re.search(r'complete +(\d+)',o)[1],'without'); assert re.search(r'never jointly +(\d+)',o)[1]=='28'
# 5 sandwich, standing rail
o=sp.run(['python3','explore.py'],capture_output=True,text=True).stdout; assert 'violations 0' in o and 'noise: True' in o and 'exact: True' in o; print('5',o.strip().replace('\n',' | '))
# 6 class flips: F(6-m)=F(m)
F=lambda m:(m+1)//3%2; assert all(F(6-m)==F(m) for m in range(7)); print('6 the toggle is unchanged when all six neighbours are flipped')
print('all as expected')
