"""Exact controls for age of formation and delayed use. Standard library only."""
from fractions import Fraction as F
from itertools import product
import json


def words():
    # Unrolled indices. Check all prefix-phase patterns and sum the
    # survival weights conditional on them, without assuming the dichotomy.
    total=0
    for t in range(1,10):
        w=[i.bit_count() for i in range(2**t)]
        tail=0
        for phases in product(range(2),repeat=t+1):
            seen=set()
            p=0
            for i in w:
                seen.add((i,p))
                p^=phases[i]
            assert len(seen)==(2*t if any(phases[1:-1]) else t+1)
            live=2*F(1,2**len(seen))-F(1,4**(t+1))
            tail+=live
            total+=1
        assert tail/2**(t+1)==F(1,4**t)*(F(15,4)-F(4,2**t))
    return total


def gates():
    # Literal maps, vertex 2*b+x. A live row acts by adding an offset.
    def sym(phase,zero=None,one=None,flip=0):
        def image(v):
            d=phase^(v//2)
            bit=(one if d else zero)
            return d*2+(bit if bit is not None else (v%2)^(0 if d else flip))
        return tuple(image(j) for j in range(4))
    def star(s,t):
        return tuple(s[j] for j in t)
    identity=sym(0)
    cases=0
    for l in range(4,41):
        for a,z,p,edit in product(range(2),repeat=4):
            # Receiver first. A single leftmost neighbor at each time
            # can be discarded after use. The rest has the correct cone.
            h=a^z^edit
            row=[sym(0,0),sym(0,flip=edit),sym(0,flip=a),identity,sym(0,z)]
            row+=[identity]*(l-4)+[sym(p),sym(0,one=0)]
            for t in range(l+3):
                if 3<=t<=l:
                    assert row[1]==sym(p if t==l else 0,h)
                if t<=l+1:
                    assert row[0]==sym(p if t==l+1 else 0,0)
                else:
                    assert len(row)==1 and set(row[0])=={0,2+p*h}
                row=[star(u,v) for u,v in zip(row,row[1:])]
            cases+=1
    return cases


if __name__=='__main__':
    print(json.dumps(dict(phase_words=words(),gate_trials=gates()),sort_keys=True))
