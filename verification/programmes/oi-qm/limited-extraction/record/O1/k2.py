import random, copy, itertools, sys
from ri import *
def machine(U,holds,period=16,N=4,o=10,ncatch=None,m0=0,light=True,ahead=False,extra=()):
    # U: list of (x,p); carrier j reaches O=(0,0) at t_j=2+period*j, light reaches O holds[j] later
    J=len(U); ncatch=J+1 if ncatch is None else ncatch; W=[P((0,0),x=m0,tag='M')]
    for i in range(N): W.append(P((o+5*i,0),x=1,tag='body'))
    for i in range(N-1): bond(W,1+i,2+i,0)
    e=o+5*(N-1)
    for k in range(1,ncatch+1): W.append(P((e+2*k,0),x=1,tag='catch'))
    for j,(x,p) in enumerate(U):
        t=2+period*j; W.append(P((-2*t,0),(2,0),x,p,tag=f'car{j}'))
        if light: W.append(P((0,-4*(t+holds[j])),(0,4),0,None,tag=f'light{j}'))
    W+=list(extra); return W
def expect(U,m0=0):
    m=m0; f=[]
    for x,p in U: m=p if m else x; f.append(m)
    return f
def run(U,holds,opt=(),**k):
    W=machine(U,holds,**k); J=len(U); T=2+16*J+40; e=cons(W); hist=[]; lights=[i for i,q in enumerate(W) if q.tag.startswith('light')]
    for t in range(T): hist.append(visible(W,lights)); step(W,opt)
    hist.append(visible(W,lights)); assert cons(W)==e
    return W,hist
def facts(W,J): return [next(q for q in W if q.tag==f'car{j}').x for j in range(J)]
def body(W): B=[q for q in W if q.tag=='body']; return [q.z for q in B], all(q.r==[0,0]==q.l for q in B)
def check(U,holds,**k):
    W,h=run(U,holds,**k); f=expect(U); z,cold=body(W); s=2*sum(f[:-1])   # the last fact still rests at O
    return facts(W,len(U))==f and z==[(10+s+5*i,0) for i in range(len(z))] and cold and [q for q in W if q.tag==f'car{len(U)-1}'][0].z==(0,0)
if __name__=='__main__':
    sys.stdout.reconfigure(line_buffering=True)
    C=[(0,0),(0,1),(1,0),(1,1)]; r=random.Random(2); n=bad=0; H=collections.Counter(); 
    for U in itertools.product(C,repeat=4):
        ho=[3,7,1,10]; n+=1; W,h=run(list(U),ho); H[hash(tuple(h))]+=1; f=expect(U); z,cold=body(W); bad+=not(facts(W,4)==f and cold and z==[(10+2*sum(f[:-1])+5*i,0) for i in range(4)])
    print('ALL',n,'contents, 4 runs in a row: wrong',bad,'| different visible histories',len(H),'class sizes',set(H.values()))
    U=[r.choice(C) for _ in range(25)]; ho=[r.randint(1,11) for _ in U]; W,h=run(U,ho); print('25 runs in a row right:',check(U,ho),'body moved',body(W)[0][0][0]-10,'facts',sum(expect(U)[:-1]))
    bad=sum(facts(run(list(U),[3]*3,light=False)[0],3)!=expect(U) or body(run(list(U),[3]*3,light=False)[0])[0][0][0]!=10+2*sum(expect(U)[:-1]) for U in itertools.product(C,repeat=3)); print('CONTROL no light: wrong',bad,'of 64; pairs still full (no fact):',all(q.p is not None for q in run([C[1]]*3,[3]*3,light=False)[0] if q.tag[:3]=='car'))
    W=[facts(run(list(U),[3]*3,('nodecision',))[0],3)==[u[0] for u in U] for U in itertools.product(C,repeat=3)]; print('CONTROL decision removed: always x is read, never p:',all(W))
    # somebody ahead of the waste, on the light's column: S at (0,8). A turner comes along row 8, then a second light in column 8
    out={}
    for x,p in C:
        S=P((0,8),x=0,tag='S'); T=P((-40,8),(2,0),x=1,tag='T')            # T meets S at step 20 (waste of run 1 passes at 2+3+2=7)
        L2=P((8,8-4*24),(0,4),x=0,tag='light2')                           # S, turned, moves on with speed 2: at (8,8) at step 24
        W=machine([(x,p)],[3],extra=[S,T,L2])
        for t in range(40): step(W)
        s=[q for q in W if q.tag=='S'][0]; out[(x,p)]=(facts(W,1)[0],s.x,s.p)
    print('CONTROL somebody ahead: contents -> (fact at O, fact of S, slot of S):',out)
    out={}
    for x,p in C:
        W=[P((0,0),x=x,p=p),P((-10,0),(2,0),x=0),P((20,0),x=1)]
        for t in range(25): step(W,('gentle',))
        out[(x,p)]=(W[1].x,1-W[2].x)
    print('CONTROL gentle contact added: contents -> two facts, carrier still full:',out,W[0].p is not None)
    out={}
    for x,p in C:   # slow partner may take p: strip onto slow particle b, turn it with a known 1, strip again
        W=[P((0,0),x=x,p=p),P((-10,0),(2,0),x=0),P((20,0),x=1)]
        for t in range(6): step(W,('slowstrip',))
        out[(x,p)]=(W[0].x,W[0].p,W[1].x,W[1].p)
    print('CONTROL slow partner allowed: first particle now holds fact x, p sits on a slow known particle in reach:',out)
