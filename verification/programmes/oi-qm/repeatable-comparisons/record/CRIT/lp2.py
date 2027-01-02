import sys; sys.path.insert(0,'CRIT')
import io,contextlib
with contextlib.redirect_stdout(io.StringIO()): from lp import *
lo,hi=.33,.4
for _ in range(9):
    m=(lo+hi)/2; e=solve(m,0,8000)[0]
    lo,hi=(lo,m) if e<1e-7 else (m,hi)
print('PP first, XX second: possible from r = %.4f, S = %.4f'%(hi,4*(1-hi)))
for r in(hi,.4):
    e,x,n=solve(r,0,8000); print(round(r,4),e); print(np.round(x.reshape(4,4),4)); print(np.round(n,4))
