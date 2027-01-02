# rounded rule q=2: joint act; unknown digits tracked as sets of values
import itertools
D=[(1,0,0),(-1,0,0),(0,1,0),(0,-1,0),(0,0,1),(0,0,-1)]
add=lambda a,b:tuple(i+j for i,j in zip(a,b))
O=(0,0,0)
def run(law,x,p,w,q=2):
    def start(c,i):
        if c==O: return {x if i==0 else p}
        if c==(1,0,0) and i==0: return {w}
        world=(sum(c)+i)%2+1   # world 1 contains now(O)
        known=(world==1) if c[0]>=1 else (world==2)
        if not known: return set(range(q))
        return {1} if (c,i) in (((2,0,0),0),((3,0,0),1),((-2,0,0),0+1)) else {0}
    memo={}
    def u(c,t):
        if t==0: return start(c,0)
        if t==-1: return start(c,1)
        if (c,t) in memo: return memo[c,t]
        s={0}
        for d in D: s={a+b for a in s for b in u(add(c,d),t-1)}
        g={(a+1)//3 for a in s} if law=="r" else s
        memo[c,t]={(a-b)%q for a in g for b in u(c,t-2)}
        return memo[c,t]
    return {n:(u(c,2),u(c,1)) for n,c in dict(r=O,e=(1,0,0),ee=(2,0,0),me=(-1,0,0)).items()}
for law in "ra":
    T={(x,p,w):run(law,x,p,w) for x,p,w in itertools.product((0,1),repeat=3)}
    for n in ("e","ee","r","me"):
        for i in (0,1):
            for name,k in (("x",0),("p",1)):
                if all(len(T[s][n][i])==1 for s in T) and len({(min(T[s][n][i])+s[k])%2 for s in T})==1: print(law,n,"now" if i==0 else "before","gives",name)
