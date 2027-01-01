"""First trials. Signed axial field, single active sector, integer amplitudes."""
from itertools import product

def pulse(w,t,lag=0):
    return (-1 if t%2==0 else 1)*{0:1,2:-2,4:2,6:-1}.get(3*w-t+lag-2,0)

def dev(s,w,t):
    return s[w]*[1,0,-1,0][(t-w)%4] if 0<=w<len(s) else 0

def run(s,start=-26,end=90,lag=0,wl=-15,wr=40):
    sites=range(wl,wr+1)
    a,b=([dev(s,w,t)+pulse(w,t,lag) for w in sites] for t in [start-1,start])
    for t in range(start,end):
        if not (a[0]==b[0]==a[-1]==b[-1]==0): return 'esc'
        c=[0]+[(l+r+1)//3-p for l,r,p in zip(b,b[2:],a[1:])]+[0]
        if max(c)>3 or min(c)<-3: return 'overflow'
        a,b=b,c
    diffs=[[(w,v-dev(s,w,t)) for w,v in zip(sites,row) if v!=dev(s,w,t)] for row,t in [(a,end-1),(b,end)]]
    spots=[w for r in diffs for w,v in r]
    return ('right' if min(spots)>len(s)+1 else 'left' if max(spots)<-2 else 'other',diffs)

if __name__=='__main__':
    from collections import Counter
    for size in range(1,6):
        kinds=Counter()
        first={}
        for s in product([-1,0,1],repeat=size):
            if not s[0] or not s[-1]:continue
            for lag in [0,2]:
                a=run(s,lag=lag)
                kind=a if isinstance(a,str) else a[0]
                kinds[kind]+=1
                first.setdefault(kind,(s,lag,a))
        print(size,kinds)
        for kind in sorted(first):
            print(kind,first[kind])
