"""Reconstruct an equal-count encoder on the 24 words proposed in D opposition.
Search by integral augmenting paths. Only the resulting table is trusted in Lean.
"""
from collections import defaultdict,Counter
H=[0,3,5,6,9,10,12,15,16,48,80,96,128,160,192,240]
Y=(3,10,1,8,5,4,12,13,6,7,15,14)
def assign(Z):
    known=defaultdict(set)
    def augment(k,seen):
        for e in H:
            if (e^k) in Z and e not in seen:
                seen.add(e)
                if len(known[e])<16:
                    known[e].add(k)
                    return True
                for old in sorted(known[e]):
                    if augment(old,seen):
                        known[e].remove(old)
                        known[e].add(k)
                        return True
        return False
    count=sum(augment(x,set()) for x in range(256))
    if count<256: return count,None
    table={x:e^x for e in H for x in known[e]}
    assert len(table)==256
    assert all(table[x] in Z for x in table)
    assert set(Counter(table[x]^x for x in table).values())=={16}
    return count,table
cols=[[i for i in range(16) if i.bit_count()%2==p] for p in [0,1]]
def book(cols):return [l+16*h for arr in cols for l,h in zip(arr[:4]+[i for i in arr[4:] for _ in range(2)],Y)]
Z=book(cols)
n,t=assign(Z)
assert n==256 and len(set(Z))==24
choices=[t[i] for i in range(256)]
available=Counter(i^y for i,y in enumerate(choices))
assert available==Counter({x:16 for x in H})
for x in range(256):
    # Share one uniform byte. Send the index of the output for z.
    simulated=Counter((choices[x^key]^key)^x for key in range(256))
    assert simulated==available
print('H four pairs, one fixed terminal channel, independent uniform byte')
print('messages',len(Z),'entries',len(choices),'tested label/seed pairs',256**2)
print('counts',[(e,available[e]) for e in H])
print('columns modulo low parity',' '.join(map(str,Z)))
for i in range(0,256,16):print(' '.join(map(str,choices[i:i+16])))
