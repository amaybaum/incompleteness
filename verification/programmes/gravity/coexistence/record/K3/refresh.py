# a travelling bit that lets the world vote on it, stripes, q=2.  One bit = right mover present / absent.
# Period: fan-out to three copies (2 fresh left movers) -> reflection of one copy (2 fresh) -> vote (1 fresh) -> two hops (4 fresh).
from chain2 import *
HS=(((0,-1),(-1,0),2),((0,-1),(-1,0),0));G,HH,GH=4,8,4
def build(n):
    "fresh movers for n periods; carrier (column, ray, tick) before every period and at the end"
    c,r,t=(0,0),0,0;F=[];st=[(c,r,t)]
    for k in range(n):
        f,c,r,t=period(c,r,t,HS,G,HH,gh=GH);F+=f;st.append((c,r,t))
    return F,st
def run(msg,F,T,new={},old={}):
    "new/old: {tick: cells} changed on the newest / on the older of the two slices held at that tick"
    P,C=place([((0,0),0,1)]*msg+F)
    for t in range(T+1):
        if t: P,C=step3(P,C)
        P=set(P)^set(old.get(t,()));C=set(C)^set(new.get(t,()))
    return P,C
def has(P,C,T,c,r): return (*c,r+T) in C and (*c,r+T-1) in P
def faults(kinds,st):
    """kinds: one string per period: '' none; p, q: that copy as a whole removed (or added) at the tick of the vote; l: the
    reflected copy; P, Q: only the one mark counted in the vote"""
    new,old={},{}
    for ks,(c,r,t) in zip(kinds,st):
        tv=t+G+HH+2;z=r+t+G+HH;co={'p':(c[0]+1,c[1]-1),'q':(c[0]-1,c[1]-1),'l':c}
        for k in ks:
            new.setdefault(tv,[]).append((*co[k.lower()],z))
            if k in 'pq':old.setdefault(tv,[]).append((*co[k],z-1))
    return new,old
def right(msg,F,st,kinds):
    f=faults(kinds,st);P,C=place([((0,0),0,1)]*msg+F);o=[];ends={s[2]:s for s in st[1:]}
    for t in range(st[-1][2]+1):
        if t: P,C=step3(P,C)
        P=set(P)^set(f[1].get(t,()));C=set(C)^set(f[0].get(t,()))
        if t in ends: s=ends[t];o.append(has(P,C,t,*s[:2])==bool(msg))
    return o
if __name__=='__main__':
    import itertools,random
    F,st=build(4);print('after n periods (column, ray, tick)',st,'fresh per period',len(F)//4)
    for msg in(0,1):
        P,C=run(msg,F,st[-1][2]+40);T=st[-1][2]+40;R,L=rl(P,C,T);print('bit',msg,'marks',len(C),'free movers',len(R)+len(L))
    for K in(['','p','q','l'],['','P','Q','l']):
        bad=sum(not all(right(m,F,st,ks)) for ks in itertools.product(K,repeat=4) for m in(0,1));print('all sequences of faults over 4 periods',K,2*4**4,'runs, wrong at any period:',bad)
    F,st=build(12);rng=random.Random(9);bad=0
    for i in range(40):
        ks=[rng.choice(['','p','q','l','P','Q']) for _ in range(12)];bad+=not all(right(i%2,F,st,ks))
    print('40 random fault sequences over 12 periods, wrong:',bad)
    print('control, two wrong copies in period 1:',[right(m,F,st,['pq'])[0] for m in(0,1)],[right(m,F,st,['pl'])[0] for m in(0,1)])
