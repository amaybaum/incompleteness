# Independent check of the complete two-sided device with literal cubes and sets of sites (no code shared with the search).
import itertools, random, sys, re
CUBES=[]
for x in range(5):
    for y in range(3):
        for z in range(3):
            v=[(x+i,y+j,z+k) for i in(0,1) for j in(0,1) for k in(0,1)]
            CUBES.append(((x,y,z),v,frozenset(p for p in v if sum(p)%2),frozenset(p for p in v if sum(p)%2==0)))
def sl(x,m): return {(x,j//4,j%4) for j in range(16) if m>>j&1}
def flipmask(m,t):
    r=0
    for j in range(16):
        if m>>j&1:
            y,z=j//4,j%4
            if t&1:y=3-y
            if t&2:z=3-z
            r|=1<<(4*y+z)
    return r
def tick(s):
    n=set();o=0
    for q,v,a,b in CUBES:
        if a<=s or b<=s:
            n^=set(v); o|=q==(2,1,1)
    return n,int(o)
# slices 0..5 : source/check left, D, M | M', D', source/check right. output cube between slices 2 and 3
def parse(fn):
    out=[];cur=None
    for l in open(fn):
        w=l.split()
        if l.startswith('start'): cur=None if 'COMMON' not in l else dict(type=int(w[3]),C=int(w[5],16),D=int(w[7],16),M=int(w[9],16))
        elif cur is not None:
            if w[0]=='FLIPS':cur['flips']=[int(i) for i in w[1:]]
            if w[0]=='IDLE':
                i=w.index('|');cur['idle']=[flipmask(int(m,16),cur['type']) for m in w[1:i]]+[int(m,16) for m in w[i+1:]]
            if w[0]=='PERIOD':cur['P'],cur['R']=int(w[1]),int(w[3])
            if w[0]=='WORD0':cur['w0']=[int(m,16) for m in w[1:]]
            if w[0]=='WORD1':cur['w1']=[int(m,16) for m in w[1:]];out.append(cur)
    return out
def run(d,side,site,A,B,trace=False):
    t=d['type'];CL=d['C'];CR=flipmask(d['C'],t)
    if side=='L':CL^=1<<site
    if side=='R':CR=flipmask(d['C']^(1<<site),t)
    s=sl(0,CL)|sl(1,d['D'])|sl(2,d['M'])|sl(3,flipmask(d['M'],t))|sl(4,flipmask(d['D'],t))|sl(5,CR)
    s,_=tick(s)
    def feed(s,l,r): return {p for p in s if 0<p[0]<5}|sl(0,flipmask(l,t))|sl(5,r)
    for m in d['idle']: s,_=tick(feed(s,m,m))
    res=[];st=[]
    for a,b in zip(A,B):
        st.append(frozenset(p for p in s if 0<p[0]<5)); x=None
        for k in range(d['P']):
            s2=feed(s,(d['w0'],d['w1'])[a][k],(d['w0'],d['w1'])[b][k]); s,o=tick(s2)
            if k==d['R']: x=o
        res.append(x)
    st.append(frozenset(p for p in s if 0<p[0]<5))
    return res,st
if __name__=='__main__':
    ds=parse(sys.argv[1]);lim=int(sys.argv[2])
    for n,d in enumerate(ds[:lim],1):
        ok=tot=0;bad={};states={'L':set(),'R':set()}
        for side in 'LR':
            for j in range(16):
                g=0
                for bits in itertools.product((0,1),repeat=4):
                    A,B=bits[:2],bits[2:];r,st=run(d,side,j,A,B);want=list(B if side=='L' else A);g+=r==want
                    if j in d['flips']:states[side].update(st)
                ok+=g;tot+=16
                if g<16:bad[(side,j)]=g
        clean=[run(d,'',0,b[:2],b[2:])[0]==[b[0]&b[2],b[1]&b[3]] for b in itertools.product((0,1),repeat=4)]
        eq=[run(d,'',0,b,b)[0]==list(b) for b in itertools.product((0,1),repeat=2)]
        rnd=random.Random(7);long=0
        for side in 'LR':
            for j in d['flips']:
                A=[rnd.randint(0,1) for _ in range(40)];B=[rnd.randint(0,1) for _ in range(40)];long+=run(d,side,j,A,B)[0]==(B if side=='L' else A)
        print(f"start {n} type {d['type']}: damaged cases right {ok}/{tot}; recognised flips per side {len(d['flips'])}; failing (side,site):cases right {bad}; clean AND {sum(clean)}/16, clean equal copies {sum(eq)}/4; 40-cycle runs right {long}/{2*len(d['flips'])}; receiver states at cycle starts L {len(states['L'])} R {len(states['R'])}")
