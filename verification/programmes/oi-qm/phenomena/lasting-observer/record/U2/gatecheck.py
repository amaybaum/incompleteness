"""Generic checker for a repeated two-input gate, on the RAW rule in full 3-D (rounded rule, q=2).  Own program.
Spec (JSON file or dict):
 background : "stripes" | "zero" | [x0,x1,y0,y1] (stripes in a rod, zeros outside) | {"period":[pt,px,py,pz],"cells":nested list [t][x][y][z]}
 marks      : [[slice 0|1, x, y, z], ...]      cells that differ from the background on the two start slices
 lanes      : [{"col":[x,y], "dir":+1|-1}, ...]  two lanes along z; a signal is a lone mover (one cell per slice)
 contact    : [x,y,z]        meet : height at which the signals arrive (default: z of the contact)
 t1         : slice at which bit 0 arrives     Q : period
 off, D     : contact fires at t1 + jQ + D*N(j) + off   (N = earlier answers 1); omit both to have them measured from '1','11'
 fire       : "AND" (default) | "OR" | "XOR"
 usage: python3 gatecheck.py spec.json [all-words-up-to n=3] [random words=4] [length=30]"""
import numpy as np, itertools, random, json, sys
def back(spec,t,xs,ys,zs):
    b=spec.get('background','stripes'); X,Y,Z=np.meshgrid(xs,ys,zs,indexing='ij')
    if b=='zero': return np.zeros(X.shape,np.int8)
    if isinstance(b,dict):
        c=np.array(b['cells'],np.int8); p=c.shape; return c[t%p[0]][X%p[1],Y%p[2],Z%p[3]]
    s=((t//2+X+Y)%2).astype(np.int8)
    if b!='stripes': s=s*((X>=b[0])&(X<=b[1])&(Y>=b[2])&(Y<=b[3]))
    return s
def run(spec,words,T,pad=4):
    """returns wrong-cell history (T,x,y,z) , origin.  Frame = undisturbed background; marks touching the side frame raise an error."""
    m=spec['marks']; cols=[(q[1],q[2]) for q in m]+[tuple(l['col']) for l in spec['lanes']]+[tuple(spec['contact'][:2])]
    b=spec.get('background'); 
    if isinstance(b,list): cols+=[(b[0],b[2]),(b[1],b[3])]
    x0,x1=min(c[0] for c in cols)-pad,max(c[0] for c in cols)+pad; y0,y1=min(c[1] for c in cols)-pad,max(c[1] for c in cols)+pad
    h=spec.get('meet',spec['contact'][2]); H=T+max([abs(q[3]) for q in m]+[abs(h)])+6
    xs,ys,zs=np.arange(x0-1,x1+2),np.arange(y0-1,y1+2),np.arange(-H-1,H+2)
    per=2 if b=='zero' else 4 if not isinstance(b,dict) else np.array(b['cells']).shape[0]
    B=[back(spec,t,xs,ys,zs) for t in range(max(per,2))]; BG=lambda t:B[t%len(B)]
    # the background itself must solve the rule
    for t in range(len(B)):
        F=BG(t+1).astype(int); S=F[2:,1:-1,1:-1]+F[:-2,1:-1,1:-1]+F[1:-1,2:,1:-1]+F[1:-1,:-2,1:-1]+F[1:-1,1:-1,2:]+F[1:-1,1:-1,:-2]
        assert ((((S+1)//3-BG(t)[1:-1,1:-1,1:-1])%2)==BG(t+2)[1:-1,1:-1,1:-1]).all(),'background is not a solution'
    a,c=BG(0).copy(),BG(1).copy(); st=(a,c)
    for s,x,y,z in m: st[s][x-x0+1,y-y0+1,z+H+1]^=1
    for l,w in zip(spec['lanes'],words):
        for j,bit in enumerate(w):
            if bit:
                for s in (0,1):
                    z=h-l['dir']*(spec['t1']+j*spec['Q']-s); assert abs(z)<=H, 'window'
                    st[s][l['col'][0]-x0+1,l['col'][1]-y0+1,z+H+1]^=1
    hist=[a^BG(0),c^BG(1)]
    for t in range(1,T):
        F=c.astype(np.int16); S=F[2:,1:-1,1:-1]+F[:-2,1:-1,1:-1]+F[1:-1,2:,1:-1]+F[1:-1,:-2,1:-1]+F[1:-1,1:-1,2:]+F[1:-1,1:-1,:-2]
        n=BG(t+1).copy(); n[1:-1,1:-1,1:-1]=((S+1)//3-a[1:-1,1:-1,1:-1])%2; a,c=c,n; w=c^BG(t+1)
        if w[1].any() or w[-2].any() or w[:,1].any() or w[:,-2].any(): raise RuntimeError('marks reach the side of the window at slice %d'%(t+1))
        hist.append(w)
    return np.array(hist),(x0-1,y0-1,-H-1)
def cell(h,o,x,y,z): return h[:,x-o[0],y-o[1],z-o[2]]
def gap(h,o,spec):
    """smallest distance between two movers of the same direction inside one lane, over all slices"""
    g=10**6
    for l in spec['lanes']:
        c=h[:,l['col'][0]-o[0],l['col'][1]-o[1]].astype(bool)
        for d in (1,-1):
            mv=c[:-1]&np.roll(c[1:],-d,1)&~np.roll(c[1:],d,1)
            for r in mv:
                z=np.nonzero(r)[0]
                if len(z)>1: g=min(g,int(np.diff(z).min()))
    return g
OP={'AND':lambda p,q:p&q,'OR':lambda p,q:p|q,'XOR':lambda p,q:p^q}
def fired(spec,words,T):
    h,o=run(spec,words,T); return [int(t) for t in np.nonzero(cell(h,o,*spec['contact']))[0]],h,o
def check(spec,nall=3,nrand=4,length=30,seed=1,verbose=True):
    spec=dict(spec); op=OP[spec.get('fire','AND')]; Q,t1=spec['Q'],spec['t1']; r=random.Random(seed); rep={}
    f0,h0,o0=fired(spec,([0],[0]),t1+3*Q+30); rep['contact without signals']=f0
    if 'off' not in spec:
        f,_,_=fired(spec,([1,0],[1,0]),t1+Q+20); f=[t for t in f if t not in f0]
        g,_,_=fired(spec,([1,1],[1,1]),t1+2*Q+30); g=[t for t in g if t not in f0]
        if len(f)<1 or len(g)<2: rep['verdict']='FAILS already for 1 or 11'; rep['fires']=(f,g); return rep
        spec['off']=f[0]-t1; later=[t for t in g if t>f[-1]]; spec['D']=(later[0] if later else g[1])-g[0]-Q
    rep['off'],rep['D']=spec['off'],spec['D']
    W=[(A,B) for n in range(1,nall+1) for A in itertools.product((0,1),repeat=n) for B in itertools.product((0,1),repeat=n)]
    for i in range(nrand):
        p=(1,.5,.9,.2)[i%4]; W.append(tuple([int(r.random()<p) for _ in range(length)] for _ in (0,1)))
    bad=[];g=10**6; src=0
    for A,B in W:
        T=t1+Q*len(A)+abs(spec['D'])*len(A)+abs(spec['off'])+6
        try: f,h,o=fired(spec,(A,B),T)
        except RuntimeError as e: bad.append((A,B,str(e))); continue
        N=0;want=[]
        for j,(x,y) in enumerate(zip(A,B)):
            if op(x,y): want.append(t1+j*Q+spec['D']*N+spec['off']); N+=1
        if f!=want: bad.append((A,B,f,want))
        g=min(g,gap(h,o,spec))
        e,oe=run(spec,([],[]),T); d=(e!=h).any(axis=(0,3))   # which columns ever depend on the words
        for l in spec['lanes']: d[l['col'][0]-o[0],l['col'][1]-o[1]]=False
        d[spec['contact'][0]-o[0],spec['contact'][1]-o[1]]=False; src+=int(d.any())
    rep.update(words=len(W),wrong=len(bad),first_wrong=bad[:1],smallest_gap=g if g<10**6 else None,words_that_disturb_other_columns=src,verdict='ok' if not bad else 'FAILS')
    return rep
Y3=dict(background='stripes',marks=[[0,0,1,0],[0,1,1,-1],[0,1,1,1],[1,1,0,-1],[1,1,1,0],[1,2,1,1]],
        lanes=[dict(col=[-2,1],dir=1),dict(col=[-1,2],dir=-1)],contact=[-1,1,0],t1=24,Q=20)
if __name__=='__main__':
    if len(sys.argv)>1:
        sp=json.load(open(sys.argv[1])); a=[int(v) for v in sys.argv[2:]]; print(json.dumps(check(sp,*a),default=str,indent=1))
    else:
        for Q in (2,4,5,6,8,10,20): print('Y3 gate, Q',Q,check(dict(Y3,Q=Q),2,3,14))
        print('one source cell missing',check(dict(Y3,marks=Y3['marks'][1:]),2,1,6)['verdict'])
        print('thin rod',check(dict(Y3,background=[-3,3,-1,3],Q=6),2,2,12))
