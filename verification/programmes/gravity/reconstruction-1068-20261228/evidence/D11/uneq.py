import numpy as np
rng=np.random.default_rng(44); s=np.zeros(64**3,np.uint16)
for i in range(14):
    q=.45 if i<7 else .15; z=q/(1-q); q=q if i%7<6 else z*z/(1+z*z); s|=(rng.random(64**3)<q).astype(np.uint16)<<i
s.tofile("s_uneq.bin")
