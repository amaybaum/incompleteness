# simplify the design: turn as many cells as possible into 1, far region first
import design2,sys,json
from pysat.solvers import Cadical153 as C0
name=sys.argv[1];mask=int(sys.argv[2])
class Cap:  # capture clauses
    def __init__(s,bootstrap_with): Cap.cl=bootstrap_with
    def __enter__(s): return s
    def __exit__(s,*a): pass
    def solve(s): return False
design2.Cadical153=Cap
import inspect
src=inspect.getsource(design2.go).replace("    with Cadical153","    go.A=A\n    with Cadical153")
exec(src,design2.__dict__);design2.go(mask,name)
A=design2.go.A;cl=Cap.cl
so=C0(bootstrap_with=cl);ass=[]
for c in sorted(A,key=lambda c:(-max(map(abs,c)),-sum(map(abs,c)),c)):
    if so.solve(assumptions=ass+[A[c]]): ass.append(A[c])
    else: ass.append(-A[c])
assert so.solve(assumptions=ass)
z=[c for c in A if -A[c] in ass];print(name,'zeros in core cube',len(z),sorted(z))
json.dump(dict(mask=mask,name=name,per=2,z1=2,zeros=sorted(z),Q=design2.OPT[name][0]),open(f'simp_{mask}_{name}.json','w'))
