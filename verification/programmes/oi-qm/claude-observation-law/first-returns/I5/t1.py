import itertools, math, random
from fractions import Fraction as Fr
def h(p): return 0 if p in(0,1) else -p*math.log2(p)-(1-p)*math.log2(1-p)
# --- local rule, movers as frozenset of (axis,sign)
def coll(m,mv,law='mirror'):
    if len(mv)==1 and law!='off':
        (a,s),=mv
        if law=='mirror': return (1,mv) if m==0 else (0,frozenset([(a,-s)]))
        if law=='stamp': return (1,mv)
    return (m,mv)      # 'relay' and 'off': nothing changes
for d in (1,2,3):
    dirs=[(a,s) for a in range(d) for s in(1,-1)]
    st=[(m,frozenset(c)) for m in(0,1) for r in range(2*d+1) for c in itertools.combinations(dirs,r)]
    assert len({coll(*x) for x in st})==len(st)
    ng=0
    for perm in itertools.permutations(range(d)):
        for sg in itertools.product((1,-1),repeat=d):
            g=lambda mv:frozenset((perm[a],s*sg[a]) for a,s in mv); ng+=1
            for m,mv in st:
                m2,v2=coll(m,mv); assert coll(m,g(mv))==(m2,g(v2))
    print('P1 d',d,'states',len(st),'group',ng,'bijective+covariant OK; stamp injective:',len({coll(m,v,'stamp') for m,v in st})==len(st))
def run(d,env,L,T,starts,law='mirror'):
    """env dict: cell->bit, sparse; starts list of (time) emissions from cell 0 along +x axis. returns static dict, first passage times of cell L"""
    stat=dict(env); mov={}; first=[]
    e0=(1,)+(0,)*(d-1)
    for t in range(T):
        # collisions
        new={}
        for c,mv in mov.items():
            m,v2=coll(stat.get(c,0),mv,law); 
            if m: stat[c]=1
            else: stat.pop(c,None)
            if c==(L,)+(0,)*(d-1) and (0,1) in v2 and mv==frozenset([(0,1)]): first.append(t)
            for a,s in v2:
                n=list(c); n[a]+=s; n=tuple(n); new[n]=new.get(n,frozenset())|{(a,s)}
        if t in starts:
            o=(0,)*d
            stat[o]=1; new[e0]=new.get(e0,frozenset())|{(0,1)}
        mov=new
    return stat,first
bad=0;n=0
for d in (1,2,3):
  for L in range(1,9 if d==1 else 6):
    for bits in itertools.product((0,1),repeat=L+1):   # cells 1..L+1
        z=(0,)*(d-1); env={(x+1,)+z:1 for x in range(L+1) if bits[x]}
        T=3*L+12
        s,f=run(d,env,L,T,(0,)); n+=1
        ones=sum(bits[:L])
        if f[0]!=L+2*ones: bad+=1
        for x in range(1,L+1):
            if s.get((x,)+z,0)!=1-bits[x]: bad+=1    # bits[x] = m_{x+1}
print('P2,P3 environments',n,'failures',bad)
for law in('off','relay','stamp'):
    s0,f0=run(1,{},4,20,(),law); s1,f1=run(1,{},4,20,(0,),law)
    print('control',law,'arrival',f1,'static bit 2 with/without command',s1.get((2,),0),s0.get((2,),0))
for p in(Fr(0),Fr(1,10),Fr(1,4),Fr(1,2)):
    L=4;P={0:Fr(0),1:Fr(0)};S={0:Fr(0),1:Fr(0)}
    for bits in itertools.product((0,1),repeat=L+1):
        w=Fr(1)
        for b in bits: w*= p if b else 1-p
        env={(x+1,):1 for x in range(L+1) if bits[x]}
        for c in(0,1):
            s,_=run(1,env,L,3*L+12,(0,) if c else ()); P[c]+=w*s.get((2,),0)
            s,_=run(1,env,L,3*L+12,(0,) if c else (),'stamp'); S[c]+=w*s.get((2,),0)
    I=lambda P:h(float((P[0]+P[1])/2))-(h(float(P[0]))+h(float(P[1])))/2
    print('P4 p',p,'P(1|c)',P[0],P[1],'I=%.4f 1-h=%.4f'%(I(P),1-h(float(p))),'stamp I=%.4f'%I(S))
# P5
for L in range(1,7):
    _,f=run(1,{},L,12*L+40,(0,4*L+10)); _,g=run(1,{},L,12*L+40,(4*L+10,))
    # after first mover cells ..L+big are 1
    print('P5 L',L,'2nd arrival delay with/without 1st',f[-1]-(4*L+10),g[0]-(4*L+10), 'all passages',f)
