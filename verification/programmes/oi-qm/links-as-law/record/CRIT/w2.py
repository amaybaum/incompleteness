# third mode of the rebuilt law: additive. No sign term AND no carry 1+1=2 in the phases, no change of sense in an odd turn.
from w import *
class A(W):
    def __init__(s,n,sign=False): W.__init__(s,n,False)
    def cp(s):
        t=A(s.n); t.free=s.free[:]; t.ph=s.ph[:]; t.L=s.L[:]; t.x=s.x[:]; return t
    def addphase(s,p,k,vs):
        p%=4
        if k and p%2: p^=2
        for v in vs: s.ph[v]^=p
        if p%2:
            for a,b in itertools.combinations(vs,2): s.tog(a,b)
    def pair(s,S,R):
        if s.free[R] and s.free[S]:
            s.x[R]^=s.x[S]; p=s.ph[R]; old=s.nb(R); s.ph[S]^=p
            for b in old:
                if b!=S: s.tog(S,b)
            if p%2: s.tog(R,S)
        else:
            if s.free[R] and not s.L[S]>>R&1:
                s.x[R]^=s.x[S]; vs=s.nb(S); k=s.ph[S]; old=s.nb(R); p=s.ph[R]
                if k and p%2: s.ph[R]^=2
                s.addphase(p,k,vs)
                if p%2:
                    for v in vs: s.tog(R,v)
                for b in old:
                    if s.free[b]:
                        if k: s.ph[b]^=2
                        for v in vs:
                            if v!=b: s.tog(v,b)
                    else:
                        s.ph[b]^=k
                        for v in vs: s.tog(b,v)
            else: W.pair(s,S,R)
    def phase(s,a):
        if s.free[a]: s.ph[a]^=1
        else: s.addphase(1,s.ph[a],s.nb(a))
    def turn(s,a,T):
        if s.free[a] and s.ph[a]%2 and not s.tied_partner(a):
            s.addphase(s.ph[a],0,s.nb(a))
        else: W.turn(s,a,T)
