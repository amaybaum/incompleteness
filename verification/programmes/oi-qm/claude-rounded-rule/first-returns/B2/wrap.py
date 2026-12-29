import sys
from show import load
nb=[(1,0,0),(-1,0,0),(0,1,0),(0,-1,0),(0,0,1),(0,0,-1)]
def test(f,q,c,k=6):
    h,a,b=load(f);T,d,sg=h[0],h[1:4],h[4];a0,b0=dict(a),dict(b);mn=9;mx=-9;wr=0
    if q and (min(list(a.values())+list(b.values()))+c<0 or max(list(a.values())+list(b.values()))+c>q-1): return 'start does not fit'
    for n in range(1,k*T+1):
        cs=set(a)
        for p in b:
            for e in nb: cs.add((p[0]+e[0],p[1]+e[1],p[2]+e[2]))
        if len(cs)>20000: return 'spreads'
        o={}
        for p in cs:
            S=sum(b.get((p[0]+e[0],p[1]+e[1],p[2]+e[2]),0) for e in nb)+6*c;v=(S+1)//3-a.get(p,0)-c
            if q and not 0<=v<q: wr+=1;v%=q
            v-=c
            if v:o[p]=v
        a,b=b,o;mn=min([mn]+list(b.values()));mx=max([mx]+list(b.values()))
        if n%T==0:
            j=n//T;s=sg**j;g=lambda u:{(p[0]+j*d[0],p[1]+j*d[1],p[2]+j*d[2]):s*v for p,v in u.items()}
            if a!=g(a0) or b!=g(b0): return f'does not repeat (tick {n}, cells {len(b)})'
    return f'repeats {k} times, u from {mn} to {mx}, wraps {wr}'
for f in ('w15','w15b'):
    print(f,'q5 c1:',test(f'pat/{f}.txt',5,1),'| plain:',test(f'pat/{f}.txt',0,0),'| q7 c1:',test(f'pat/{f}.txt',7,1))
for f in ('diag','h0_1','h0_2'):
    for q,c in ((5,2),(6,2),(7,3),(5,1),(7,1),(5,0),(4,2)): print(f,q,c,test(f'pat/{f}.txt',q,c))
