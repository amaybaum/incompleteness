"""Own simulator and field definitions, written from the prose statements only."""
import ctypes, os, subprocess, numpy as np
H=os.path.dirname(os.path.abspath(__file__))
so=os.path.join(H,'evolve.so')
if not os.path.exists(so) or os.path.getmtime(so)<os.path.getmtime(os.path.join(H,'evolve.cpp')):
    subprocess.check_call(['g++','-O3','-march=native','-shared','-fPIC','-o',so,os.path.join(H,'evolve.cpp')])
_l=ctypes.CDLL(so); _p=np.ctypeslib.ndpointer(np.int32,flags='C')
_l.evolve.argtypes=[ctypes.c_int]*4+[_p,_p,ctypes.c_long]
def R(m): return np.floor_divide(np.asarray(m)+1,3)
class Sim:
    """a = slice t-1, b = slice t"""
    def __init__(s,q,a,b,t):
        s.q=q; s.a=np.ascontiguousarray(a,dtype=np.int32).copy(); s.b=np.ascontiguousarray(b,dtype=np.int32).copy(); s.t=t
        if q: assert s.a.min()>=0 and s.b.min()>=0 and s.a.max()<q and s.b.max()<q
    def to(s,t):
        assert t>=s.t; _l.evolve(s.q,*s.a.shape,s.a,s.b,t-s.t); s.t=t; return s
def numpy_step(q,a,b):   # independent check of the C++ kernel
    S=sum(np.roll(b,d,ax) for ax in range(3) for d in(1,-1)); return (R(S)-a)%q
r4=lambda t:np.array([1,0,-1,0])[np.asarray(t)%4]
def table(vals):
    v=np.array(vals)
    def f(k):
        k=np.asarray(k); ok=(k>=0)&(k<len(v)); return np.where(ok,v[np.clip(k,0,len(v)-1)],0)
    return f
f=table([1,0,-2,0,2,0,-1])
def P(c,w,t): return -(-1)**(t%2)*f(3*w-t+c-2)
def step1(a,b,R=R):  # axial reduction, padded ends
    s=np.zeros_like(b); s[1:]+=b[:-1]; s[:-1]+=b[1:]; return R(s)-a
