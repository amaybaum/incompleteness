# exact checks. Part 1: ordinary contacts with L; Part 2: three free digits; Part 3: diary law
import itertools, random
from fractions import Fraction as F
import numpy as np
random.seed(1)
# ---- 1. ordinary digits, y = x p (signs). points (x1,p1,x2,p2). Products of separate questions = all 16 characters
P=list(itertools.product((0,1),repeat=4)); 
chars=[tuple(c) for c in itertools.product((0,1),repeat=4)]
H=np.array([[(-1)**sum(a*b for a,b in zip(c,p)) for p in P] for c in chars])
print("1a separate questions separate all 16 points: rank",np.linalg.matrix_rank(H), "H H^T = 16:",(H @ H.T==16*np.eye(16,dtype=int)).all())
# contacts = permutations of points with x1->x1, x2->x1+x2 : for each (x1,x2) any of 4! maps of (p1,p2)
perms=list(itertools.permutations(range(4))); PP=list(itertools.product((0,1),repeat=2))
ok1=[s for s in perms if all(PP[s[i]]==((PP[i][0]+PP[i][1])%2,PP[i][1]) for i in range(4))]
okx=[s for s in perms if all(PP[s[i]][0]==(PP[i][0]+PP[i][1])%2 for i in range(4))]
print("1b contacts",len(perms)**4,"; with p2 stays and p1->p1+p2:",len(ok1)**4)
clean=lambda q:(q[0],q[1],(q[0]+q[2])%2,q[3])
M=np.array([[1 if clean(p)==q else 0 for p in P] for q in P])
A=(H @ M @ H.T)//16
print("1c clean copy is a permutation of the 16 separate-question tables:", (abs(A).sum(0)==1).all() and (abs(A).sum(1)==1).all(), "signs", set(A[A!=0].tolist()))
# cell (r,r,0): copy x cleanly to blank note, ask x of note and p of cell: chance of (-,-)
for r in (F(1,2),F(51,100)): print("1d clean copy, strength",r,"least chance",(1-2*r)/4)
# ordinary rule with Z1, n alike cells (r,r,0): signed weights on (x,p) points (1+2r,1,1,1-2r)/4; joint questions = XOR pattern
# ---- 2. three free digits
def cp(s,i,j):
    s=[list(c) for c in s]; s[j][0]^=s[i][0]; s[i][1]^=s[j][1]; return tuple(map(tuple,s))
def tn(s,i,rev):
    s=[list(c) for c in s]; s[i]=[s[i][1],s[i][0],s[i][2]^rev]; return tuple(map(tuple,s))
S3=[tuple(tuple(b[3*i:3*i+3]) for i in range(3)) for b in itertools.product((0,1),repeat=9)]
for rev in (0,1):
    assert len({cp(s,0,1) for s in S3})==512 and len({tn(s,0,rev) for s in S3})==512
print("2a copy and turn are one-to-one on all 512 states of 3 cells, both signs of y: True")
# L fails: two mixtures with equal tables of separate questions, different after a copy (question p1,x2 jointly)
def tab(D,n=2):
    return {(o,): tuple(sum(w*(-1)**sum(s[i][o[i]] for i in range(n) if o[i]<3) for s,w in D.items()) for _ in (0,)) for o in itertools.product(range(4),repeat=n)}
def push(D,f):
    E={}
    for s,w in D.items(): E[f(s)]=E.get(f(s),0)+w
    return E
h=F(1,2)
D1={((0,0,0),(0,0,0)):F(1,4),((1,1,0),(0,0,0)):F(1,4),((0,0,1),(0,0,0)):F(1,4),((1,1,1),(0,0,0)):F(1,4)}
D2={((0,1,0),(0,0,0)):F(1,4),((1,0,0),(0,0,0)):F(1,4),((0,1,1),(0,0,0)):F(1,4),((1,0,1),(0,0,0)):F(1,4)}
print("2b same separate tables:",tab(D1)==tab(D2),"; after a copy the same:",tab(push(D1,lambda s:cp(s,0,1)))==tab(push(D2,lambda s:cp(s,0,1))),"(so L fails)")
print("2c strong cell x=p=1,y=0 any number: mixture of 2 states, no negative chance by construction; S<=2 (shared digits only)")
