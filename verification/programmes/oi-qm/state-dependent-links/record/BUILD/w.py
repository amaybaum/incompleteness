# linked world W: every digit is a cell digit; digit value = truth table over all hidden starts (bitmask), every start counted
# halves (x,p) with counter n; notes (m,k); flags F; address digit u decides which far half a link acts on.
# ask(h,s,j): m_j+=(x|p)_h, partner digit of h += k_j, flag toggles, n_h +-1; far half h'=h^u: p_h' += s if n_h'==0
# copy(j,l): m_l+=m_j, k_j+=k_l      turn(j): m_j<->k_j
import itertools,sys
class W:
    def __init__(s,H,N,u=0,indep=False,extra=0,known_lam=False,clean=False,leak=0):
        b=H+2*N+extra; s.b=b; s.full=(1<<(1<<b))-1; v=[]
        for i in range(b):
            v.append(sum(1<<z for z in range(1<<b) if z>>i&1))
        s.v=v;s.H,s.N,s.u=H,N,u
        s.x=[[0 if known_lam else v[h] for h in range(H)] for _ in 'AB']; s.x[1]=[s.x[0][h^u] for h in range(H)]
        s.p=[list(r) for r in s.x]
        s.m=[[0]*N for _ in 'AB']; s.k=[[0 if clean else v[H+c*N+j] for j in range(N)] for c in (0,1)]
        s.n=[[0]*H for _ in 'AB']; s.F=[set(),set()]
    def cp(s):
        t=object.__new__(W); t.__dict__.update(s.__dict__)
        t.x=[r[:] for r in s.x];t.p=[r[:] for r in s.p];t.m=[r[:] for r in s.m];t.k=[r[:] for r in s.k];t.n=[r[:] for r in s.n];t.F=[set(f) for f in s.F]
        return t
    def act(s,c,o):
        if o[0]=='a':
            _,h,q,j=o
            if q==0: s.m[c][j]^=s.x[c][h]; s.p[c][h]^=s.k[c][j]
            else: s.m[c][j]^=s.p[c][h]; s.x[c][h]^=s.k[c][j]
            f=(h,q,j)
            if f in s.F[c]: s.F[c].remove(f); s.n[c][h]-=1
            else: s.F[c].add(f); s.n[c][h]+=1
            g=h^s.u
            if q and s.n[1-c][g]==0: s.p[1-c][g]^=s.full
        elif o[0]=='c': s.m[c][o[2]]^=s.m[c][o[1]]; s.k[c][o[1]]^=s.k[c][o[2]]
        elif o[0]=='t': s.m[c][o[1]],s.k[c][o[1]]=s.k[c][o[1]],s.m[c][o[1]]
        return s
    def dist(s,c):
        t=[]
        for bits in itertools.product((0,1),repeat=s.N):
            z=s.full
            for j,b in enumerate(bits): z&= s.m[c][j] if b else s.full^s.m[c][j]
            t.append(z.bit_count())
        return tuple(t)
def ops(H,N,turn=True,copy=True):
    r=[('a',h,q,j) for h in range(H) for q in (0,1) for j in range(N)]
    if copy: r+=[('c',j,l) for j in range(N) for l in range(N) if j!=l]
    if turn: r+=[('t',j) for j in range(N)]
    return r
def bell(w0,order):
    S=0
    for a in (0,1):
        for b in (0,1):
            w=w0.cp()
            for c in order: w.act(c,('a',0 if c==0 else w.u,(a,b)[c],0))
            d=w.full^w.m[0][0]^w.m[1][0]; E=2*d.bit_count()/(1<<w.b if 0 else (w.full.bit_count()))-1
            S+= -E if a&b else E
    return S
def nosig(w0,LA,LB,opsA,opsB):
    # depth-first over all interleavings of all plans (A up to LA acts, B up to LB); B's notes must have one distribution per B plan
    ref={};bad=[];cnt=0;st=[(w0,(),())]
    while st:
        w,pa,pb=st.pop(); cnt+=1
        d=w.dist(1)
        if not pa: ref[pb]=d
        else: bad.append((pb,pa,d)) if False else None
        W.chk.append((pb,pa,d))
        if len(pa)<LA:
            for o in opsA: st.append((w.cp().act(0,o),pa+(o,),pb))
        if len(pb)<LB:
            for o in opsB: st.append((w.cp().act(1,o),pa,pb+(o,)))
    mx=0;ex=None;nb=0
    for pb,pa,d in W.chk:
        r=ref[pb]
        if d!=r:
            nb+=1;v=sum(abs(i-j) for i,j in zip(d,r))/2/w0.full.bit_count()
            if v>mx or (v==mx and len(pa)+len(pb)<len(ex[0])+len(ex[1])): mx=v;ex=(pa,pb)
    W.chk=[]
    return dict(histories=cnt,signalling=nb,max=mx,example=ex)
W.chk=[]
if __name__=='__main__':
    for u in (0,1): print('Bell value, address',u,'A first',bell(W(2,1,u),(0,1)),'B first',bell(W(2,1,u),(1,0)))
    print('1 pair, 2 notes/side, A<=2,B<=3 acts, turns+copies:',nosig(W(1,2),2,3,ops(1,2,False),ops(1,2)),flush=True)
    print('1 pair, 1 note, A<=2, B<=5:',nosig(W(1,1),2,5,ops(1,1),ops(1,1)),flush=True)
    A1=[('a',0,1,0)]
    print('2 pairs, 1 note, A<=1, B<=4 asks:',nosig(W(2,1),1,4,A1,ops(2,1,False,False)),flush=True)
    print('control: clean notes, 1 pair:',nosig(W(1,2,clean=True),1,2,A1,ops(1,2,False,False)),flush=True)
    print('control: supply known:',nosig(W(1,1,known_lam=True),1,1,A1,ops(1,1,False,False)),flush=True)
