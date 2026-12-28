# own rank tests for D13. Count = conserved totals that aren't constant, within an ansatz of densities
import numpy as np,time,itertools,sys
rng=np.random.default_rng(31)
def roll(f,s):return np.roll(f,(-s[0],-s[1]),(1,2))
def nb(y):return roll(y,(1,0))+roll(y,(-1,0))+roll(y,(0,1))+roll(y,(0,-1))
def rk(A):
    s=np.linalg.svd(A,compute_uv=False);return int((s>1e-8*max(s[0],1e-300)).sum()) if s[0]>1e-9 else 0
def feats(p,y,wins,lo,q,stag):
    n=p.shape[0];sg=(-1.)**(np.indices(p.shape[1:]).sum(0)) if stag else np.ones(p.shape[1:]);out=[]
    for win in wins:
        ix=np.zeros(p.shape,int)
        for w,s in win:ix=ix*q+roll(p if w=='p' else y,s)-lo
        K=q**len(win);R=np.bincount((np.arange(n)[:,None,None]*K+ix).ravel(),weights=np.tile(sg.ravel(),n),minlength=n*K).reshape(n,K);out.append(R)
    return np.concatenate(out,1)
def count(step,wins,lo,q,start,N,kap=(1,-1),mult=1.25):
    K=int(sum(q**len(w) for w in wins)*mult)+20;r=[]
    p,y=[rng.integers(start[0],start[1]+1,(K,)+N) for _ in range(2)];p2,y2=step(p,y)
    assert y2.min()>=lo and y2.max()<lo+q
    for st in(0,1):
        M=feats(p,y,wins,lo,q,st);M2=feats(p2,y2,wins,lo,q,st);A=np.concatenate([M,M2]);A=A-A[:1]
        # keep constant functions apart: compare on differences between states
        base=rk(A)
        for k in kap:
            D=M2-k*M
            if k==1:r.append(base-rk(D))
            else: D=D-D[:1];r.append(base-rk(D)) # E'=-E+const
    return r # [uniform k=1, uniform k=-1, staggered k=1, staggered k=-1]
P=lambda *s:[('p',a) for a in s];Y=lambda *s:[('y',a) for a in s]
which=sys.argv[1];t0=time.process_time()
if which=='z': # whole numbers, any pair coupling up to distance 2, plus singles
    o=(0,0);far=[(1,0),(-1,0),(0,1),(0,-1),o,(1,1),(1,-1),(2,0),(-1,-1),(0,2)]
    wins=[P(o)+Y(s) for s in far]+[P(o)+P(s) for s in((1,0),(0,1),(1,1))]+[Y(o)+Y(s) for s in((1,0),(0,1),(1,1))]
    def law(g):
        G=lambda S:g(S);return lambda p,y:(y,G(nb(y))-p)
    tests=[("exception a=0: G(0)=1 else 0",lambda S:(S==0)*1),("same, place 1",lambda S:(S==1)*1),("exception a=1: G(2)=0 else 1",lambda S:1-(S==2)),("a=1, place 0",lambda S:1-(S==0)),
     ("two places 0,3",lambda S:((S==0)|(S==3))*1),("step",lambda S:(S>0)*1),("parity",lambda S:S%2),("G(0)=1,G(4)=... mod 4==0",lambda S:(S%4==0)*1),("even values 0/2 of S>0 (case ii)",lambda S:2*(S>0)),("constant",lambda S:0*S+1),("random 1",None),("random 2",None)]
    for nm,g in tests:
        if g is None:
            tb=rng.integers(0,2,40);g=(lambda tb:(lambda S:tb[S+20]))(tb)
        lo,hi=-1,3;print(nm,count(law(g),wins,lo,hi-lo+1,(-1,1),(6,6)),"%.1f"%(time.process_time()-t0),flush=True)
if which=='m': # finite: representatives, small q, wider windows
    cross=((0,0),(1,0),(0,1),(-1,0),(0,-1))
    G3=lambda S:(S+1)//3
    for q,win,nm in((2,P(*cross)+Y(*cross),"cross 5+5"),(3,P((0,0),(1,0),(0,1))+Y((0,0),(1,0),(0,1)),"L 3+3"),(4,P((0,0),(1,1))+Y((1,0),(0,1)),"4 cells"),(5,P((0,0),(2,0))+Y((1,0),(1,1)),"4 cells, length 3")):
        print("rounded, representatives, q",q,nm,count(lambda p,y:(y,(G3(nb(y))-p)%q),[win],0,q,(0,q-1),(7,7)),"%.1f"%(time.process_time()-t0),flush=True)
if which=='r': # many random tables, with the table printed when something survives; larger start range removes accidental agreement
    o=(0,0);far=[(1,0),(-1,0),(0,1),(0,-1),o,(1,1),(2,0)]
    wins=[P(o)+Y(s) for s in far]+[P(o)+P((1,0)),Y(o)+Y((1,0))]
    r2=np.random.default_rng(5);hit=0
    for t in range(36):
        tb=r2.integers(0,2,40);
        if t%3==1:tb=np.zeros(40,int);tb[r2.integers(16,25,2)]=1   # two special places or one
        if t%3==2:tb=np.ones(40,int)*0;tb[20+4*r2.integers(-1,2)]=1;tb[20+r2.integers(-2,3)]=1
        g=lambda S:tb[S+20];c=count(lambda p,y:(y,g(nb(y))-p),wins,-1,5,(-1,1),(6,6))
        if any(c):hit+=1;print("table S=-4..4",tb[16:25],c)
    print("tables tried 36, with something kept",hit,"%.1f"%(time.process_time()-t0),flush=True)
if which=='x':
    o=(0,0);far=[(1,0),(-1,0),(0,1),(0,-1),o,(1,1),(2,0)];wins=[P(o)+Y(s) for s in far]+[P(o)+P((1,0)),Y(o)+Y((1,0))]
    for nm,g in(("G=1 at S=+-4 only",lambda S:(abs(S)==4)*1),("G=1 at S=4 only",lambda S:(S==4)*1),("G=1 at S=0 only",lambda S:(S==0)*1),("G=1 at |S|>=4",lambda S:(abs(S)>=4)*1)):
        st=lambda p,y:(y,g(nb(y))-p)
        print(nm,"box 1:",count(st,wins,-1,5-1,(-1,1),(6,6),mult=6) if 0 else count(st,wins,-1,4,(-1,1),(6,6),mult=5),"box 2:",count(st,wins,-2,6,(-2,2),(6,6),mult=2.5),"%.1f"%(time.process_time()-t0),flush=True)
