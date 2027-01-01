"""Retrospective tests of named repairs for the two different domains."""
from itertools import product
from rows import I, FREE, X, Y, advance, basis, contains, ray

assert __debug__
r2, r3, r4 = (advance(I, t) for t in (2, 3, 4))
a1 = r2[9:12] + (ray(r2,10), ray(r2,11))
a2 = a1 + (r2[8],)
for label, rows in [('A1',a1), ('A2',a2)]:
    b = basis([x & FREE for x in rows])
    visible = [contains(b, v & FREE) for v in r3[9:12]]
    print(label, 'rank', len(b), 'q9,q10,q11 at 3 predicted', visible)
    assert visible[0] == (label == 'A2') and not all(visible)
assert r3[9] == r2[8] ^ ray(r2,10)
e = r2[1:12]+r2[13:24]
for label, rows in [('exterior', e), ('A3',e+(r2[12],))]:
    mask = FREE | I[1]
    b = basis([x & mask for x in rows])
    print(label,'rank',len(b), 'q1 at 4 predicted',contains(b,r4[1]&mask))
    assert contains(b,r4[1]&mask) == (label == 'A3')
    assert len(b) == (14 if label == 'A3' else 13)
# Arbitrary additive control on initially independent inputs, affine final bit.
scores = []
for k,a,b,c in product(range(2), repeat=4):
    scores.append(sum((k ^ (a*x) ^ (b*y) ^ (c*r)) == (y if r else x)
                      for x,y,r in product(range(2), repeat=3)))
print('best affine selector', max(scores), '/ 8')
assert max(scores) == 6
hits = sum((x,y)==(xx,yy) for x,y,xx,yy in product(range(2),repeat=4))
assert hits == 4
print('original pair reused for a fresh independent pair', hits, '/ 16')
# Two interventions on the saved proposal, viewed as causal diagnostics only.
for t, m, h in ((3,9,6), (6,6,5)):
    d = tuple(int(j == m) for j in range(24))
    nxt = advance(d, m-h)
    assert (ray(nxt,h),ray(nxt,h+1)) == (1,0)
    print('q'+str(m), 'at',t,'flips D'+str(h),'alone among the two target rays')
