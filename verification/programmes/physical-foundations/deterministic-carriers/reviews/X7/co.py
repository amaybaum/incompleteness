# The tables of CO (world.py) and its reversible contact (slot order as in its check.py), wrapped for the same tests.
import sys, os
sys.path.insert(0,os.path.join(os.path.dirname(os.path.abspath(__file__)),'..','..','depth','CO')); sys.dont_write_bytecode=True
from world import make
from law import *
class CO(Law):
    def __init__(s,n):
        w=make(n); s.n=n; s.N=4**n; s.T=[None]*s.N
        def mat(p):
            M=np.eye(1)
            for k in range(n): M=np.kron(M,[[I2,Z],[X,Y]][p>>k&1][p>>(k+n)&1])
            return M
        s.T=[mat(p) for p in range(s.N)]; s.w=w.om; s.C=w.ctx; s.f=w.f; s.to=w.to; s.sh=w.sh; s.old={}; s.slot={}
        for p in range(1,s.N):
            for j in range(len(s.C)):
                if p in s.C[j]:
                    pre=[j]+[i for i in range(len(s.C)) if i!=j and w.to[i][p]==j]
                    for e,i in enumerate(pre): s.old[p,j,e]=i; s.slot[p,i]=(j,e)
