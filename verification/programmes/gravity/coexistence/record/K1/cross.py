# crossed tracks, q=2, raw rule in a 3-D box (torus 40x40x40, errors followed 17 ticks so that nothing meets around the torus)
import numpy as np, itertools, sys
L=40
x,y,z=np.indices((L,)*3)
u=np.array([0,0,1,0,1,1,1,0,1,0]);w=np.array([1,1,0,1,0,0,0,1,0,1])
g=[u,w,1-u,1-w]
even=(x+y+z)%2==0
def bg(t):
    # class C = cells with x+y+z+t even: tracks along x and z ; class D (odd): the same turned, tracks along y and z
    a=g[t%4][(3*y+5*z)%10]; b=g[t%4][(3*x+5*z)%10]
    return np.where((x+y+z+t)%2==0,a,b)
def step(p,c): return ((sum(np.roll(c,s,a) for a in range(3) for s in(1,-1))+1)//3-p)%2
def run(err,T,ph=0):
    p,c=bg(ph),bg(ph+1)
    p=p.copy();c=c.copy()
    for s,r in err: (c if s else p)[r]^=1
    for t in range(1,T+1):
        yield t,c!=bg(ph+t); p,c=c,step(p,c)
if __name__=='__main__':
    for t in range(8): assert np.array_equal(step(bg(t),bg(t+1)),bg(t+2))
    print('background solves the raw rule on all cells, period 4')
    o=20;T=17;acc=np.zeros((L,)*3);n=0;mx=0;kinds={}
    for ph in range(4):
        for r in itertools.product(range(o,o+10),repeat=3):
            if r[1]>=o+10 : continue
            if (r[0]-o)>=10 or (r[2]-o)>=2: continue   # n mod 10 depends on y+.. and z mod 2; x,y,z mod (10,10,2) is a full period
            b0=int(bg(ph+1)[r])
            for t,d in run([(1,r)],T,ph): mx=max(mx,int(d.sum()))
            # last t=T
            c=np.argwhere(d)-np.array(r); val=bg(ph+T)
            for e in c:
                acc[tuple((e+o)%L)]+=(1-2*int(val[tuple((e+np.array(r))%L)]))*(1-2*b0)
            k=tuple(sorted(map(tuple,((c+o)%L-o).tolist())));kinds[k]=kinds.get(k,0)+1;n+=1
    print('errors',n,'max cells ever',mx);
    for k,v in sorted(kinds.items(),key=lambda a:-a[1]):print('  at tick',T,k,v)
    ax=np.arange(L)-o;m=acc/n
    X=[np.reshape(ax,[-1 if i==j else 1 for j in range(3)]) for i in range(3)]
    print('mean signed response: total',m.sum(),'second moments / n^2 (n=16 steps):\n',np.array([[ (m*X[i]*X[j]).sum()/16**2 for j in range(3)] for i in range(3)]))
