# value lists that need only be consistent for questions that can really be asked (one half, or two halves; X/P only), 3 halves
import sys; sys.argv=[sys.argv[0],'3']+sys.argv[1:]
exec(open('BUILD/cnc.py').read().split("if __name__")[0])
rng=np.random.default_rng(3)
wt=np.array([sum(c!='I' for c in w) for w in names]); hasY=np.array(['Y' in w for w in names])
M=[a for a in range(1,L) if wt[a]<=2 and not hasY[a]]
def gen(gs):
    s=frozenset([0])
    for a in gs:
        if a not in s: s=frozenset(s|{mul[a,b] for b in s})
    return s
full=[s for s in subs if len(s)==8]
mg=[s for s in full if gen([a for a in s if a in M])==s]; bad=[s for s in full if s not in mg]
print('full groups',len(full),'made by allowed questions',len(mg),'others e.g.',[names[a] for a in sorted(bad[0])] if bad else None)
small=[s for s in subs if len(s)>1 and gen([a for a in s if a in M])==s]
pair=np.zeros((L,L),bool)
for s in small:
    for a in s:
        for b in s: pair[a,b]=True
print('commuting pairs never asked together',int((com&~pair).sum()//2))
def build(order,sign):
    v=np.zeros(L,int); v[0]=1
    for a in order:
        if v[a]: continue
        w=v.copy(); st=[(a,sign[a])]; ok=True; w[a]=sign[a]
        while st and ok:
            a1,z=st.pop()
            for b in np.nonzero(w)[0]:
                if pair[a1,b]:
                    c=mul[a1,b]; u=z*w[b]*sg[a1,b]
                    if w[c]==0: w[c]=u; st.append((c,u))
                    elif w[c]!=u: ok=False;break
        if ok: v=w
    return v
if len(sys.argv)<3 or sys.argv[2]!='lib':
    cls=[(~hasY)&(wt==k) for k in(1,2,3)]; tgt=np.array([2**-.5,.5,2**-1.5]); pts={}
    T=float(sys.argv[2]) if len(sys.argv)>2 else 8
    while time.process_time()-t0<T:
        k=rng.random(4)*2; key_=rng.random(L)+k[wt]*(~hasY); order=[a for a in np.argsort(-key_) if a]
        p=rng.choice([0,.1,.3]); sign=np.where(rng.random(L)<p,-1,1); sign=np.where(hasY,rng.choice([-1,1],L),sign)
        v=build(order,sign); q=tuple(np.round([v[c].mean() for c in cls],9))
        if q not in pts: pts[q]=v
    Pt=np.array(list(pts))
    x,val,inf,du=solve(np.vstack([np.c_[Pt.T,-tgt],np.r_[np.ones(len(Pt)),0]]),np.r_[np.zeros(3),1],np.r_[np.zeros(len(Pt)),-1])
    print('points',len(Pt),'scale',x[-1],'dual',du)
    for q,w in zip(pts,x):
        if w>1e-9: print(round(w,4),[float(z) for z in q],int((pts[q]!=0).sum()-1),{names[i]:int(pts[q][i]) for i in range(1,L) if pts[q][i]})
