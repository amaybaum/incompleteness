import numpy as np
for seed in (51,52,53):
    rng=np.random.default_rng(seed); x=np.arange(256)[:,None,None]; w=.05*sum(np.cos(2*np.pi*m*x/256) for m in (1,2,4,8)); s=np.zeros((256,32,32),np.uint16)
    for i in range(14):
        q=.3*(1+w); z=q/(1-q); q=q if i%7<6 else z*z/(1+z*z); s|=(rng.random((256,32,32))<q).astype(np.uint16)<<i
    s.tofile(f"sL{seed}.bin")
