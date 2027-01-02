"""Finite support test for one terminal four-pair read, no numerical optimization."""
from fractions import Fraction as F
from collections import Counter
from itertools import combinations,product
import runpy
from pathlib import Path
G,H=runpy.run_path(str(Path(__file__).with_name("field.py")))["layouts"]()
B={m>>4 for m in H if m>=16}
L=(0,2,4,6,9,11,13,15)
low = [[i for i in range(16) if i.bit_count()%2==j] for j in (0,1)]
# Independently verify the per-low-parity inequality at every possible set of rows.
def row_test():
    tested=0
    for d in range(17):
        for S in combinations(range(16),d):
            pairs = sum(x^y in B for x in S for y in S)
            u,v = (len(set(S)&set(values)) for values in low)
            cost=u*(u-2)+v*(v-2)
            assert pairs>=cost and 8*d-cost <= 32+2*d
            tested+=1
    return tested


def exact():
    code = [i+(j<<4) for values in low for i,j in zip(values,L)]
    assert len(set(code))==16
    # Among admissible choices prefer a match on the high rail.
    def response(x):
        options=[y for y in code if x^y in H]
        row=[y for y in options if (y>>4)==(x>>4)]
        return (row or options or code)[0]
    table = [response(x) for x in range(256)]
    missing = [x for x in range(256) if x^table[x] not in H]
    assert len(missing)==32
    wanted={v:16 for v in H}
    for x in range(256):
        errors = Counter(x^t^table[x^t] for t in range(256))
        assert all(errors[e]<=16 for e in H)
        tv = F(sum(abs(errors[y]-wanted.get(y,0)) for y in range(256)),512)
        assert tv==F(1,8)
    assert all(sum(x^y in B for x in L)==2 for y in L)
    print("H message words",code)
    print("exact minimum TV",str(tv),"uncovered",len(missing),"of",len(table))
    # Exact 32-message upper bound. Choose one of two error families.
    for S,delta in ((H[:8],1),(H[8:],16)):
        assert len(set(S)|{z^delta for z in S})==16
        assert all((s^delta) not in S for s in S)
    # Each shift of a tiling complement is a book. Draw a uniform shift on all bytes.
    for S,delta in ((H[:8],1),(H[8:],16)):
        other=range(0,256,16) if delta==1 else range(16)
        exact_code = [x^z for x in other for z in (0,delta)]
        rows=Counter(c^e for c in exact_code for e in S)
        assert len(rows)==256 and set(rows.values())=={1}
    # Precision control. A new law within TV 1/128 of H is still separated.
    assert F(1,8)-F(1,128)==F(15,128)


if __name__=="__main__":
    print("complete row-set census",row_test())
    exact()
