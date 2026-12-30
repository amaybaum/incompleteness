import sys;sys.path.insert(0,sys.argv[1])
import io,contextlib
with contextlib.redirect_stdout(io.StringIO()):
    from chk import *
for sg,eps in[((-1,-1,1,1),1),((-1,-1,-1,1),-1)]:
    s=prod(cell('P'),cell('X'),cell('P'));m=M(*sg)
    for a in((0,1),(0,2),(0,1)): s=C(s,m,*a)
    print('line4 final: 3-cell min',mn(s),'2-cell min',mn(s[:,:,0]))
# necessity of each of four rows: CNOT followed by dephasing of one cell
q=M(1,1,-1,1)
def D_(keep): return np.diag([1.,*[1. if k==keep else 0. for k in 'XPY']])
I=np.eye(4)
for name,after in [('drop X1',np.kron(D_('P'),I)),('drop P1',np.kron(D_('X'),I)),('drop X2',np.kron(I,D_('P'))),('drop P2',np.kron(I,D_('X')))]:
    m=after @ q
    ok={r:bool((m[ix[r]]==np.eye(16)[ix[pi[r]]]).all()) for r in['XI','IX','PI','IP','XX','PP']}
    print(name,ok,orbit([lambda s:C(s,m,0,1),lambda s:C(s,m,1,0)],T(-1)))
# exact A: random non-negative tables check of covariance form
rng=np.random.default_rng(1);bad=0
for _ in range(20000):
    ab=rng.dirichlet(np.ones(4)*.3).reshape(2,2);sg=np.array([1,-1]);G=np.zeros((2,2,2))
    for t in range(2):
        for tt in range(2):
            b=rng.choice([-1,1],size=(2,2)) if rng.random()<.5 else rng.uniform(-1,1,(2,2))
            G[0,t,tt]=(ab*b*sg[:,None]).sum();G[1,t,tt]=(ab*b*sg[None,:]).sum()
    v=G[0].sum()+(G[1]*np.array([[1,-1],[-1,1]])).sum(); bad=max(bad,v)
print('max of sum G0 + alt sum G1 (bound 4):',bad)
