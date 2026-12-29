import itertools
from collections import defaultdict
# Theorem 4 as worded: RAIL-S with place 1 exchangeable. Everything known except U, spares = digits of cells 1 and 2
w=[(1,0),(0,1),(0,-1),(-1,0),(0,0)];g=[[w[(j-k)%5] for j in range(5)] for k in range(4)]
C=[z for z in itertools.product(range(3),repeat=10) if not any(sum(g[k][j][0]*z[2*j+1]-g[k][j][1]*z[2*j] for j in range(5))%3 for k in range(4))]
fam=[z for z in C if z[:4]==(0,0,0,0)];U=lambda z:(sum(z[0::2])%3,sum(z[1::2])%3)
print('contents with cells 1,2 known:',len(fam),'different U:',len({U(z) for z in fam}))
for kind in(0,1):
    d=defaultdict(set)
    for z in fam:
        # exchange known cell r at place 1: repair shows r-c1 (known), restores; also an asking ride over the block with r in place 1
        for r in [(1,2)]:
            syn=tuple(sum(g[k][j][0]*(r if j==0 else z[2*j:2*j+2])[1]-g[k][j][1]*(r if j==0 else z[2*j:2*j+2])[0] for j in range(5))%3 for k in range(4))
            s=sum((r if j==0 else z[2*j:2*j+2])[kind] for j in range(5))%3
            d[syn,s].add(U(z))
    print('  after exchange, repair facts and one asking ride: values of U left',{len(v) for v in d.values()})
# plain RC + 7-cell block, q=2: no repair rule; ask all cells in one direction late, correct on paper
H=[[(j+1)>>b&1 for j in range(7)] for b in range(3)]
code=[c for c in itertools.product((0,1),repeat=7) if all(sum(h[i]*c[i] for i in range(7))%2==0 for h in H)]
bad=n=0
def dec(y):
    s=sum((sum(H[b][i]*y[i] for i in range(7))%2)<<b for b in range(3)); y=list(y)
    if s: y[s-1]^=1
    return sum(y)%2
for x in code:
    for p in code:
        for j in range(7):
            for a,b in itertools.product((0,1),repeat=2):
                X=list(x);P=list(p);X[j]^=a;P[j]^=b
                bad+=(dec(X)!=sum(x)%2)+(dec(P)!=sum(p)%2);n+=2
print('RC with a 7-cell block, one shift anywhere, late question x or p, no repair rule: cases',n,'wrong',bad)
# limit there: every way of asking the seven cells once (3^7), contents all: rank count over F2
def rk(M):
    M=[int(''.join(map(str,v)),2) for v in M];r=0
    while M:
        v=M.pop()
        if v: r+=1;l=v&-v;M=[m^v if m&l else m for m in M]
    return r
S=[sum(([0,h[i]] for i in range(7)),[]) for h in H]+[sum(([h[i],0] for i in range(7)),[]) for h in H]
Xf=[1,0]*7;Pf=[0,1]*7;mx=0
for ws in itertools.product(((1,0),(0,1),(1,1)),repeat=7):
    F=[[0]*(2*i)+list(ws[i])+[0]*(12-2*i) for i in range(7)]
    mx=max(mx,2-(rk(S+F+[Xf,Pf])-rk(S+F)))
print('most digits of U that become facts there, all 3^7 ways of asking:',mx)
