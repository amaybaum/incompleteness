"""Half-world of the two source columns = ONE line u with second-order rule u(t+2,z)=u(t,z) xor [u(z-1)+u(z+1) > u(z)] at t+1.
Closure test: collect windows of width w (symbols (old,new,parity z+t)), complete under the rule, look at the graph."""
import random,sys
def step(o,n):
    L=len(o); return n,[o[z]^((n[z-1]+n[(z+1)%L])>n[z]) for z in range(L)]
def start(L,c,up,dn,src=True):
    o=[0]*L;n=[0]*L
    if src: o[c]^=1;n[c+1]^=1;n[c]^=1
    for z in up: o[c-z]^=1;n[c-z+1]^=1
    for z in dn: o[c+z]^=1;n[c+z-1]^=1
    return o,n
def sym(o,n,t,c): return [(o[z],n[z],(z-c+t)%2) for z in range(len(o))]
if __name__=='__main__':
    r=random.Random(1); w=int(sys.argv[1]); P=set()
    for k in range(int(sys.argv[2])):
        p,q=r.choice([(.5,.5),(.9,.9),(.1,.1),(1,1),(.3,0),(0,.3),(.8,.2),(0,0)])
        up=[z for z in range(5,90,2) if r.random()<p]; dn=[z for z in range(4,90,2) if r.random()<q]
        L=420;c=L//2;o,n=start(L,c,up,dn)
        for t in range(100):
            s=sym(o,n,t,c)
            for z in range(100,L-100-w): P.add(tuple(s[z:z+w]))
            o,n=step(o,n)
    print('w',w,'windows',len(P))
    def img(x):  # image of a word of length m -> m-2
        return tuple((x[i][1],x[i][0]^((x[i-1][1]+x[i+1][1])>x[i][1]),1-x[i][2]) for i in range(1,len(x)-1))
    for it in range(30):
        ext={}
        for a in P: ext.setdefault(a[:-1],[]).append(a[-1])
        new=set()
        for a in P:
            for b in ext.get(a[1:],()):
                for d in ext.get(a[2:]+(b,),()):
                    y=img(a+(b,d))
                    if y not in P: new.add(y)
        if not new: print('CLOSED after',it,'rounds, windows',len(P)); break
        P|=new
        print(' added',len(new))
        if len(P)>60000: break
