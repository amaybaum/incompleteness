from itertools import product
C = [(0,1),(30,1),(31,-1),(35,1)]
L = tuple(product(range(4),range(2)))
OUT = ((-12,348,488),(-12,468,590),(280,374,518),(280,494,620))

def dev(t,layout=C,base=0,sgn=1):
    return {base+sgn*w: a*(1,1,-1,-1)[(t-w)%4] for w,a in layout}

def pulse(t,c,base=0,sgn=1):
    i = (t-c+2)//3
    return {base+sgn*w:(2*(t%2)-1)*(1,0,-2,0,2,0,-1)[n]
            for w in range(i,i+4) if 0 <= (n:=3*w-t+c-2) <= 6 and n%2==0}

def add(*rows):
    ans = {}
    for row in rows:
        for i,z in row.items():
            ans[i]=ans.get(i,0)+z
    return {i:z for i,z in ans.items() if z}

def train(t,T,m,omit=None):
    return add(*(pulse(t-T,c) for k,c in enumerate((0,360+6*m,500)) if omit!=k))

def out(t,T,m):
    return add(*(pulse(t-T,c,0,-1) for c in OUT[2*(T//2)+m]))

def mirror(t,kind,p):
    return dev(t+p,C[:kind],-300,-1)

def step(a,b):
    d = dict.fromkeys((w+delta for w in b for delta in (-1,1)))
    r={w:-v for w,v in a.items()}
    for w in d:
        z = (b.get(w-1,0)+b.get(w+1,0)+1)//3 + r.get(w,0)
        if z: r[w]=z
        elif w in r: del r[w]
    return r

def valid(row):
    return all(-1000 < i < 1000 and abs(z)<=3 for i,z in row.items())

def run(T,m,kind=4,p=0,end=1680,omit=None,source=True,load=True):
    R = {}
    for t in (-41,-40):
        R[t]=add(dev(t) if source else {},train(t,T,m,omit),mirror(t,kind,p) if load else {})
        assert valid(R[t])
    for t in range(-39,end+1):
        r=step(R[t-2],R[t-1])
        if not valid(r): break
        R[t]=r
    return R

def read(R,T,u,k):
    return R.get(T+900+k,{}).get(-300-u,0)+3 if T+900+k in R else None

def near(r,lo=-12,hi=40):
    return {-300-w:z for w,z in r.items() if lo<=-300-w<=hi}

def idle(R,t,kind,p):
    return all(near(R[i])==near(mirror(i,kind,p)) for i in [t,t+1])
