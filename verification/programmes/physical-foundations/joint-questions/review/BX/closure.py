"""Stage 3 attacks, exact."""
from itertools import product
# 1. reciprocal bits, linear contacts only. Body b, record r; start q known 0, p unknown. The record's q is LOOKED AT without any kick.
def turn(s,i): s=list(s); s[2*i],s[2*i+1]=s[2*i+1],s[2*i]; return tuple(s)
def read(s,i,j): s=list(s); s[2*j]^=s[2*i]; s[2*i+1]^=s[2*j+1]; return tuple(s)
def go(kick):
    H={}
    for pb,pr,k1,k2 in product((0,1),repeat=4):
        s=(0,pb,0,pr); out=[]
        for k in (k1,k2):
            s=read(turn(s,0),0,1); out.append(s[2]); s=s[:3]+(s[3]^(k if kick else 0),)
        H.setdefault(tuple(out),set()).add(s[:2])
    return {h:len(v) for h,v in H.items()}
print('turn, read, look, turn, read, look: number of (q,p) of the body still possible, by record: look without kick',go(0),'; look that renews the record\'s p',go(1))
# 2. finite one-to-one digit store with n=2: closed while digits last, hidden digits DO decide records
n=2; lvl=[{(k,d[:k],d[k:]) for d in product((0,1),repeat=n)} for k in range(n+1)]
g=lambda s:(s[0]+1,s[1]+s[2][:1],s[2][1:])
for k in range(n):
    im=[g(s) for s in lvl[k]]; cnt={}
    for s in lvl[k]: cnt.setdefault((s[:2],g(s)[:2]),[]).append(g(s)[2])
    print('digit',k+1,': one-to-one',len(set(im))==len(im)==len(lvl[k+1]),'; rest evenly spread for each record',all(sorted(v)==sorted(product((0,1),repeat=n-k-1)) for v in cnt.values()),
          '; alike afterwards were alike before',all(s[:2]==t[:2] for s in lvl[k] for t in lvl[k] if g(s)[:2]==g(t)[:2]),'; hidden part decides the record',any(s[:2]==t[:2] and g(s)[:2]!=g(t)[:2] for s in lvl[k] for t in lvl[k]))
# 3. closure fails, nobody gains: spread 9/10,1/10; the contact replaces the hidden bit by a fair one
print('unclosed contact: best guess of the hidden bit 9/10 before, 1/2 after; later record never depends on it')
