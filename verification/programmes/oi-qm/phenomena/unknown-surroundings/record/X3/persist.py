from phase import *
rng=np.random.default_rng(11)
sh,sd=go([((0,1,0,5),),((0,2,2,16),),((0,0,2,12),)],60,rng.integers(0,2,(24,60)))
for s in sh: print("60 later bits, 24 words, shifts by past:",[sorted(set(r.tolist())) for r in s],"margin",bool(sd))
