"""Line rule of two stripe columns inside the exact rod (raw rule by Line2.two_columns). Rows = many words at once.
u(t+2,z)=u(t,z) xor [u(z-1)+u(z+1)>u(z)]."""
import numpy as np
def start(L,W,src=True):
    o=np.zeros((W,2*L+1),np.uint8);n=o.copy()
    if src: o[:,L]=1;n[:,L]=n[:,L+1]=1
    return o,n
def put(o,n,L,up=(),dn=()):               # lists of (depth, bits) and (height, bits)
    for z,b in up: o[:,L-z]^=b; n[:,L-z+1]^=b
    for z,b in dn: o[:,L+z]^=b; n[:,L+z-1]^=b
def step(o,n):
    s=np.zeros_like(o); s[:,1:-1]=(n[:,:-2]+n[:,2:]>n[:,1:-1]); return n,o^s
