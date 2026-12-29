# CRIT, own code from the text of BUILD/REPORT.md. RAIL limit by plain counting on ALL 729 contents.
import numpy as np, itertools, sys
from collections import Counter
q=3
word=[(1,0),(0,1),(0,-1),(-1,0),(0,0)]         # X Z Z^-1 X^-1 1
g=[[word[(j-k)%5] for j in range(5)] for k in range(4)]
allz=np.array(list(itertools.product(range(3),repeat=10)),dtype=np.int64)
def add(k,j,x,p): a,b=g[k][j]; return a*p-b*x
S=np.stack([sum(add(k,j,allz[:,2*j],allz[:,2*j+1]) for j in range(5))%3 for k in range(4)])
A=allz[(S==0).all(0)]; x=A[:,0::2];p=A[:,1::2]; U=(x.sum(1)%3)*3+p.sum(1)%3
print('contents',len(A),'U counts',np.bincount(U))
D=[(1,0),(0,1),(1,1),(1,2)]
def left(facts):   # facts: list of arrays; fewest and most values of U left over the histories
    c=np.zeros(len(A),np.int64)
    for f in facts:
        c=c*3+f%3
        if len(facts)>30: c=np.unique(c,return_inverse=True)[1]
    t=np.unique(c*9+U); n=np.unique(t//9,return_counts=True)[1]; return n.min(),n.max()
def ride(k,cells,h0=0): return (h0+sum(add(k,j,x[:,j],p[:,j]) for j in cells))%3
def ask5(ws): return [ (D[w][0]*x[:,j]+D[w][1]*p[:,j])%3 for j,w in enumerate(ws)]
base=Counter(left(ask5(ws)) for ws in itertools.product(range(4),repeat=5)); print('five tokens, all 1024 ways, no illegal rider:',dict(base))
print('E1 a rider on board at the start on cell j with f=j (so that it leaves with f=5 after cells j+1..5), then five tokens')
for j in range(1,5):
    c=Counter()
    for k in range(4):
        best=min(left([ride(k,range(j,5))]+ask5(ws)) for ws in itertools.product(range(4),repeat=5)); c[(k+1,best)]+=1
    print('  starts on cell',j,'kind -> (fewest,most) values of U left',dict(c))
print('E2 one wrong counter: rider kind k shows its part sum of cells 1..i (f set to 5), then five tokens')
ok=tot=0
for i in range(1,5):
    for k in range(4):
        best=min(left([ride(k,range(i))]+ask5(ws)) for ws in itertools.product(range(4),repeat=5)); tot+=1; ok+=best[1]==1
        if best[1]>1: print('   not broken: kind',k+1,'prefix',i,best)
print('  U fully known in',ok,'of',tot,'(kind, place)')
for j in range(5):
    best=min(left([x[:,j],p[:,j]]+[a for i,a in enumerate(ask5(ws)) if i!=j]) for ws in itertools.product(range(4),repeat=5))
    print('  m of the unread cell',j+1,'set to 1 by a fault: x,p facts, four tokens for the rest ->',best)
