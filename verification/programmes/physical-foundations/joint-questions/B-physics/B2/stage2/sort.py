"""The attack: sort out the quiet waves.  Same full law as waves.py.  Two background waves x, y pass a half-mirror, mix once with a meter wave b
(one coordinate sharp, the other wide, as strong waves prepare it), pass the mirror back.  b shows |x|^2-|y|^2; the quieter wave is kept.  Winners meet winners."""
import numpy as np, io, contextlib
with contextlib.redirect_stdout(io.StringIO()):
    from waves import mix,split,cosh,sinh
R=np.random.default_rng(77); M=1<<16
g=lambda m,q=1.,p=1.:q*R.standard_normal(m)+1j*p*R.standard_normal(m)
def duel(x,y,sh,t,leak=0.):
    m=len(x); C,a=(x+y)/2**.5,(x-y)/2**.5; b=g(m,sh,1/sh)
    if leak: b=b*(1-leak)**.5+leak**.5*g(m)
    a,b2,C=mix(a,b,C,t,200)
    x,y=(C+a)/2**.5,(C-a)/2**.5
    # record: b amplified by a strong wave, partner sharp in q; only the strong result decides
    o,_,_=mix(b2,g(m,sh,1/sh),400.+0*b2,3/400.,60); r=o.real
    return r,x,y
for sh,t,leak in ((.1,1.,0),(.03,.3,0),(.1,1.,.01)):
    x,y=g(M),g(M); d0=abs(x)**2-abs(y)**2; r,x1,y1=duel(x,y,sh,t,leak)
    sg=np.sign(np.corrcoef(r,d0)[0,1]); print(f'sharpness {sh}, duration {t}, leak {leak}: record against |x|^2-|y|^2: right about the quieter wave {np.mean((sg*r>0)==(d0>0)):.3f}; energy difference changed by {np.std(abs(x1)**2-abs(y1)**2-d0):.3f}')
pool=g(M); k=1; print('wave(s) sorted   spread of q, of p of the quietest   |  a weak body read side by side: error of q, of p, product (limit in the background: 1)')
while True:
    m=len(pool); a=g(m); h=pool; o1,o2=(a-h)/2**.5,(a+h)/2**.5      # half-mirror with the helper: q from one part, p from the other
    eq=np.std(2**.5*o1.real-a.real); ep=np.std(2**.5*o2.imag-a.imag)
    print(f'{k:3d}              {np.var(pool.real):.3f}  {np.var(pool.imag):.3f}                         |  {eq:.3f}  {ep:.3f}  {eq*ep:.3f}   (1/{k} = {1/k:.3f})')
    if k==32: break
    x,y=pool[::2],pool[1::2]; w=max(np.var(pool.real),1e-9)**.5
    r,x1,y1=duel(x,y,.1*w,1./w,0.)
    pool=np.where(sg*r>0,y1,x1); k*=2
