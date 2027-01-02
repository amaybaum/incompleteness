"""Recheck the four-tick hold and distinguish a correct code from correct use.
Run with python3 -IB verification/held.py. Uses the raw common simulation."""
from pathlib import Path
from itertools import product
import runpy
import numpy as np

law = runpy.run_path(str(Path(__file__).resolve().parents[1]/'common/joint/law.py'))
prog, extra, raw, R, code, answer = (law[k] for k in ['series','extra','raw','R','code','query'])
bits = [0,1]
rows = list(product(range(3),bits,bits,bits,bits,bits))
g = np.array([p[-1] for p in rows])
for s in [1,-1]:
    drives = [[m for m in prog(a,b,k,s)+extra(s) if m[0]<=35] for k,a,b,*_ in rows]
    for clamp in [False,True]:
        for tick,w,d in [(21,1,1),(22,2,1),(24,2,-1),(28,2,-1),(34,2,1)]:
            def edit(v,t):
                if t == 9:
                    for i,(_,a,b,u,z,_) in enumerate(rows):
                        v[i,0,0,R+s] = 3-u
                        v[i,0,0,R+3*s] = 4-z
                if clamp and 23 <= t <= 35:
                    v[:,0,0,R+s] = 3
                if t == tick:
                    v[:,0,0,R+w*s] = 3+d*g
            result = raw(drives, 35, [22,35], edit)
            if tick==21:
                assert (result[22][:,0,0,R+2*s] == 3+g).all()
            assert (result[35][:,0,0,R+3*s] == 3+g).all()
        print('direction',s,'clamp',clamp,'all',len(rows)*5,'actions follow replacement')

# Set four pairs independently at the end of 9. Compare both readout dates.
def factorial(part):
    programs = [prog(0,0,k)+extra(1) for k,*_ in part]
    older = []
    def edit(v,t):
        if t==8:
            older.append(v)
        elif t==9:
            for i,(k,x,y,u,z) in enumerate(part):
                for j in range(4):
                    sign = (-1)**j
                    a,b = divmod(y if j else x,2)
                    c,d = divmod(z if j else u,2)
                    v[i,(-j)%4,j,R+1] = 3-sign*a
                    v[i,(-j)%4,j,R+3] = 3+sign*(1-b)
                    older[0][i,(-j)%4,j,R-2] = 3-sign*c
                    older[0][i,(-j)%4,j,R+6] = 3-sign*d
    r = raw(programs,159,[21,22,35,158,159],edit)
    counts = [0,0,0]
    for i,(k,x,y,u,z) in enumerate(part):
        a,b = divmod(x,2)
        assert all(r[t][i,0,0,R+w]==3+answer(k,a,b) for t,w in [(21,1),(22,2),(35,3)])
        placed = r[158][i,0,0,R+16]==code(a,b)
        reacts = r[159][i,0,0,R+17]==3+(a^b)
        counts[0]+=int(placed)
        counts[1]+=int(placed and reacts)
        digit = int(r[158][i,0,0,R+16])
        counts[2] += int(digit in (1,2,3,4) and r[159][i,0,0,R+17] == 3 + int(digit in (3,4)))
        if (k,x,y,u,z)==(0,0,2,2,2):
            assert placed and r[159][i,0,0,R+17]==5
    return counts

totals = np.zeros(3,dtype=int)
for k in range(3):
    for x in range(4):
        totals += factorial([(k,x,y,u,z) for y,u,z in product(range(4),repeat=3)])
assert totals.tolist()==[120,28,78]
print('of 768 cuts, correct code, correct code with response, any code with matching response',*totals.tolist())
