import sys; sys.path.insert(0,'BUILD'); from check import *
what=sys.argv[1]; rng=np.random.default_rng(22)
def run(W,pr,psi,A,plan):
    z=root(W,psi)
    for k in plan: z=grow(W,A,z,k)
    return z
if what=='five':
    W,pr,psi,A,cols=setup(3); names=list(A)
    for plan in ('XX12 XX23 PP12 P3','XX12 XX23 PP12 PP23 XX13 PP13','XX23 XP13 X3 PP12 P2','XX23 XP13 X3 PP12 XX12'): print(plan,'%.4f'%diff(run(W,pr,psi,A,plan.split()),pr))
    N=int(sys.argv[2])
    for L_ in (5,6):
        b=[]
        for _ in range(N if L_<8 else N//8):
            p=[names[i] for i in rng.integers(18,size=L_)]; q=diff(run(W,pr,psi,A,p),pr)
            if q>1e-9: b.append((' '.join(p),round(float(q),4)))
        print('acts',L_,'sample',N if L_<8 else N//8,'wrong',len(b),'largest',max(b,key=lambda t:t[1],default=None),b[:2],'cpu %.1f'%time.process_time())
    # the contradiction in quantum terms: products of notes (subsets) whose mean is certain at flags 0
    pre='XX23 XP13 X3 PP12'.split(); got={}
    for last in ('P2','XX12'):
        z=run(W,pr,psi,A,pre+[last]); q=(z[2]**2).sum(1); h=np.array(list(I.product((0,1),repeat=5)))
        for sub in I.product((0,1),repeat=5):
            m=((-1.)**(h @ sub)) @ q
            for g,w in enumerate(W.names):
                if g==0 or 'Y' in w: continue
                k=sum(c!='I' for c in w); sgn=np.array([np.prod([(-1)**(a[i]+(s[i] if w[i]=='P' else 0)) for i in range(3) if w[i]!='I']) for s,a in cols])
                for e in(1,-1):
                    if abs(m-e*sgn*2**(-k/2)).max()<1e-9 and sub[4]: got.setdefault(last,[]).append((sub,('+' if e>0 else '-')+w))
        print('last',last,got[last])
if what=='four':
    W,pr,psi,A,cols=setup(4); names=list(A); print('cols',len(cols),'cpu %.1f'%time.process_time()); T=float(sys.argv[2])
    for L_ in (3,4,5):
        b=[];c=0
        while time.process_time()<T*(L_-2)/3:
            p=[names[i] for i in rng.integers(len(names),size=L_)]; q=diff(run(W,pr,psi,A,p),pr); c+=1
            if q>1e-9: b.append((' '.join(p),round(float(q),4)))
        print('four halves, acts',L_,'sample',c,'wrong',len(b),b[:3])
    for plan in ('XX12 XX23 PP12 P3','XX12 XX34 XX23 PPPP','XX12 PP12 XX34 PP34','XX12 XX23 XX34 PP12 PP34','XX12 XX34 PP13 PP24'):
        if 'PPPP' not in plan: print(plan,'%.4f'%diff(run(W,pr,psi,A,plan.split()),pr))

if what=='lp':
    # any start-digit world, n halves, chances allowed: for flags f the notes on a final group are drawn with ANY chances. Feasible?
    from lp import solve
    def feas(W,n,gens,extra=''):
        S=[0]
        for g in gens: S+= [W.mul[W.ix[g],z] for z in S]
        ch=[]
        for z in I.product((1,-1),repeat=len(gens)):
            v={0:1}
            for g,e in zip(gens,z): v.update({W.mul[W.ix[g],b]:e*u*W.sg[W.ix[g],b] for b,u in list(v.items())})
            ch.append(v)
        D=list(I.product((0,1),repeat=n)); q=2**-.5; w=[np.prod([q if t==0 else 1-q for t in d]) for d in D]; el=S[1:]
        rows=[]; b=[]
        for g in el:
            nm=W.names[g]; row=[]
            for d,wd in zip(D,w):
                m=np.prod([1. if c=='I' else ((-1)**t if c=='Y' else (t==0)) for c,t in zip(nm,d)]); row+=[m*v[g] for v in ch]
            rows.append(row); b.append(0 if 'Y' in nm else q**sum(c!='I' for c in nm))
        for i,wd in enumerate(w): r=np.zeros(len(D)*len(ch)); r[i*len(ch):(i+1)*len(ch)]=1; rows.append(r); b.append(wd)
        x,val,inf,y=solve(rows,b); return 'possible' if x is not None else 'IMPOSSIBLE (gap %.3f)'%inf
    W3,W4=World(3),World(4)
    for g in (['XXI','IXX','PPP'],['IXX','YPY','XPP'],['IXX','YPY','XIX']): print(g,feas(W3,3,g))
    for g in (['XXII','IIXX','PPPP'],['XXII','IXXI','IIXX','PPPP']): print(g,feas(W4,4,g))
