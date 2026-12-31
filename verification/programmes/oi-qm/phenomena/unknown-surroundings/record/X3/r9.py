"""R9 of W3 says: wrong cells with a clean half-space below always send something downwards. Lone climbing signal: does it? plain raw rule, both start slices given"""
import numpy as np
Z=80; a,b=(np.zeros((7,7,Z),np.uint8) for _ in (0,1)); a[3,3,30]=1; b[3,3,31]=1; x,y=np.indices((7,7)); g=lambda t:((t//2+x+y)%2).astype(np.uint8)[:,:,None]
a^=g(0); b^=g(1); low=[]; tot=[]
for t in range(2,45):
    S=sum(np.roll(b,d,i) for i in range(3) for d in (1,-1)); n=((S+1)//3+a)%2; n[[0,-1]]=np.broadcast_to(g(t),n.shape)[[0,-1]]; n[:,[0,-1]]=np.broadcast_to(g(t),n.shape)[:,[0,-1]]; n[:,:,[0,-1]]=np.broadcast_to(g(t),n.shape)[:,:,[0,-1]]
    a,b=b,n.astype(np.uint8); w=np.argwhere(b^g(t)); low.append(w[:,2].min()); tot.append(len(w))
print("lowest wrong cell at tick t minus t:",set(int(l)-t for t,l in zip(range(2,45),low)),"wrong cells per slice:",set(tot))
