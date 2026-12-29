"""Direct vertex evolution. No supplied controls, measurements or updates during a run."""
from itertools import product,combinations
from functools import lru_cache
import sys
if not __debug__:sys.exit('Enable assertions')
bits=(0,1)
def expand(m):
    out=0
    for j in range(16):
        if m>>j&1:out^=99<<(j+j//4)
    return out
def lift(m):
    return sum(((m>>(4*i))&15)<<(5*i) for i in range(4))
W=[tuple(map(lift,w)) for w in [(0xca53,0x33cc,0x9669,0x6ff6),(0x35ac,0xcc33,0x9669,0x6ff6)]]
dual=tuple(map(expand,[0x421,0x104,0x8657,0xe8dc,0x6427,0x58]))
pair=tuple(map(expand,[0x8421,0x104,0x757,0x272,0x421,0x7904,0x7d7]))
@lru_cache(None)
def toggle(a,b):
    out=0
    for y,z in product(range(4),repeat=2):
        off=5*y+z
        p,q=65<<off,34<<off
        if (a&p==p and b&q==q) or (b&p==p and a&q==q):out^=p|q
    return out
def tick(s):
    f=[toggle(a,b) for a,b in zip(s,s[1:]+(0,))]
    return tuple(x^y for x,y in zip(f,f[1:]))
def run(seq,end,n):
    s=sum((W[b] for b in seq[::-1]),())+end
    H=[s]
    for _ in range(n):s=tick(s);H.append(s)
    return H
def invert(s,x,i,L):
    k=len(s)-L+x
    return s[:k]+(s[k]^(1<<i),)+s[k+1:]
def score(v,m):
    n=(v&m).bit_count()*2
    return None if n==m.bit_count() else int(n>m.bit_count())
def decode(v):
    # Disjoint votes. Four negative and eight positive for b, eight mixed for c.
    Q=0x18c0
    b=score((v[1]^Q)|(v[2]<<25)|(v[3]<<50),Q|(Q<<25)|(Q<<50))
    c=score(v[0]^0x18d8c,0x1954c)
    return b,c
def dist(v,w):return sum((a^b).bit_count() for a,b in zip(v,w))
def record(b,c,d):
    return (0x18c0,0x18c0,0,0,0,0,0) if not b and c!=d else (0,0,0x18c0,0x18c0,0,0,0) if b else (0,)*7
def majority(v):
    a=score((v[2]^0x18c0000)|((v[3]^0x18c0000)<<25),0x18c0000|(0x18c0000<<25))
    b=score(v[1]|(v[2]<<25),0x31800|(0x31800<<25))
    return a,b
def main():
    words={}
    for b,c in product(bits,repeat=2):
        H=run((b,c),dual,7)
        target=[(0,0,0x18c0000,0x18c0000,0,0),(0,0x31800,0x31800,0,0,0)][b]
        assert H[7][-6:]==target
        assert majority(target)==(b,b)
        for x,i in product(range(6),range(25)):
            v=invert(H[7],x,i,6)
            assert majority(v[-6:])==(b,b) and tick(v)[-6:]==target
        words[b]=target
    assert dist(*words.values())==16
    print('Two alternative cubes, 600/600 single faults repaired after isolation.')
    code={};cuts=[];ablation=0
    for seq in product(bits,repeat=4):
        b,c,d,e=seq
        H=run(seq,pair,14)
        assert H[3][-7]==(0x63063,0x18d8c)[b]
        assert all(H[t][-8]==W[seq[t//4]^(t%2)][3-t%4] for t in range(7))
        cuts.append(next(t for t in range(1,15) if H[t][-8]!=W[seq[t//4]^(t%2)][3-t%4]))
        w=H[7][-7:]
        assert decode(w)==(b,c)
        assert code.setdefault((b,c),w)==w
        assert H[14][-8]==0 and H[14][-7:]==record(b,c,d)
        for x,i in product(range(7),range(25)):
            assert tick(invert(H[14],x,i,7))[-7:]==record(b,c,d)
        changed=tuple(x&0x7bdef for x in pair)
        if run(seq,changed,14)[14][-7:]!=record(b,c,d):ablation+=1
    print('Two-bit readout at 7, first mismatch',sorted(set(cuts)))
    for bc,v in sorted(code.items()):print(bc,' '.join(f'{a:05x}' for a in v))
    print('Distances', [dist(v,w) for v,w in combinations(code.values(),2)])
    assert min(dist(v,w) for v,w in combinations(code.values(),2))==8
    print('Physical outer row/column ablation changes final result on',ablation,'of 16 prefixes')
    print('All 2800 settled-state flips repaired.')
    # One physical vertex flip anywhere in the receiver. Require success
    # for every input, no credit for a tie, delayed or missing response.
    print('tick / decode both at 7 / correct isolated record at 14 / both')
    for t in range(8):
        ok=set(product(range(7),range(25)))
        final=ok.copy()
        for seq in product(bits,repeat=4):
            b,c,d,e=seq
            s=run(seq,pair,t)[t]
            for x,i in ok|final:
                v=invert(s,x,i,7)
                for j in range(t,7):v=tick(v)
                if decode(v[-7:])!=(b,c):ok.discard((x,i))
                for j in range(7,14):v=tick(v)
                if v[-8:]!=(0,)+record(b,c,d):final.discard((x,i))
        print(t,len(ok),len(final),len(ok&final))
    print('PASS')
if __name__=='__main__':main()
