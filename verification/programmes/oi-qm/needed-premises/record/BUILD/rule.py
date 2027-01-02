import sys
exec(open('BUILD/reach.py').read().split("\nif __name__==")[0])
DEP=5
seen={start():()}; fr=[start()]
for lev in range(DEP):
    nx=[]
    for s in fr:
        for a in M:
            z=act(s,a)
            if z not in seen: seen[z]=seen[s]+(names[a],); nx.append(z)
    fr=nx
chains={}
for s,p in seen.items(): chains.setdefault(s[2],p)
print('chains by first plan length',{k:sum(len(p)==k for p in chains.values()) for k in range(DEP+1)},'of 505; cpu',time.process_time()-t0)
import pickle; pickle.dump(chains,open('BUILD/chains5.pkl','wb'))
# YY-type second steps, and which thirds exist
th={}
for c,p in chains.items():
    if len(c)==4: th.setdefault((c[1],c[2]),[]).append((names[min(c[3]-c[2])],p))
bad=[]
for (S1,S2),v in th.items():
    g1=max(S1); E2=ext({0:one,g1:one},min(S2-S1)); ok=[e for e in E2 if all(ext(e,names.index(t)) for t,_ in v)]
    if not ok: bad.append((names[g1],[names[z] for z in S2-S1],v))
print('second steps without a serving function up to',DEP,'acts:',len(bad)); print(*bad[:3],sep='\n')
pf=[[all(D[d][i]==0 for i,c in enumerate(nm) if c in'XP') for d in range(2**n)] for nm in names]
def step(cS,b):
    z=np.zeros(2**n,int); conf=0
    co=[(mul[s,b],s) for s in cS]; rep=min(co,key=lambda t:(Yn[t[0]]>0,wt[t[0]],t[0]))
    for d in range(2**n):
        zs=[]
        for g,s in co:
            if not pf[g][d]: continue
            if Yn[g]==0: zs.append(cS[s][d]*sg[s,b])
            elif d>0:
                s0=cS[s][0]*sg[s,b]*z[0]; Y=[D[d][i] for i,c in enumerate(names[g]) if c=='Y']; zs.append(s0*(-1)**(Y[0]*Y[1])*cS[s][d]*sg[s,b])
        if len(set(zs))>1: conf+=1
        g,s=rep; z[d]=zs[0] if zs else cS[s][d]*sg[s,b]
    out=dict(cS); ok=True
    for g,s in co: out[g]=cS[s]*sg[s,b]*z; ok&=abs((R[g]*out[g]).sum()-tg[g])<1e-9
    return out,ok,conf
for K_ in (4,5):
    tot=badr=cf=0; ex=[]
    for c,p in chains.items():
        if len(p)>K_: continue
        cS={0:one}; ok=True
        for A_,B_ in zip(c,c[1:]):
            b=min(B_-A_); cS,o,k=step(cS,b); ok&=o; cf+=k
        tot+=1; badr+=not ok
        if not ok: ex.append((p,[[names[z] for z in sorted(B_-A_)] for A_,B_ in zip(c,c[1:])]))
    print('rule R, plans up to',K_,'acts: chains',tot,'wrong',badr,'clashes',cf,ex[:3])
print('cpu',time.process_time()-t0)
