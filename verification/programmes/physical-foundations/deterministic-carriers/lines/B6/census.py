"""All C-symmetric rules for one contact "ask": the half carries a sign h (0 = empty). Input: question y (0,1) and the
link's content s (none, 0, 1 = the partner's last question). Output for h=+: (mark, new h), each in {0,+,-}; for h=- both are
turned; an empty half gives (0,0). Same rule for both partners. 9^6 = 531441 rules.
silent1: B's marks, up to their common sign, never depend on what A asked, for question lists of any length.
silent2: the same when B knows the half's sign relative to one mark of his own (two carriers compared beforehand)."""
import numpy as np, itertools
V=[0,1,-1]; OUT=[(n,h) for n in V for h in V]
N=9**6
idx=np.arange(N); D=np.stack([(idx//9**k)%9 for k in range(6)])   # D[2*? ] entry (y,s) -> y*3+s ; s: 0 none,1 '0',2 '1'
On=np.array([o[0] for o in OUT]); Oh=np.array([o[1] for o in OUT])
n=On[D].astype(np.int8); h=Oh[D].astype(np.int8)
def ent(y,s): return y*3+s
def silent(ref_known):
    # pair of runs: run 1 sees link contents of A's choice, run 2 sees 'none'. state (h1,h2,rho), rho=0 unknown relation of marks
    st=list(itertools.product(V,V,V)); pos={q:i for i,q in enumerate(st)}
    R=np.zeros((27,N),bool); R[pos[(1,1,1 if ref_known else 0)]]=True
    bad=np.zeros(N,bool); rows=np.arange(N)
    while True:
        old=R.sum()
        for q,(h1,h2,rho) in enumerate(st):
            sel=np.nonzero(R[q]&~bad)[0]
            if len(sel)==0: continue
            for y in (0,1):
                n2=n[ent(y,0)][sel]*h2; k2=h[ent(y,0)][sel]*h2
                for s in (0,1,2):
                    n1=n[ent(y,s)][sel]*h1; k1=h[ent(y,s)][sel]*h1
                    b=(n1==0)!=(n2==0)
                    rel=n1*n2
                    r2=np.where(rel==0,rho,rel)
                    if rho!=0: b=b|((rel!=0)&(rel!=rho))
                    bad[sel[b]]=True
                    for j,z in enumerate(st):
                        m=(k1==z[0])&(k2==z[1])&(r2==z[2])&~b
                        if m.any(): R[j][sel[m]]=True
        if R.sum()==old: return ~bad
def values():
    a=[n[ent(s,0)] for s in (0,1)]
    E=[a[s]*n[ent(y,s+1)] for s in (0,1) for y in (0,1)]
    best=np.zeros(N,int)
    for sg in itertools.product((1,-1),repeat=4):
        if np.prod(sg)==-1: best=np.maximum(best,sum(c*e.astype(int) for c,e in zip(sg,E)))
    return best
def run():
    s1=silent(False); s2=silent(True); S=values()
    return s1,s2,S
if __name__=="__main__":
    s1,s2,S=run()
    print("all",{v:int((S==v).sum()) for v in range(5)})
    print("silent one pair",int(s1.sum()),{v:int((s1&(S==v)).sum()) for v in range(5)})
    print("silent with reference",int(s2.sum()),{v:int((s2&(S==v)).sum()) for v in range(5)})
    g=np.nonzero(s1&(S>2))[0]; print(len(g))
    for i in g[:4]: print([OUT[D[k][i]] for k in range(6)])
    gs=set(g.tolist())
    # is the half ever non-empty after a question in these rules (entries reached)?
    print("rules where some reached new h !=0:",sum(1 for i in g if any(OUT[D[k][i]][1]!=0 for k in range(6))))
    # repeat same question gives same mark: n(y)=n then h' again
    tot=0;keep=0;sil=0
    for i in g:
        for k in range(6):
            for o in range(9):
                if o!=D[k][i]:
                    j=int(i)+(o-int(D[k][i]))*9**k; tot+=1; sil+=bool(s1[j]); keep+= (j in gs)
    print("one-entry symmetric changes",tot,"still silent",sil,"silent and above 2",keep)
