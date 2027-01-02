import sys,random
from collections import Counter,defaultdict
from hits import D,SY,act,parse,nstep,table,LONE
R1=table([LONE])
def st(a):return nstep(a,R1)
def run(a,T):
    for _ in range(T):a=st(a)
    return a
def cn(a):
    x0=min(p[0] for p in a);y0=min(p[1] for p in a);return frozenset(((p[0]-x0,p[1]-y0),L) for p,L in a.items()),(x0,y0)
def tr(a,P,s,sh=(0,0)):
    k=SY.index(P);sw,fx,fy=k//4,1-2*((k//2)%2),1-2*(k%2)
    f=lambda q:(fx*q[0],fy*q[1]) if not sw else (fy*q[1],fx*q[0])
    o={}
    for p,L in a.items():
        q=f(p);o[(q[0]+sh[0],q[1]+sh[1])]=act(P,s,L)
    return o
if __name__=="__main__":
    kinds={}
    for fn in sys.argv[1:]:
        for E,T,sh,seed,_ in parse(fn):
            a=seed;keys=[]
            for _t in range(T):
                keys.append(a);a=st(a)
            assert a=={(p[0]+sh[0],p[1]+sh[1]):L for p,L in seed.items()}
            key=min(min(tuple(sorted(cn(tr(b,P,s))[0])) for P in SY for s in(1,-1)) for b in keys[:T])
            kinds.setdefault(key,[E,T,sh,seed,0])[4]+=1
    print("kinds",len(kinds))
    for k,(E,T,sh,seed,n) in kinds.items():
        a=seed;w=0;A=sum(sum(L) for L in seed.values())
        for _ in range(T):
            xs=[p[0] for p in a];ys=[p[1] for p in a];w=max(w,max(xs)-min(xs)+1,max(ys)-min(ys)+1);a=st(a)
        print("E",E,"A",A,"period",T,"shift",sh,"largest width",w,"starts",n,"seed",seed)
