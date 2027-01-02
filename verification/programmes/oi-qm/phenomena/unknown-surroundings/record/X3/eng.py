"""small driver for raw.cpp: batch of worlds, prepared as wrong cells on stripes (slices 0 and 1), evolved by the raw rule only"""
import ctypes, os, subprocess, numpy as np
here=os.path.dirname(os.path.abspath(__file__)); so=os.path.join(here,'raw.so')
if not os.path.exists(so): subprocess.check_call(['g++','-O3','-march=native','-shared','-fPIC',os.path.join(here,'raw.cpp'),'-o',so])
lib=ctypes.CDLL(so); U=np.uint64; FULL=U(0xFFFFFFFFFFFFFFFF)
class World:
    def __init__(s,n,X,Y,Z): s.n=n; s.W=(n+63)//64; s.sh=(X,Y,Z,s.W); s.S=[np.zeros(s.sh,U),np.zeros(s.sh,U)]
    def flip(s,t,x,y,z,rows=None):
        """toggle a wrong cell in the worlds with rows==1 (None: all)"""
        if rows is None: s.S[t][x,y,z]^=FULL
        else:
            r=np.zeros(s.W*64,np.uint8); r[:s.n]=np.asarray(rows)&1; s.S[t][x,y,z]^=np.packbits(r,bitorder='little').view(U)
    def one(s,t,x,y,z,i): s.S[t][x,y,z,i>>6]^=U(1)<<U(i&63)
    def bg(s,t):
        x,y=np.indices(s.sh[:2]); return np.where(((t//2+x+y)&1)[:,:,None,None],FULL,U(0))
    def run(s,T,see,focus=None):
        """see(t,W) gets wrong-cell slices; focus=(zlo,zhi): only cells that can still reach these heights by tick T are kept right"""
        a,b=(s.S[k]^s.bg(k) for k in (0,1)); s.S=None; a=np.ascontiguousarray(a); b=np.ascontiguousarray(b); X,Y,Z,W=s.sh
        P=lambda v:v.ctypes.data_as(ctypes.c_void_p); L=ctypes.c_long
        view=lambda t,v:see(t,lambda x,y,z:v[x,y,z]^s.bg(t)[x,y][...,0,:] if isinstance(z,(int,np.integer)) else v[x,y,z]^s.bg(t)[x,y])
        view(0,a); view(1,b)
        for t in range(2,T+1):
            lo,hi=(0,Z) if focus is None else (focus[0]-(T-t)-1,focus[1]+(T-t)+1)
            lib.step(P(a),P(b),L(X),L(Y),L(Z),L(W),L(t),L(max(lo,0)),L(min(hi,Z))); a,b=b,a; view(t,b)
def bits(v,n): return np.unpackbits(np.ascontiguousarray(v).view(np.uint8),bitorder='little')[:n]
