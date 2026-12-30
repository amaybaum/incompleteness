# all signed permutations of the 16 entries with copy + Z1, tested on all words (orbits of the 36 definite product starts)
import itertools,sys
from fractions import Fraction
I='1xpy'; idx={(a,b):4*I.index(a)+I.index(b) for a in I for b in I}
nm={v:k for k,v in idx.items()}
def G(k): return idx[(k[0],k[1])]
def starts():
    for i in (1,2,3):
        for j in (1,2,3):
            for a in (1,-1):
                for b in (1,-1):
                    s=[0]*16; s[0]=1; s[4*i]=a; s[j]=b; s[4*i+j]=a*b; yield tuple(s)
ST=list(starts())
def ok(s):
    for i in (1,2,3):
        for j in (1,2,3):
            A,B,D=s[4*i],s[j],s[4*i+j]
            if min(1+A+B+D,1+A-B-D,1-A+B-D,1-A-B+D)<0: return False
    return True
# law: M[row]=(col,sign): new entry row = sign*old entry col
def app(M,s): return tuple(g*s[c] for c,g in M)
fix={'11':'11','x1':'x1','1x':'xx','xx':'1x','1p':'1p','p1':'pp','pp':'p1'}
Z1=len(sys.argv)<2
if not Z1: fix={k:v for k,v in fix.items() if 'p' not in k}
M=[None]*16; used=set()
for r,c in fix.items(): M[G(r)]=(G(c),1); used.add(G(c))
rows=[r for r in range(16) if M[r] is None]; cols=[c for c in range(16) if c not in used]
rows.sort(key=lambda r: (r//4!=0 and r%4!=0))
from functools import lru_cache
@lru_cache(None)
def trip(a,b,c):
    for s in ST:
        A,B,D=a[1]*s[a[0]],b[1]*s[b[0]],c[1]*s[c[0]]
        if min(1+A+B+D,1+A-B-D,1-A+B-D,1-A-B+D)<0: return False
    return True
def okpart(M,r):
    i,j=r//4,r%4
    for a in ((i,) if i else (1,2,3)):
        for b in ((j,) if j else (1,2,3)):
            x,y,z=M[4*a],M[b],M[4*a+b]
            if x and y and z and not trip(x,y,z): return False
    return True
one=[]
def rec(k,left):
    if k==len(rows): one.append(tuple(M)); return
    for c in left:
        for g in (1,-1):
            M[rows[k]]=(c,g)
            if okpart(M,rows[k]): rec(k+1,[z for z in left if z!=c])
            M[rows[k]]=None
rec(0,cols)
print('rows free',len(rows),'; survive one contact:',len(one),flush=True)
def turn(cell,sg):
    P={0:(0,1),1:(2,1),2:(1,1),3:(3,sg)}
    T=[None]*16
    for a in range(4):
        for b in range(4):
            if cell==1: q,g=P[a]; T[4*a+b]=(4*q+b,g)
            else: q,g=P[b]; T[4*a+b]=(4*a+q,g)
    return T
SW=[(4*(r%4)+r//4,1) for r in range(16)]
def words(gens,cap=5000):
    seen=set(ST); fr=list(ST)
    while fr:
        n=[]
        for s in fr:
            for M in gens:
                t=app(M,s)
                if t not in seen:
                    if not ok(t): return None
                    seen.add(t); n.append(t)
        fr=n
        if len(seen)>cap: return -1
    return len(seen)
res=[]
for M1 in one:
    for s1 in (1,-1):
        for s2 in (1,-1):
            n=words([M1,turn(1,s1),turn(2,s2)])
            if n:
                n2=words([M1,turn(1,s1),turn(2,s2),SW]) if s1==s2 else None
                res.append((M1,s1,s2,n,n2))
print('survive all words of copy and turns on two cells:',len(res))
if len(res)<60:
  for M1,s1,s2,n,n2 in res:
    print('turn signs',s1,s2,'reached states',n,'with exchange of cells',n2,' '.join('%s<-%s%s'%(''.join(nm[r]),'-' if M1[r][1]<0 else '',''.join(nm[M1[r][0]])) for r in rows))
