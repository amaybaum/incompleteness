exec(open('eight.py').read().split("T=[(['C12'")[0])
# table of step 7
for ask,start,w in (('YXX','YYX','C12 T1 C12'),('YYX','PYX','C12 T1 C21'),('PPX','PXX','C12 C13 C23'),('PXX','PXP','C12 C13 C12')):
    print(w,start,ask,terms(list(reversed(w.split())),ask,start))
# B.5: which old questions; ordinary signs all +; averages for (r,r,0)^3
W='C12 C23 T1 C12 T1 C13'.split()
def back(q):
    s=frozenset()
    for w in reversed(W): q,s=act(w,q,s)
    return q
for k in 'IXPY': print('new',k,'on cell 1 with 1, X2, X3, X2X3:',[back(k+t) for t in('II','XI','IX','XX')])
# halves law printed in the text, compared with the program table
src=open('../../N16/LAW/half.py').read().split('def gen')[0]; exec(src)
txt={'YI':'PX+PY-YI-YP','PX':'YI-YX-YP-YY','YP':'-PX-PY-YI-YP','PY':'YI+YX-YP+YY','YX':'-PX+PY+YX-YY','YY':'-PX+PY-YX+YY'}
import re
lo=lambda q:q.replace('I','1').lower()
for k,v in txt.items():
    a={(lo(q),1 if s!='-' else -1) for s,q in re.findall(r'([+-]?)([A-Z]{2})',v)}
    assert a==set(M[lo(k)]),k
assert M['1y']==[('xy',-2)] and M['xy']==[('1y',-2)]
print('table with halves agrees')
