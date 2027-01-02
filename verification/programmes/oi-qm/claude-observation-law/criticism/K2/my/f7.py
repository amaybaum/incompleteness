import numpy as np,time,itertools
exec(open('my/f6.py').read().split("dev={")[0])
# all-unit form of the sign reader: run the device back
def back(a):
    cells=defaultdict(dict)
    for (x,y,c),v in a.items(): cells[x-c[0],y-c[1]][c]=v
    r={}
    for (x,y),n in cells.items():
        S=sum(n.values())
        for c in C:
            v=n.get(c,0)
            if S%2==0: v=S//2-n.get((-c[0],-c[1]),0)
            if v: r[x,y,c]=v
    return r
dev={(0,0,(1,0)):-1,(1,1,(0,1)):-2,(2,2,(0,-1)):1}
a=dev
for j in range(1,13):
    a=back(a)
    if max(abs(v) for v in a.values())==1 and j in(1,2,3,12):
        out=[]
        for s in(1,-1):
            b=dict(a);k=(-1-j,1,(1,0));clash=k in b;b[k]=s
            for t in range(j+60):b=step(b)
            v=b.pop((59,1,(1,0)),0);out.append((v,tuple(sorted(b.items()))))
        print('back',j,'units',len(a),'clash',clash,'carrier out',out[0][0],out[1][0],'devices differ',out[0][1]!=out[1][1],sorted(a.items()) if j<=2 else '')
# vectorised: the return's own search geometry (n.py) with 5 units +-1, with more units, with values +-2
exec(open('my/f2.py').read().split('# conservation')[0]);L=20;T=12;rng=np.random.default_rng(9)
for nu,vals in((5,(-1,1)),(6,(-1,1)),(8,(-1,1)),(5,(-2,-1,1,2))):
    und=rec=tot=0
    for _ in range(4):
        N=5000;a=np.zeros((N,4,L,L),np.int8)
        for _ in range(nu):a[np.arange(N),rng.integers(0,4,N),rng.integers(7,11,N),rng.integers(8,12,N)]=rng.choice(vals,N)
        o=[]
        for b in(1,-1):
            x=a.copy();x[:,0,3,10]+=b
            for t in range(T):x=step(x)
            o.append((x[:,0,15,10]==b));x[:,0,15,10]=0;o.append(x)
        ok=o[0]&o[2];d=(o[1]!=o[3]).any((1,2,3));tot+=N;und+=ok.sum();rec+=(ok&d).sum()
    print('n.py geometry, units',nu,'values',vals,'devices',tot,'both signs leave unchanged',und,'sign recorded',rec,flush=True)
