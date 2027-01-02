#!/usr/bin/env python3
# Second program (independent). usage: sec.py axbxc T o sym repeat seconds [selftest]
import sys, os, json, time, random, subprocess, itertools
HERE=os.path.dirname(os.path.abspath(__file__))
NB=[(1,0,0),(-1,0,0),(0,1,0),(0,-1,0),(0,0,1),(0,0,-1)]
def nbrs(c): return [(c[0]+d[0],c[1]+d[1],c[2]+d[2]) for d in NB]

def group(sym,dim):
    M=lambda u:(u[1],u[0],u[2]); F=lambda u:(u[0],u[1],-u[2])
    C2=lambda u:(-u[0],-u[1],u[2]); C3=lambda u:(u[2],u[0],u[1])
    I=lambda u:(-u[0],-u[1],-u[2])
    gens={'e':[],'M':[M],'F':[F],'C2':[C2],'MM':[M,C2],'FF':[M,C2,F],'C3':[C3],
          'T':[C3,C2],'Td':[C3,C2,M],'S3':[C3,M],'C2x':[lambda u:(u[0],-u[1],-u[2])],'XYF':[lambda u:(-u[0],u[1],u[2]),lambda u:(u[0],-u[1],u[2]),F],'Oh':[C3,C2,M,I]}[sym]
    a,b,c=dim; base=(1,2,3); els={base}; todo=[base]
    while todo:                       # signed permutations as images of (1,2,3)
        g=todo.pop()
        for h in gens:
            k=h(g)
            if k not in els: els.add(k); todo.append(k)
    m=(a-1,b-1,c-1); box=set(itertools.product(range(a),range(b),range(c)))
    def act(g,x):
        u=[2*x[i]-m[i] for i in range(3)]
        v=[(1 if s>0 else -1)*u[abs(s)-1] for s in g]
        w=[v[i]+m[i] for i in range(3)]
        assert all(q%2==0 for q in w),'symmetry does not keep the lattice'
        return tuple(q//2 for q in w)
    for g in els:
        assert {act(g,x) for x in box}==box,'symmetry does not keep the box'
        for x in box|{(5,1,2)}: assert (sum(act(g,x))-sum(x))%2==0,'symmetry does not keep the half'
    return [lambda x,g=g:act(g,x) for g in sorted(els)]

class Net:
    def __init__(s): s.n=0; s.cl=[]; s.F={}; s.X={}; s.gates=[]; s.tmpl={}
    def var(s): s.n+=1; return s.n
    def xor(s,a,b):
        sg=1
        if a<0: a=-a; sg=-sg
        if b<0: b=-b; sg=-sg
        assert a!=b
        k=(min(a,b),max(a,b))
        if k not in s.X:
            v=s.var(); s.X[k]=v; s.gates.append((v,'x',k)); a,b=k
            s.cl+=[(-v,a,b),(-v,-a,-b),(v,-a,b),(v,a,-b)]
        return sg*s.X[k]
    def f(s,ls):
        k=tuple(sorted(ls)); k2=tuple(sorted(-l for l in ls)); k=min(k,k2)  # F(n)=F(6-n)
        if k not in s.F:
            v=s.var(); s.F[k]=v; s.gates.append((v,'f',k))
            cs=set()
            def add(c):
                c=frozenset(c)
                if not any(-l in c for l in c): cs.add(c)
            for i in range(6):
                r=[k[j] for j in range(6) if j!=i]
                add([-v]+r); add([-v]+[-l for l in r])
            for p in itertools.combinations(range(6),2):
                rest=[i for i in range(6) if i not in p]
                for q in itertools.combinations(rest,2):
                    add([v]+[-k[i] for i in p]+[k[i] for i in q])
            if len(set(map(abs,k)))<6: cs=[c for c in cs if not any(d<c for d in cs)]
            s.cl+=[tuple(c) for c in cs]
        return s.F[k]

# optional words: selftest, R=<rounds>, nofault, noexch, blind (outside equal in both runs at every tick)
OPT=set(sys.argv[7:]); R_=next((int(x[2:]) for x in OPT if x[:2]=='R='),2)
assert all(x in('selftest','nofault','noexch','blind','sh1','one') or x[:2] in('R=','tw') for x in OPT)
TW=next((x[3:] for x in OPT if x[:3]=='tw='),None)  # tw=I or tw=C2: E = complement of its image, B = complement of the image of A
def build(dim,T,o,sym,rep):
    H=R_*T
    box=sorted(itertools.product(*map(range,dim))); bs=set(box); G=group(sym,dim)
    N=[None]*(H+1); N[H]=set(box)|({y for z in box for y in nbrs(z)} if 'sh1' in OPT else set())
    upd=lambda c,t:(sum(c)+t+o)%2==1        # cell written in step t->t+1
    for t in range(H-1,-1,-1):
        S=set(N[t+1])
        for c in N[t+1]:
            if upd(c,t): S.update(nbrs(c))
        N[t]=S
    r={}
    for c in N[0]:
        if c not in r:
            for g in G: r[g(c)]=c
    assert all({g(c) for g in G}<=N[t] for t in (0,T) for c in N[t])
    net=Net()
    E={c:net.var() for c in sorted(N[0]) if r[c]==c and c not in bs}
    A={c:net.var() for c in box if r[c]==c}; B={c:net.var() for c in box if r[c]==c}
    full=lambda d:{c:d[r[c]] for c in N[0] if (c in bs)==(next(iter(d)) in bs)}
    fE=full(E); fA=full(A); fB=full(B)
    if TW:
        m=[d-1 for d in dim]
        g=(lambda c:(m[0]-c[0],m[1]-c[1],m[2]-c[2])) if TW=='I' else (lambda c:(m[0]-c[0],m[1]-c[1],c[2]))
        def tie(D):
            for c in list(D):
                k=r[g(c)]
                if k==c: raise SystemExit('twist fixes the outside orbit of %s'%(c,))
                if k>c: D[k]=-D[c]
        for c in N[0]: assert (sum(g(c))-sum(c))%2==0 and g(c) in N[0]
        tie(E); B={c:-A[r[g(c)]] for c in A}; fE=full(E); fB=full(B)
    if 'one' in OPT: fB=fA; B=A
    def step(s,t):                       # symmetric state
        out={}
        for c in N[t+1]:
            rc=r[c]
            if rc not in out: 
                out[rc]=net.xor(s[rc],net.f([s[n] for n in nbrs(rc)])) if upd(rc,t) else s[rc]
        return {c:out[r[c]] for c in N[t+1]}
    ends=[]   # (kind, value, t, cell, {cell:lit}, time)
    late=[]; runs=[]; raws=[]; SUB=rep and T%2==0 and 'selftest' not in OPT
    for X in (fA,fB):
        s=[{**fE,**X}]
        raw={}
        for t in range(H):
            s.append(step(s[-1],t))
            if (t+1)%T==0:
                raw[t+1]=s[-1]
                if SUB: s[-1]={c:(X if c in bs else fE)[c] for c in N[t+1]}   # equality is demanded below
        raws.append(raw)
        runs.append(s)
    for i,X in enumerate((fA,) if TW or 'one' in OPT else (fA,fB)):
        R=runs[i]; O=runs[1-i]
        
        for k in range(1,R_+1): ends.append(('run',i,0,None,{c:raws[i][k*T][c] for c in box},k*T))
        for t in range(0 if 'nofault' in OPT else (R_-1)*T):
            for c in box:
                if r[c]==c and not upd(c,t):
                    d={c:-R[t][c]}
                    for u in range(t,H):
                        cand=set(d)
                        for x in d: cand.update(nbrs(x))
                        nd={}
                        for x in cand:
                            if x not in N[u+1]: continue
                            old=d.get(x,R[u][x])
                            if upd(x,u):
                                new=net.xor(old,net.f([d.get(n,R[u][n]) for n in nbrs(x)]))
                            else: new=old
                            if new!=R[u+1][x]: nd[x]=new
                        d=nd
                        if (u+1)%T==0 and (u+1)//T>=t//T+2:
                            ends.append(('fault',i,t,c,{x:d.get(x,R[u+1][x]) for x in box},u+1))
                            if 'sh1' in OPT:   # all cells next to the box are normal again too
                                for x in {y for z in box for y in nbrs(z)}-bs: late.append((d.get(x,R[u+1][x]),R[u+1][x]))
                            if SUB: d={x:l for x,l in d.items() if x not in bs}
        for t in range(1,1 if 'noexch' in OPT else (R_-1)*T+1):
            s={c:(R if c in bs else O)[t][c] for c in N[t]}
            for u in range(t,H):
                s=step(s,u)
                if (u+1)%T==0 and (u+1)//T>=(t-1)//T+2: ends.append(('exch',i,t,None,{x:s[x] for x in box},u+1)); s={**s,**({x:X[x] for x in box} if SUB else {})}
    seen=set()
    def eq(a,b):
        k=(a,b)
        if a==b or k in seen: return
        seen.add(k); net.cl.extend([(-a,b),(a,-b)])
    for x,y in late: eq(x,y)
    for k,i,t,c,s,_ in ends:
        for x in box: eq(s[x],(fA,fB)[i][x])
    if rep:
        for i in (0,1):
            for k in range(1,R_):
                for c in N[k*T]-bs: eq(raws[i][k*T][c],fE[c])
    if 'blind' in OPT:
        for t in range(1,H+1):
            for c in N[t]-bs: eq(runs[0][t][c],runs[1][t][c])
    ds=[]                                 # some cell has A=0, B=1 (up to names)
    for c in A:
        d=net.var(); ds.append(d); net.cl+=[(-d,-A[c]),(-d,B[c])] if 'one' not in OPT else []
    if 'one' in OPT: ds=[ds[0],-ds[0]]
    net.cl.append(tuple(ds))
    for p in (0,1):                       # each spatial sublattice may be complemented
        x=[c for c in E if sum(c)%2==p]
        x.sort(key=lambda c:(sum(max(0,-c[i],c[i]-dim[i]+1) for i in range(3)),c))
        net.cl.append((-E[x[0]],))
    return net,E,A,B,fE,fA,fB,ends,N,box

# ---- plain simulator, straight from the definition ----
def sim(s,dim,o,t0,t1,R):
    for t in range(t0,t1):
        cnt={}
        for c in s:
            for n in nbrs(c): cnt[n]=cnt.get(n,0)+1
        s=set(s)
        for c,k in cnt.items():
            if k in(2,3,4) and (sum(c)+t+o)%2==1: s^={c}
    return s
def allruns(dim,T,o,E,A,B):
    box=set(itertools.product(*map(range,dim))); res={}; H=[]
    for X in (A,B):
        h=[set(E)|set(X)]
        for t in range(R_*T): h.append(sim(h[-1],dim,o,t,t+1,0))
        H.append(h)
    for i in (0,1):
        for k in range(1,R_+1): res['run',i,0,None,k*T]=H[i][k*T]&box
        if 'nofault' not in OPT:
          for t in range((R_-1)*T):
            for c in box:
                if (sum(c)+t+o)%2==0:
                    z=sim(H[i][t]^{c},dim,o,t,(t//T+2)*T,0)
                    for k in range(t//T+2,R_+1): res['fault',i,t,c,k*T]=z&box; z=sim(z,dim,o,k*T,k*T+T,0) if k<R_ else z
        if 'noexch' not in OPT:
          for t in range(1,(R_-1)*T+1):
            k0=(t-1)//T+2; z=sim((H[i][t]&box)|(H[1-i][t]-box),dim,o,t,k0*T,0)
            for k in range(k0,R_+1): res['exch',i,t,None,k*T]=z&box; z=sim(z,dim,o,k*T,k*T+T,0) if k<R_ else z
    return res,H,box
def check(dim,T,o,E,A,B,rep,NT):
    res,H,box=allruns(dim,T,o,E,A,B); assert set(A)!=set(B) or 'one' in OPT
    bad=[k for k,v in res.items() if v!=set((A,B)[k[1]])]
    if rep: bad+=[('rep',i) for i in (0,1) if (H[i][T]^set(E))&(NT-box)]
    if 'sh1' in OPT:
        sh={y for z in box for y in nbrs(z)}-box
        for i in (0,1):
            for t in range((R_-1)*T):
                for c in box:
                    if (sum(c)+t+o)%2==0:
                        for k in range(t//T+2,R_+1):
                            if (sim(H[i][t]^{c},dim,o,t,k*T,0)^H[i][k*T])&sh: bad.append(('shell',i,t,c,k))
    if 'blind' in OPT: bad+=[('blind',t) for t in range(R_*T+1) if (H[0][t]^H[1][t])&(NN[t]-box)]
    return bad

def main():
    dim=tuple(map(int,sys.argv[1].split('x'))); T,o=int(sys.argv[2]),int(sys.argv[3])
    sym=sys.argv[4]; rep=int(sys.argv[5]); lim=float(sys.argv[6]); t0=time.time()
    name=f"{sys.argv[1]}_T{T}_o{o}_{sym}_r{rep}"+"".join("_"+x.replace("=","") for x in sorted(OPT-{"selftest"}))
    net,E,A,B,fE,fA,fB,ends,N,box=build(dim,T,o,sym,rep)
    if 'selftest' in OPT:
        rnd=random.Random(1); nchk=0; dens=[.5,.1,.3,.05]
        for it in range(8 if R_==2 else 2):
            val=[None]*(net.n+1); p=dens[it%4]
            for v in list(E.values())+list(A.values())+list(B.values()): val[abs(v)]=rnd.random()<p
            L=lambda l:val[l] if l>0 else not val[-l]
            for v,k,a in net.gates:
                val[v]=(L(a[0])!=L(a[1])) if k=='x' else sum(map(L,a)) in(2,3,4)
            gc={v for v,_,_ in net.gates}; defcl=0
            on=lambda f:{c for c in f if L(f[c])}
            res,H,_=allruns(dim,T,o,on(fE),on(fA),on(fB))
            for k,i,t,c,s,te in ends:
                assert {x for x in box if L(s[x])}==res[k,i,t,c,te],(k,i,t,c); nchk+=1
        n2=Net(); ls=[n2.var() for _ in range(6)]; v=n2.f(ls)      # gate clauses, all 128 rows
        for bits in itertools.product((0,1),repeat=7):
            ok=all(any(bits[abs(l)-1]==(l>0) for l in c) for c in n2.cl)
            assert ok==(bits[6]==(sum(bits[:6]) in(2,3,4)))
        print(name,'selftest ok',nchk,'runs compared',len(ends),'ends'); return
    w=f"{HERE}/w"; os.makedirs(w,exist_ok=True); cnf=f"{w}/{name}.cnf"; prf=f"{w}/{name}.lrat"
    with open(cnf,'w') as f:
        f.write(f"p cnf {net.n} {len(net.cl)}\n"); f.write(''.join(' '.join(map(str,c))+' 0\n' for c in net.cl))
    tb=time.time()-t0
    p=subprocess.run(['cadical','-q','-t',str(max(1,int(lim-tb))),'--lrat','--no-binary',cnf,prf],capture_output=True,text=True)
    ts=time.time()-t0-tb; info=f"vars {net.n} clauses {len(net.cl)} build {tb:.1f}s solve {ts:.1f}s"
    if p.returncode==10:
        val={}
        for l in p.stdout.split('\n'):
            if l.startswith('v'):
                for x in map(int,l[1:].split()): val[abs(x)]=x>0
        on=lambda f:sorted(c for c in f if val[abs(f[c])]==(f[c]>0))
        d=dict(a=list(dim),T=T,o=o,E=on(fE),A=on(fA),B=on(fB),sym=sym,repeat=rep,options=sorted(OPT))
        global NN; NN=N; bad=check(dim,T,o,d['E'],d['A'],d['B'],rep,N[T])
        json.dump(d,open(f"{HERE}/{name}.json",'w'))
        print(name,'found',info,'simulator:', 'ok' if not bad else ('BAD',bad)); os.remove(prf)
    elif p.returncode==20:
        q=subprocess.run([HERE+'/lrat',cnf,prf],capture_output=True,text=True)
        print(name,'impossible',info,'checker:',q.stdout.strip(),f"{time.time()-t0-tb-ts:.1f}s",f"proof {os.path.getsize(prf)>>20}MB")
    else: print(name,'no answer',info,p.returncode,p.stderr[:200]); os.path.exists(prf) and os.remove(prf)
main()
