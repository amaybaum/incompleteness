import sys; sys.dont_write_bytecode=True; sys.path.insert(0,'$ROUND/N7/BUILD')
from chain import *
A=Lw.contents(); one=lambda B:(lambda: rg.integers(0,3,B).astype(np.int8)); S8=np.array(SH1,np.int8)
def go(kind,seed,nb=4,M=4,B=243):
    r.seed(seed); C=[A[rg.integers(0,729,B)].T.astype(np.int8) for _ in range(nb)]
    W,X,end,ns=chain(nb,M,one(B),C,amounts=lambda:S8[rg.integers(0,8,B)].T); ev=None
    ms=[i for i,a in enumerate(W) if a[0]==4]
    if kind=='probe p':      # a probe of kind 1 in block 2, changed after its 2nd real cell, before the 3rd
        c=[i for i,a in enumerate(W) if a[0]==0 and a[1]==10 and a[2][0]+0<X[1]]; i=r.choice([i for i in c if X[1]-W[i][2][0]>5 and X[1]-W[i][2][0]<X[1]+64*(M-1)]); ev=(X[1]+2-W[i][2][0],i,2)
    if kind=='cell fact': ev=(r.randint(5,100),5+r.randrange(5),0)
    if kind in('messenger gone','messenger late'):
        i=ms[1]; a=W[i]; W[i]=(a[0],a[1],(a[2][0]-2*(1 if kind[-1]=='e' and kind!='messenger gone' else 10**5),a[2][1]))+tuple(a[3:])
    if kind=='carrier gone':
        cs=[i for i,a in enumerate(W) if a[0]==2]; i=r.choice(cs); a=W[i]; W[i]=(a[0],a[1],(a[2][0],10**5+i))+tuple(a[3:])
    if kind=='messenger dirty': W[ms[1]][5][0]=1
    s=Chain(W,B)
    for t in range(end):
        if ev and t==ev[0]: s.F[ev[1],ev[2]]=(s.F[ev[1],ev[2]]+1)%3
        s.step()
    # truth: what the questioner asked for block b is the fact it carried there; follow it by the rule
    an=answers(s,False); q=an[0]; out=[]
    st=truth(C,an[0])[1:]; return [round(float((an[b+1]!=st[b]).mean()),2) for b in range(nb)]
for k in('none','probe p','cell fact','messenger gone','messenger late','messenger dirty','carrier gone'):
    R=[go(k,s) for s in range(4)]; print(k,': share of wrong answers, block 1..4, four runs (against the whole true chain)',R,flush=True)
