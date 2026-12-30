"""The junctions found by junction.cpp, rebuilt and re-run by net.py (full boxes, nothing frozen)."""
import numpy as np, net
from net import *
XZ=lambda a,b,d,A:[((0,0,a),'-x'),((b,0,0),'-z'),((A-1,0,d),'+x')]     # inputs left and below, output right
XX=lambda a,b,d,A:[((0,0,a),'-x'),((A-1,0,b),'+x'),((d,0,0),'-z')]     # inputs left and right, output below
AND=Gate('0112 0112 0001 x par=0 ph=001 patch=11100000000100100000',XZ(0,0,0,5),(5,1,4))
INH=Gate('0102 0012 0100 x par=0 ph=001 patch=1110000000100000',XX(2,2,3,4),(4,1,4))
FAN=Gate('01 01 01 x par=1 ph=000 patch=001111100',[((1,0,0),'-z'),((0,0,1),'-x'),((2,0,1),'+x')],(3,1,3))
BEND=Gate('01 01 00 x par=0 ph=00 patch=1000',[((0,0,0),'-z'),((1,0,0),'+x')],(2,1,2))
def grab(g,tau,n=12):
    """patch contents of the idle gate after tau ticks"""
    ev=net.evolve; out={}
    def e2(G,par,T,rec=None): out['G']=G if tau==0 else ev(G,par,tau); return ev(G,par,2)
    net.evolve=e2
    try: lone(g,[n]*len(g.ports),T=2)
    finally: net.evolve=ev
    lo=[0,0,0]
    for (p,d) in g.ports: lo=[min(a,b) for a,b in zip(lo,np.array(p)+np.array(DIR[d])*n)]
    o=[6-l for l in lo]; A,B,C=g.patch.shape
    return out['G'][0,o[0]:o[0]+A,o[1]:o[1]+B,o[2]:o[2]+C]
def circuit(X,na,nb,nc,no,T):
    """(A and B) and not C: AND patch at x=0, inhibit patch at x=X, z=-2. Returns output phase for the 8 input words"""
    par=0; tau=[t for t in range(6) if t%3==1 and (t+X)%2==0][0]
    pad=8; o=np.array([na+pad,pad,max(nb,no+2)+pad]); G=np.zeros((8,na+X+4+nc+2*pad,1+2*pad,max(nb,no+2)+6+2*pad),np.int8)
    def put(c,v): G[(slice(None),*(np.array(c)+o))]=v
    for p,off,sh in ((AND.patch,(0,0,0),(5,1,4)),(grab(INH,tau),(X,0,-2),(4,1,4))):
        for c in np.ndindex(sh): put(np.array(c)+off,p[c])
    def rod(far,v,n,ph,bit):
        far=np.array(far); v=np.array(v); tt=ph+6
        if (far.sum()%2==par)!=(tt%2==0): tt+=3
        for k in range(n):
            c=far+v*k; t=tt if c.sum()%2==par else tt-1
            for w in range(8): G[(w,*(c+o))]=1 if k==0 else val(t,1 if bit is not None and (w>>bit)&1 and k<=(t+4)//3 else 0)
        return tt
    rod((-na,0,0),(1,0,0),na,0,0); rod((0,0,-nb),(0,0,1),nb,0,1)
    for x in range(5,X): put((x,0,0),val((0 if x%2==par else -1)+1,0))
    rod((X+3+nc,0,0),(-1,0,0),nc,tau,2); tto=rod((X+3,0,-2-no),(0,0,1),no,1+tau,None)
    ok=np.ones((8,3),bool)
    def rec(t,H):
        if t>T-6:
            for z in range(4,8):
                c=(X+3,0,-2-z)
                if sum(c)%2==(par+t)%2:
                    for m in range(3): ok[:,m]&=H[(slice(None),*(np.array(c)+o))]==val(t+tto,m)
    evolve(G,(par+o.sum())%2,T,rec)
    return ''.join(str(int(np.argmax(r))) if r.any() else '?' for r in ok)
