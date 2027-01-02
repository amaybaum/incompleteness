import random,itertools,sys
from math import e as EE,log
q=3
D=[(1,0,0),(-1,0,0),(0,1,0),(0,-1,0),(0,0,1),(0,0,-1),(0,0,0)]
OP=[1,0,3,2,5,4]
add=lambda a,b,s=1:tuple(u+s*v for u,v in zip(a,b))
# light: [pos,dir,g,h]   body: [pos,u,phase,kind,c,x,p]
def groups(L,B):
    at={}
    for i,l in enumerate(L):at.setdefault(l[0],[[],[]])[0].append(i)
    for i,b in enumerate(B):
        if b[0] in at:at[b[0]][1].append(i)
    return [(v[0][0],v[1][0]) for v in at.values() if len(v[0])==1 and len(v[1])==1]
def contact(L,B,rev=False):
    m=groups(L,B)
    for i,j in m:
        l,b=L[i],B[j]
        if b[3]=='M':l[1]=OP[l[1]];continue
        if not rev:
            b[4]=(b[4]+b[5])%q;b[6],l[3]=l[3],b[6]
            if b[3]=='T':b[5],b[6]=b[6],-b[5]%q
        else:
            if b[3]=='T':b[5],b[6]=-b[6]%q,b[5]
            b[6],l[3]=l[3],b[6];b[4]=(b[4]-b[5])%q
    return m
def fold(p,ring):return p if not ring else (p[0],p[1],p[2]%ring)
def step(L,B,ring=0):
    m=contact(L,B)
    for l in L:l[0]=fold(add(l[0],D[l[1]]),ring)
    for b in B:
        if b[2]:b[0]=fold(add(b[0],D[b[1]]),ring)
        b[2]^=1
    return m
def back(L,B):
    for b in B:
        b[2]^=1
        if b[2]:b[0]=add(b[0],D[b[1]],-1)
    for l in L:l[0]=add(l[0],D[l[1]],-1)
    contact(L,B,True)
def e1(R):
    bad=met=0
    for _ in range(300):
        rp=lambda s:tuple(R.randint(-s,s) for _ in range(3))
        L=[[rp(2),R.randrange(6),R.randrange(q),R.randrange(q)] for _ in range(14)]
        B=[[rp(2),R.randrange(7),R.randrange(2),R.choice('KTM'),R.randrange(q),R.randrange(q),R.randrange(q)] for _ in range(12)]
        s=[l[:] for l in L],[b[:] for b in B]
        for _ in range(20):met+=len(step(L,B))
        for _ in range(20):back(L,B)
        bad+=(L,B)!=s
    print('E1 crowds not undone:',bad,'of 300; contacts',met)
def e2():
    # sideways only |r| matters: walk on (r,z); every walk, no pruning except the cone that is still able to meet
    def run(r,a,f,H=24,show=False):
        S={(r,a)};ph=f
        for s in range(H+1):
            if (0,s) in S:return True
            if ph:S|={(abs(x+d),z+e) for x,z in S for d,e in((1,0),(-1,0),(0,1),(0,-1))}
            ph^=1
        return False
    W=[];n=0
    for r in range(9):
        for a in range(-6,17):
            for f in(0,1):
                n+=1
                if run(r,a,f)!=(a>=0 and r<=(a+f)//2):W.append((r,a,f))
    print('E2 starts',n,'against the formula, wrong:',len(W),W[:5])
def e3(R,far=False):
    ret=out=0
    for _ in range(200):
        r0=4;B=[];L=[]
        while len(B)<14:
            p=tuple(R.randint(-r0,r0) for _ in range(3))
            if sum(map(abs,p))<=r0:B.append([p,R.randrange(7),R.randrange(2),R.choice('KTM'),0,0,0])
        while len(L)<25:
            p=tuple(R.randint(-2,2) for _ in range(3))
            if sum(map(abs,p))<=r0:L.append([p,R.randrange(6),0,0])
        if far:
            for d in range(6):B.append([tuple(12*v for v in D[d]),6,0,'M',0,0,0]);
            for y in range(-2,3):
                for z in range(-2,3):B.append([(12,y,z),6,0,'M',0,0,0])
        gone=set()
        for t in range(120):
            for i,l in enumerate(L):
                # outside the ball and moving away: the far mirrors are not counted in the ball
                if sum(map(abs,l[0]))>r0+(t+1)//2:gone.add(i)
            for i,j in groups(L,B):ret+=i in gone and j<14
            step(L,B)
        out+=len(gone)
    print('E3',('CONTROL mirrors outside' if far else 'all bodies in the ball'),': cells that left',out,'; later contacts with a body of the ball',ret)
def e4():
    def run(extra,ring=0,T=60,gap=2,n=6,late=()):
        res={}
        for x,p in itertools.product(range(q),repeat=2):
            for hs in itertools.product(range(q),repeat=3):
                L=[[(0,0,-1-gap*i),4,0,(hs+(0,)*n)[i]] for i in range(n)]
                L+=[list(l) for l in late]
                if ring:
                    for l in L:l[0]=fold(l[0],ring)
                B=[[(0,0,0),6,0,'K',0,x,p]]+[list(b) for b in extra]
                hist=[]
                for t in range(T):
                    step(L,B,ring);hist.append(tuple(b[4] for b in B))
                # the hidden digits of the supply h are unknown to all; the facts of all bodies are known
                res.setdefault((tuple(hist)),set()).add((x,p))
        w=max(len(v) for v in res.values());return 'contents left per history: %d'%w
    print('E4 nobody ahead:',run([]))
    print('   body behind and beside:',run([[(0,0,-9),4,1,'T',0,0,0],[(1,0,0),4,1,'T',0,0,0]]))
    for h in(1,2,7,20):print('   T-body on the line at height',h,':',run([[(0,0,h),6,0,'T',0,0,0]]))
    print('   T-body starts beside the line, r=3, height 5, walks in:',run([[(3,0,5),1,1,'T',0,0,0]],gap=1,n=9),'; with one more cell that meets it afterwards:',run([[(3,0,5),1,1,'T',0,0,0]],late=[[(-1,0,-2),4,0,0]]))
    for H in(5,15):
        print('   mirror ahead at',H,'and T-body behind the record:',run([[(0,0,H),6,0,'M',0,0,0],[(0,0,-20),6,0,'T',0,0,0]],T=100))
    for r in(16,24):print('   ring of',r,', T-body behind the record, time',r-8,':',run([[(0,0,r-15+7),6,0,'T',0,0,0]] if 0 else [[(0,0,r//2+4),6,0,'T',0,0,0]],ring=r,T=8),'; time',2*r,':',run([[(0,0,r//2+4),6,0,'T',0,0,0]],ring=r,T=2*r))
def e5():
    b=1
    def T(N,R0,al,eps=.01):
        def le(t): # natural log of the error of Theorem C, q=2
            R=R0+al*t;lA=(R+b)*log(2)
            k1=lA+log(t)+log(lA);k2=log(max(1,log(8*EE)+N*log(2)+log(t)+lA))
            k=max(k1,k2)+(.7 if abs(k1-k2)<1 else 0)
            return 1+k+1.5*log(t)+(R+2*b-N)/2*log(2)
        lo,hi=0.,200.
        if le(2)>log(eps):return 0
        for _ in range(80):
            m=(lo+hi)/2
            if le(EE**m)<=log(eps):lo=m
            else:hi=m
        return EE**lo
    print('E5 steps until the bound of Theorem C reaches 1 % (q=2, R0=40)')
    for al in(0,.001,.1,1,4):print('   memory grows',al,'per step:',' '.join('N=%d: %.3g'%(N,T(N,40,al)) for N in(200,300,400,800)))
def e6():
    # ring of length L, bodies in [-r0,r0]: first tick at which a cell sent up can meet a body again
    for L in(50,100,200):
        r0=4;o=[]
        for v in(0,1):
            t=0
            while True:
                t+=1;b=r0+(t//2 if v else 0)
                if t>b and t>=L-b:break
            o.append(t)
        print('E6 ring',L,': back at a resting ball after',o[0],', at a spreading one after',o[1])
    # one-site rule: kinds fresh/used x digit x body state; count one-to-one rules in which fresh becomes used and used is left alone
    n=ok=re=0
    for m in(1,2):
        S=[(k,b) for k in'FU' for b in range(m*2)]
        for P in itertools.permutations(S):
            f=dict(zip(S,P))
            if any(f[s][0]=='U' for s in S if s[0]=='F'):
                n+=1;ok+=all(f[s][0]=='U' for s in S if s[0]=='U')
    print('E7 one-to-one site rules that mark a cell as used:',n,'; of these with a mark that no body can take off:',ok)
    # MODEL: distances grow by the factor 1+H per tick; own distance D now (of a mirror that rests in the expanding space)
    for H in(.01,.001):
        def far(back):
            lo,hi=0.,4/H
            for _ in range(60):
                D=(lo+hi)/2;gap=D;s=1.;ok=False;leg=0
                pos=0.;t=0
                while s<1e9:
                    pos+=1/s;s*=1+H
                    if pos>=(2*D if back else D):ok=True;break
                if ok:lo=D
                else:hi=D
            return lo*H
        print('E8 MODEL growth',H,': catcher at rest reached up to %.3f/H, mirror sends back up to %.3f/H'%(far(False),far(True)))
R=random.Random(9)
e1(R);e2();e3(R);e3(R,True);e4();e5()
e6()
for d in(5,20):
    B=[[(0,0,0),6,0,'M',0,0,0],[(0,0,d),6,0,'M',0,0,0]];L=[[(0,0,z),k,0,R.randrange(q)] for z in range(d) for k in(4,)]+[[(0,0,z),5,0,R.randrange(q)] for z in range(1,d+1)]
    s0=[l[:] for l in L]
    # cells that sit on a mirror at the start are given as they arrive
    L[0][1]=5;L[-1][1]=4;s0=[l[:] for l in L]
    for _ in range(2*d):step(L,B)
    print('E9 two mirrors',d,'apart keep',len(L),'cells, all back after 2d ticks:',L==s0)
