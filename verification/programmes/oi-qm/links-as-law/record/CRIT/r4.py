# what is the law without the sign term? relations between contacts, chances only
import itertools, random
from w import *
random.seed(8)
def chances(pl,n,sign,start):
    t=sum(o[0]=='t' for o in start+pl); C={}
    for co in itertools.product((0,1),repeat=t):
        w=W(n,sign); it=iter(co)
        for o in start+pl:
            if o[0]=='t': w.turn(o[1],[next(it),0])
            elif o[0]=='f': w.phase(o[1])
            else: w.pair(o[1],o[2])
        C[tuple(w.x)]=C.get(tuple(w.x),0)+2**-t
    return C
c=lambda a,b:('c',a,b); t=lambda a:('t',a); f=lambda a:('f',a)
REL={'contact twice = nothing':([c(0,1),c(0,1)],[]),
 'copy, add, undo = direct (0-2 through 1)':([c(0,1),c(1,2),c(0,1),c(1,2)],[c(0,2)]),
 'turned contact = contact backwards':([t(0),t(1),c(0,1),t(0),t(1)],[c(1,0)]),
 'turn twice = nothing':([t(0),t(0)],[]),
 'phase cell 4 times = nothing':([f(0)]*4,[]),
 'phase-turn 3 times = nothing':([f(0),t(0)]*3,[]),
 'phase passes the giving cell':([f(0),c(0,1)],[c(0,1),f(0)]),
 'renumbering 0<->1':None}
for sign in(True,False):
    print('sign term',sign)
    for name,r in REL.items():
        bad=0; N=60
        for _ in range(N):
            n=3; mk=lambda k:[random.choice([t(random.randrange(n)),f(random.randrange(n)),c(*random.sample(range(n),2)),c(*random.sample(range(n),2))]) for _ in range(k)]
            s=mk(6); e=mk(4); s=[o for i,o in enumerate(s) if o[0]!='t' or i<4]
            if r: A=chances(r[0]+e,n,sign,s); B=chances(r[1]+e,n,sign,s)
            else:
                P=lambda o:(o[0],)+tuple((1,0,2)[a] for a in o[1:])
                A=chances(e,n,sign,s); B0=chances([P(o) for o in e],n,sign,[P(o) for o in s]); B={(x[1],x[0],x[2]):v for x,v in B0.items()}
            bad+=any(abs(A.get(x,0)-B.get(x,0))>1e-9 for x in set(A)|set(B))
        print('   ',name,': broken in',bad,'of',N)
