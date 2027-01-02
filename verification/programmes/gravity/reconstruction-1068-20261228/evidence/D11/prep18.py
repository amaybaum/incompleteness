import numpy as np
C=np.array([(x,y,z) for m in (1,2) for x in (-1,0,1) for y in (-1,0,1) for z in (-1,0,1) if x*x+y*y+z*z==m]); S=1<<18
b=((np.arange(S)[:,None]>>np.arange(18))&1).astype(np.int8); e=np.array([1]*6+[2]*12,np.int8); E=b @ e; P=b @ C.astype(np.int8)
key=((E.astype(int)*32+P[:,0]+16)*32+P[:,1]+16)*32+P[:,2]+16; rng=np.random.default_rng(61)
o1=np.lexsort((rng.random(S),key));o2=np.lexsort((rng.random(S),key)); tab=np.empty(S,np.uint32); tab[o1]=o2
assert (key[tab]==key).all() and (np.bincount(tab,minlength=S)==1).all(); tab.tofile("tab18.bin")
D=(b[tab]-b).astype(float); print("one-to-one; additive on-site kept functions",18-np.linalg.matrix_rank(D.T @ D,tol=1e-3),"classes",len(np.unique(key)),"share of states moved",(tab!=np.arange(S)).mean())
for seed,box in ((62,(256,32,32)),(63,(256,32,32)),(64,(64,64,64)),(65,(64,64,64))):
    rng=np.random.default_rng(seed); X=np.stack(np.meshgrid(*[np.arange(n) for n in box],indexing='ij')).astype(np.float32); L=box[0]
    ks=[(1,0,0),(2,0,0),(4,0,0),(8,0,0)] if L==256 else [(1,0,0),(0,2,0),(0,0,3),(0,0,4),(1,1,0),(0,2,2),(1,1,1),(2,2,2)]
    w=(.05 if L==256 else .03)*sum(np.cos(2*np.pi/L*np.tensordot(np.array(k,np.float32),X,1)) for k in ks); s=np.zeros(box,np.uint32)
    for i in range(18):
        q=.3*(1+w); z=q/(1-q); q=q if i<6 else z*z/(1+z*z)
        if seed==65: q=.5 if i<6 else .05
        s|=(rng.random(box)<q).astype(np.uint32)<<i
    s.tofile(f"s18_{seed}.bin")
