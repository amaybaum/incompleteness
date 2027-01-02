"""Exact integer tests for the tagged simulation construction."""
from collections import Counter
from itertools import product
from fractions import Fraction

assert __debug__


def split(total,length):
    if length==1:
        yield (total,)
    else:
        for i in range(total+1):
            for rest in split(total-i,length-1):
                yield (i,)+rest


def prove_upper(raw):
    # Six units per count make the halves and thirds integral.
    a = [[6*v for v in row] for row in raw]
    n = sum(map(sum,a))
    gap = max(0,sum(max(max(row),sum(row)//3) for row in a)-n//2)
    left = gap
    for row in a:
        i = row.index(max(row))
        take = min(left,max(0,row[i]-sum(row)//2))
        row[i] -= take
        row[i^1] += take
        left -= take
    assert left==0 and sum(abs(6*v-b) for p,q in zip(raw,a) for v,b in zip(p,q))==2*gap
    need = []
    give = []
    residue = [row[:] for row in a]
    for t,row in enumerate(a):
        i = row.index(max(row))
        extra = 2*row[i]-sum(row)
        if extra>0:
            residue[t][i] -= extra
            need += [(t,i)]*extra
    to_match = len(need)
    for t,row in enumerate(a):
        if to_match==0:
            break
        size = sum(row)
        cap = min(size//3,size-2*max(row))
        if cap<=0:
            continue
        r = min(to_match,cap)
        to_match -= r
        # Take a total of 3r across four columns. Each column takes at most r.
        # In the remaining row no column may exceed half the remaining mass.
        y = [max(0,v-(size-3*r)//2) for v in row]
        assert sum(y)<=3*r
        for i in range(4):
            take = min(3*r-sum(y),min(row[i],r)-y[i])
            assert take>=0
            y[i] += take
        assert sum(y)==3*r
        for i,v in enumerate(y):
            give += [(t,i)]*(r-v)
            residue[t][i] -= v
    assert len(give)==len(need)
    # Implement a one-bit protocol. Counts below are doubled.
    law = Counter()
    for (t,e),(u,m) in zip(need,give):
        assert t!=u
        for x,h in product(range(4),repeat=2):
            bit = (x^h)==e
            z = (t,h) if bit else (u,h^e^m)
            law[x,z[0],z[1]^x] += 2
    for t,row in enumerate(residue):
        assert min(row)>=0 and max(row)*2<=sum(row)
        seq = [i for i,nv in enumerate(row) for _ in range(2*nv)]
        half = len(seq)//2
        for (u,v),weight in Counter(zip(seq[:half],seq[half:])).items():
            assert u!=v
            choices = [tuple(sorted((x^u,x^v))) for x in range(4)]
            assert len(set(choices))==2
            for x,ys in enumerate(choices):
                for y in ys:
                    law[x,t,x^y] += weight
    for x,t,i in product(range(4),range(len(a)),range(4)):
        assert law[x,t,i]==2*a[t][i]
    return Fraction(gap,n),len(need)>0


def grid(total,tags):
    num = uses = positive = 0
    for flat in split(total,4*tags):
        gap,used = prove_upper([flat[k:k+4] for k in range(0,len(flat),4)])
        num += 1
        uses += used
        positive += (gap>0)
    print("tags",tags,"denominator",total,"cases",num,"triples needed",uses,
          "positive TV",positive)


if __name__ == "__main__":
    grid(8,2)
    grid(5,3)
    # Perfect with chance 3/10. Otherwise an observed uniform error tag.
    gap,used = prove_upper([[12,0,0,0],[7,7,7,7]])
    assert gap==Fraction(1,30) and used
    print("perfect tag 3/10 and uniform remainder. Minimax TV",str(gap))
    for b in product(range(-8,9),repeat=4):
        s = sum(b)
        assert sum(abs(3*u-s) for u in b)<=3*sum(map(abs,b))+2*abs(s)
    print("scalar projection inequality, integer vectors",17**4)
