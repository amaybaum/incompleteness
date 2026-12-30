"""leave.py design.json [-v]  -- independent exact check of 'every flip leaves'.
CELL = ones of one period cell at tick 0, content A in the store at the origin. Cell p is 'now' at tick t iff x+y+z+t+o even.
Everything is kept as the finite set of cells that differ from the endless A-crystal, so there is no edge and no wrap-around.
Escape argument (exact): from tick t0 every group g, run ALONE in the crystal, is after M ticks itself shifted by a nonzero
period vector v(g). For any two groups (and group against rest set = B-difference + store) some axis has a gap >=3 at every tick
of the cycle and the shift doesn't shrink it. Then no cell ever has neighbours in two groups, so the union is the true damage for ever."""
import sys,json
from math import gcd
N6=((1,0,0),(-1,0,0),(0,1,0),(0,-1,0),(0,0,1),(0,0,-1)); F=(0,0,1,1,1,0,0)
CAP=1500
class Med:
    def __init__(s,d):
        s.T=d['T'];s.o=d['o'];s.CR=tuple(d['CR']);assert all(c%2==0 for c in s.CR),'odd space period: double it'
        s.P=s.T if s.T%2==0 else 2*s.T
        cx,cy,cz=s.CR; one=set(map(tuple,d['CELL']))
        cur={(x,y,z):int((x,y,z) in one) for x in range(cx) for y in range(cy) for z in range(cz)}
        s.st=[cur]; s.n=[]
        for t in range(s.P):
            n={p:sum(cur[(p[0]+e[0])%cx,(p[1]+e[1])%cy,(p[2]+e[2])%cz] for e in N6) for p in cur}
            s.n.append(n); cur={p:cur[p]^(F[n[p]] if (sum(p)+t+s.o)%2 else 0) for p in cur}; s.st.append(cur)
        s.ret=[p for p in cur if s.st[0][p]!=cur[p]]
        s.retT=[p for p in cur if s.st[0][p]!=s.st[s.T][p]]
    def step(s,X,t):
        cx,cy,cz=s.CR;st=s.st[t%s.P];n=s.n[t%s.P];o=(t+s.o)%2;dn={}
        for (x,y,z) in X:
            if (x+y+z+o)%2==0:
                g=1-2*st[x%cx,y%cy,z%cz]
                for a,b,c in N6:
                    q=(x+a,y+b,z+c);dn[q]=dn.get(q,0)+g
        Y=set(X)
        for q,k in dn.items():
            if k:
                m=n[q[0]%cx,q[1]%cy,q[2]%cz]
                if F[m]!=F[m+k]: Y.symmetric_difference_update((q,))
        return Y
def box(X): return tuple((min(p[i] for p in X),max(p[i] for p in X)) for i in range(3))
def groups(X):
    left=set(X);out=[]
    while left:
        s=[left.pop()];g=set(s)
        while s:
            x,y,z=s.pop()
            near=[p for p in left if abs(p[0]-x)+abs(p[1]-y)+abs(p[2]-z)<=2]
            for p in near: left.discard(p);g.add(p);s.append(p)
        out.append(g)
    return out
def apart(b1,v1,b2,v2):
    for i in range(3):
        if all(p[i][0]-q[i][1]>=3 for p,q in zip(b1,b2)) and v1[i]>=v2[i]: return True
        if all(q[i][0]-p[i][1]>=3 for p,q in zip(b1,b2)) and v1[i]<=v2[i]: return True
    return False
def escape(m,X,t0,rest,cyc):
    """rest: list of boxes of (B-difference+store) over ticks; returns (M,vs) or None"""
    G=groups(X)
    if len(G)>40: return None
    M=cyc;info=[]
    for g in G:
        Y=g;bs=[]
        for u in range(cyc):
            bs.append(box(Y)) if Y else None
            Y=m.step(Y,t0+u)
        if len(Y)!=len(g): return None
        b0,b1=box(g),box(Y);v=tuple(b1[i][0]-b0[i][0] for i in range(3))
        if v==(0,0,0) or any(v[i]%m.CR[i] for i in range(3)): return None
        if {(p[0]+v[0],p[1]+v[1],p[2]+v[2]) for p in g}!=Y: return None
        info.append((bs,v,g))
    R=[rest]*cyc
    for i,(b,v,g) in enumerate(info):
        if not apart(b,v,R,(0,0,0)): return None
        for b2,v2,_ in info[:i]:
            if not apart(b,v,b2,v2): return None
    return [(len(g),v) for _,v,g in info]
def main(fn,verbose=False,tmax=96):
    d=json.load(open(fn));m=Med(d);a=d['a'];S=[(x,y,z) for x in range(a[0]) for y in range(a[1]) for z in range(a[2])]
    A=set(map(tuple,d['A']));B=set(map(tuple,d['B']));C0={p for p in S if m.st[0][tuple(p[i]%m.CR[i] for i in range(3))]}
    ok=True
    def say(name,good,txt=''):
        nonlocal ok;ok&=bool(good);print(('ok   ' if good else 'FAIL ')+name,txt)
    assert A<=set(S) and B<=set(S)
    say('CELL holds content A',A==C0,'' if A==C0 else f'CELL store {sorted(C0)} A {sorted(A)}')
    say('A everywhere returns after T',not m.retT and not m.ret,f'{len(m.retT)} cells differ')
    D=[set(A^B)]
    for t in range(m.P): D.append(m.step(D[-1],t))
    say('B in one store returns after T',D[m.T]==D[0],f'differing cells per tick {[len(x) for x in D[:m.T+1]]}')
    say('A and B differ in >=3 cells' if A!=B else 'one content only (A=B)',A==B or len(A^B)>=3,len(A^B))
    outside=sorted(set().union(*D)-set(S)); print('     cells outside the store that carry the value during a round:',len(outside))
    if m.ret or D[m.P]!=D[0]: print('RESULT: FAIL (no return)');return False
    rest=box(set(S).union(*D)); R0=max(m.T,2); SS=set(S)
    cyc=0;l=1
    base=m.P
    bad=0;tot=0;summ={}
    for name,Dd in (('A',[set()]*(m.P+1)),('B',D)):
        if name=='B' and A==B: continue
        for q in S:
            for tf in range(R0):
                tot+=1;X=set(Dd[tf%m.P]);X^={q};t=tf;wrong=[];res=None;mx=0
                while t<tmax:
                    X=m.step(X,t);t+=1
                    dam=X^Dd[t%m.P];mx=max(mx,len(dam))
                    if t%4==0 and t>=8 and dam&SS: wrong.append(t)
                    if len(dam)>CAP: break
                    if t%m.P==0 and t>=8 and len(dam)<=60 and not res:
                        for k in (1,2,3,4,6,8):
                            res=escape(m,dam,t,rest,k*m.P)
                            if res: res=(t,k*m.P,res);break
                        if res: break
                    if wrong and len(dam)>300: break
                good=res is not None and not wrong
                bad+=not good
                if verbose or not good: print(f'     {name} flip {q} tick {tf}:','leaves' if res else f'NOT shown to leave (tick {t}, {len(dam)} changed)',res or '','store wrong at '+str(wrong[:6]) if wrong else 'store right')
                key=str((res[1],res[2]) if res else None);summ[key]=summ.get(key,0)+1
    say('every flip leaves for ever and store right from tick 8 on',bad==0,f'{tot-bad} of {tot}')
    for k,c in summ.items(): print(f'     {c} flips: (cycle, [(cells, shift)...]) = {k}')
    # exchange: own store, everything outside from the other content, at tick t of round 1
    if A!=B:
        ex=[]
        for name in 'AB':
            for t0 in range(m.T):
                X=(D[t0]-SS) if name=='A' else (D[t0]&SS)
                own=set() if name=='A' else D[0]&SS
                for rnd in (1,2):
                    for t in range(t0 if rnd==1 else m.T,rnd*m.T): X=m.step(X,t)
                    if rnd==1: r1=(X&SS)==own
                r2=(X&SS)==own;ex.append((name,t0,r1,r2))
        say('exchange everything outside at a tick of round 1: store own at end of round 2',all(e[3] for e in ex),[e[:2] for e in ex if not e[3]])
        print('     (already at end of round 1: failures',[e[:2] for e in ex if not e[2]],')')
    print('RESULT:','PASS' if ok else 'FAIL'); return ok
if __name__=='__main__': main(sys.argv[1],'-v' in sys.argv)
