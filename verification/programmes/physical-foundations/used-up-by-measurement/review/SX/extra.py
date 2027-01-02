import itertools,collections,random,sys,os
P=itertools.product; B=(0,1)
# 1. one-to-one copying contact k(source,target,sink cell): source keeps q and takes the cell's old content as p; target mark += q; p goes to the cell.
#    The cells hold UNKNOWN noise e. Bell run with notes on blanks (mark 0), all hidden bits and noise counted.
def k(a,b,e): return (a[0],e),(b[0]^a[0],b[1]),a[1]
S=0; exact=True; res={}
for x,y in P(B,B):
    for r,u,v,e1,e2,e3 in P(B,repeat=6):
        a=(r,r); b=(r,r^x)
        if x: a=(a[1],a[0])
        if y: b=(b[1],b[0])
        a,na,_=k(a,(0,u),e1); b,nb,w=k(b,(0,v),e2); b,nb2,_=k(b,(0,0),e3)
        exact&= na[0]==a[0] and nb[0]==b[0]==nb2[0]
        S+=(-1)**(x&y)*(-1)**(na[0]^nb[0])/64
        res.setdefault((x,y),collections.Counter())[nb[0],w]+=1           # note and sink cell of B
print('k with unknown noise in the sink cells: copies exact and repeatable:',exact,', S =',S)
print('   B asks q, reads note and sink: A asks q:',dict(res[0,0]),'; A asks p:',dict(res[1,0]))
# a station on the path: the cell meets a carrier pair of wholly unknown contents, same contact; afterwards the source's hidden bit IS the caught p
print('   station with unknown contents shows the sink bit:',all(k((g,h),(c,d),w)[0][1]==w for g,h,c,d,w in P(B,repeat=5)))
# 2. L*: copying a used value onto a FRESH carrier (which stays able to decide) is the same as deciding twice
sys.path.insert(0,sys.argv[1]); from law import *
def run(x,act):
    c=collections.Counter()
    for d0,dA in P(range(4),repeat=2):
        w=Coarse([(0,2,(0,0)),(1,3,(0,0)),(4,6,(0,0)),(5,7,(0,0)),(8,9,(0,0)),(10,11,(0,0))])
        v1=table(x,w.g[4],d0); w.put(4,6,v1); m=v1            # its value is copied onto a fresh carrier m
        if act: w.put(0,1,dA)
        v=table(x,w.g[2],m) if w.p[2]==3 else m; c[v1,v]+=1
    return c
for x in (3,4):
    a,b=run(x,0),run(x,1); print('L*, used value copied onto a fresh carrier, x',x,': difference of B\'s lists',F(sum(abs(a[z]-b[z]) for z in set(a)|set(b)),32))
# 3. the line's one history with ALL hidden bits free (the line uses one common u for twelve of them)
sys.argv=[sys.argv[0]]+sys.argv[2:]
import io,contextlib
sys.path.insert(0,sys.argv[1]); sys.path.insert(0,os.path.dirname(os.path.abspath(sys.argv[1])))
with contextlib.redirect_stdout(io.StringIO()): from zworld import W
class Z(W):
    def T(s,c,i):
        s.used(c,0)
        if s.c[c][0]: s.H(i)
        s.c[c][1]=0
def history(x,y,r,r2,u):
    w=Z([(r,r),(r,r),(x,u[0]),(y,u[1]),(0,u[2]),(0,u[3]),(1,u[4]),(0,u[5]),(0,u[6]),(0,0),(0,0),(r2,r2),(r2,r2),(0,u[7]),(0,u[8]),(0,u[9]),(0,u[10])],[(0,1,1),(11,12,1)])
    w.K(6,7);w.T(2,0);w.K(0,4);w.T(3,1);w.K(1,5);w.K(3,15);w.K(5,16);w.H(3);w.K(9,3);w.T(5,3);f=w.c[3][0];w.T(3,12);w.K(12,14);w.K(11,13);w.K(7,8)
    a,b=w.c[4][0],w.c[5][0]
    return a,b,w.c[6][0]==w.c[7][0]==w.c[8][0]==1 and (w.c[15][0],w.c[16][0])==(y,b) and f==(y&b) and w.c[13][0]==w.c[14][0]
S=0;ok=True;n=0
for x,y in P(B,B):
    for r,r2 in P(B,B):
        for u in P(B,repeat=11):
            a,b,g=history(x,y,r,r2,u); ok&=g; n+=1; S+=(-1)**((x&y)+(a^b))/8192
print('the line\'s history, all hidden bits free (carrier 9, used as an empty, known 0):',n,'starts, S',S,', all side conditions',ok)
