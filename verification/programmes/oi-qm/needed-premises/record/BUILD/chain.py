# Every plan of any length gives, about the START, a growing group of compatible products S1<S2<S3 (rest: fair coins or repeats).
# World: start digits x,p and flag d per half (fit chance 1/sqrt2). Note on product g = product of start digits, reversed or not by a fixed function of the flags.
# For each chain, search ALL functions of the flags {0,1}^n -> keep/reverse. n=3: 256 per step.
import sys; NN=sys.argv[1]; sys.argv=[sys.argv[0],NN]
exec(open('BUILD/cnc.py').read().split("def cliques")[0])
n=int(NN); wt=np.array([sum(c!='I' for c in w) for w in names]); Yn=np.array([w.count('Y') for w in names])
M=[a for a in range(1,L) if wt[a]<=2 and Yn[a]==0]
D=np.array(list(I.product((0,1),repeat=n))); q=2**-.5; w=np.where(D==0,q,1-q).prod(1)
R=np.zeros((L,2**n))                       # mean of digit product times weight, per flag pattern
for a,nm in enumerate(names):
    v=w.copy()
    for i,c in enumerate(nm):
        if c in'XP': v=v*(D[:,i]==0)
        if c=='Y': v=v*(-1.)**D[:,i]
    R[a]=v
tg=np.array([0 if Yn[a] else q**wt[a] for a in range(L)])
F=np.array(list(I.product((1,-1),repeat=2**n)))
def ext(cS,b):   # cS: dict element->sign vector over flags. All functions z so that c(b)=z, c(sb)=c(s)z*sg are right on average
    ok=np.ones(len(F),bool); el=[]
    for s,c in cS.items():
        g=mul[s,b]; el.append((g,c*sg[s,b])); ok&=abs(F @ (R[g]*c*sg[s,b])-tg[g])<1e-9
    return [ {**cS,**{g:c*z for g,c in el}} for z in F[ok]]
one=np.ones(2**n,int); base={0:one}
if __name__=='__main__':
    from collections import Counter
    c1=Counter(); fail=[]; good=0
    for g1 in (names.index('X'+'I'*(n-1)),names.index('XX'+'I'*(n-2)),names.index('XP'+'I'*(n-2))):
        S1={0:one,g1:one}
        assert abs(R[g1].sum()-tg[g1])<1e-9
        seen=set()
        for b in range(1,L):
            if b==g1 or not com[g1,b] or b in seen: continue
            seen|={b,mul[g1,b]}
            E2=ext(S1,b); res=[]; third=[]; s3=set(S1)|{b,mul[g1,b]}; done=set(s3)
            for c in range(1,L):
                if c in done or not all(com[c,z] for z in s3): continue
                done|={mul[c,z] for z in s3}; third.append(c)
            best=max(((sum(len(ext(e,c))>0 for c in third)),k) for k,e in enumerate(E2)) if E2 else None
            print(names[g1],names[b],'functions',len(E2),'third products',len(third),'best choice fits',best and best[0],[names[c] for c in third if E2 and not ext(E2[best[1]],c)])
    print('cpu',time.process_time()-t0)
