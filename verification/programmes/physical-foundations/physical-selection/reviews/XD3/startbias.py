"""Sealed 24^3 worlds whose colours AND spins start with share up u: does the matter formed bring the colours of the signals back to one half?"""
from form import *
from big import share,bodies
for u in(.55,.6,.7):
    for sd in(1,2):
        rng=np.random.default_rng(8000+sd);W=start(24,.15,.2,.1,8000+sd);W.s[:]=rng.random(W.sh)<u;W.c[:]=W.p&W.bits(u);a=share(W);W.run(20000);print('start up',u,'signals',a,'->',share(W),'bodies',bodies(W),flush=True)
