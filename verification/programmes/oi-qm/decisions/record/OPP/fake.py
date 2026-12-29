import itertools, random, sys
from collections import defaultdict
# exact: enumerate all unknown digits; state = lists x,p. knowledge = values of shown digits.
def And(q,xs,v):   # indicator all==v, and polynomial derivatives
    def d(y): return (1-pow(y,q-1,q))%q
    def dd(y): return (-(q-1)*pow(y,q-2,q))%q if q>2 else (-1)%q
    A=1
    for y in xs: A=A*d((y-v)%q)%q
    g=[]
    for i in range(len(xs)):
        t=dd((xs[i]-v)%q)
        for j,y in enumerate(xs):
            if j!=i: t=t*d((y-v)%q)%q
        g.append(t)
    return A,g
def Eq(q,xs):
    A=0;g=[0]*len(xs)
    for v in range(q):
        a,h=And(q,xs,v);A+=a;g=[(s+t)%q for s,t in zip(g,h)]
    return A%q,g
def T(q,S,cs,a,b,kind='and',s=1,v=1):
    x,p=S; A,g=And(q,[x[c] for c in cs],v) if kind=='and' else Eq(q,[x[c] for c in cs])
    p[a]=(p[a]+s*A*x[b])%q; p[b]=(p[b]+s*A*x[a])%q
    for c,h in zip(cs,g): p[c]=(p[c]+s*h*x[a]*x[b])%q
def cp(q,S,a,b,s=1):  # x_b += x_a, p_a -= p_b
    x,p=S; x[b]=(x[b]+s*x[a])%q; p[a]=(p[a]-s*p[b])%q
def turn(q,S,a): x,p=S; x[a],p[a]=(-p[a])%q,x[a]
def judge(q,n,known,plan,show,R=0):
    """known: dict ('x',i)->val. returns chance that both record digits are certain, chance each, reversible?"""
    dig=[(t,i) for i in range(n) for t in 'xp']; free=[d for d in dig if d not in known]
    post=defaultdict(lambda: defaultdict(int)); tot=0; seen=set()
    for vals in itertools.product(range(q),repeat=len(free)):
        D=dict(known);D.update(zip(free,vals)); S=([D['x',i] for i in range(n)],[D['p',i] for i in range(n)])
        st=(S[0][R],S[1][R]); plan(S); seen.add((tuple(S[0]),tuple(S[1])))
        post[tuple(S[0][i] for i in show)][st]+=1; tot+=1
    both=sum(sum(c.values()) for c in post.values() if len(c)==1)/tot
    guess=sum(max(c.values()) for c in post.values())/tot
    return both,guess,len(seen)==tot
if __name__=='__main__':
    q=2
    print("1. q=2 commutator attack: cells R=0,b=1,controls 2..r+1,shows; (chance both certain, best guess, reversible)")
    for kind in('and','eq'):
        for r in(1,2,3):
            cs=list(range(2,2+r)); d1,d2=2+r,3+r; n=4+r
            def mk(use=True,turned=True):
                kn={('x',1):0,('x',d1):0,('x',d2):0}; kn.update({('x',c):1 for c in cs[1:]}); kn[('p' if turned else 'x',2)]=0 if turned else 1
                def pl(S):
                    if use:T(q,S,cs,0,1,kind)
                    cp(q,S,0,1)
                    if use:T(q,S,cs,0,1,kind)
                    cp(q,S,0,1)
                    turn(q,S,2);cp(q,S,2,d1);turn(q,S,0);cp(q,S,0,d2)
                return kn,pl
            print(kind,'r',r,'attack',judge(q,n,*mk(),[d1,d2]),'without T',judge(q,n,*mk(False),[d1,d2]),'all controls facts',judge(q,n,*mk(True,False),[d1,d2]))
    q=3
    print("2. q=3, one contact, R is a control, digits agree at 0; a=helper with p known, b x=1")
    for r in(1,2,3):
        cs=[0]+list(range(3,2+r)); d1,d2=2+r,3+r;n=4+r
        for use in(1,0):
            kn={('p',1):0,('x',2):1,('x',d1):0,('x',d2):0};kn.update({('x',c):0 for c in cs[1:]})
            def pl(S):
                if use:T(q,S,cs,1,2,'and',1,0)
                turn(q,S,1);cp(q,S,1,d1);turn(q,S,0);cp(q,S,0,d2)
            print('r',r,'T' if use else 'without T',judge(q,n,kn,pl,[d1,d2]))
    q=2
    print("3./4. r=1 with cover cells E; cells R0 b1 c2 d3 d4 E5 E6")
    def run(mode):
        kn={('x',1):0,('p',2):0,('x',3):0,('x',4):0,('x',5):0,('x',6):0}
        E=[5,6] if mode!='same' else [5,5]
        def pl(S):
            cp(q,S,2,E[0]);T(q,S,[2],0,1);cp(q,S,0,1);cp(q,S,2,E[1]);T(q,S,[2],0,1);cp(q,S,0,1)
            if mode=='late': cp(q,S,2,5);cp(q,S,2,6)
            turn(q,S,2);cp(q,S,2,3);turn(q,S,0);cp(q,S,0,4)
        return judge(q,7,kn,pl,[3,4])
    for m in('fresh','same','late'): print(m,run(m))
    print("5. machine cells never turned: R0, m1, b2, w3, d4; logic x_w += x_m x_b with kicks")
    def tof(S,a,b,c): x,p=S; x[c]=(x[c]+x[a]*x[b])%2; p[a]=(p[a]-p[c]*x[b])%2; p[b]=(p[b]-p[c]*x[a])%2
    for use in('logic','ordinary copy','none'):
        def pl(S):
            cp(q,S,0,1)
            if use=='logic': tof(S,1,2,3);cp(q,S,1,2);tof(S,1,2,3);cp(q,S,1,2)
            elif use=='ordinary copy': cp(q,S,1,3)
            cp(q,S,0,1);turn(q,S,0);cp(q,S,0,4)
        print(use,judge(q,5,{('x',i):0 for i in(1,2,3,4)},pl,[3,4]))
