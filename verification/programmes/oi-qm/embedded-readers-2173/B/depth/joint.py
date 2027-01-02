"""Demand one universal memory alphabet and threshold for all three settings."""
from axial import *


def gates(base,t):
    sites,m,y,z,gap,onward=data(base,t,n)
    peers,other,current,delta=onward(p)
    width=8
    for r in range(8):
        width=np.minimum(width,1+((delta+r)%8).max(axis=(1,2)))
    for high in (False,True):
        if high:
            a,b=z,y
        else:
            a,b=y,z
        options=[]
        for shift in range(8):
            yes=((a<<shift)|(a>>(8-shift)))&255
            no=((b<<shift)|(b>>(8-shift)))&255
            left=np.array([-1]+[k.bit_length()-1 for k in range(1,256)])[yes]
            right=np.array([8]+[(k&-k).bit_length()-1 for k in range(1,256)])[no]
            for u in range(7):
                for v in range(u+1,8):
                    eligible=(left<=u)&(right>=v)&(width<=v-u)
                    if eligible.any():
                        options.append((shift,u,v,eligible))
        print(t,'high',high,'available',sorted({(u,v) for _,u,v,_ in options}))
        yield high,options,other,current


if __name__=='__main__':
    base=stationary()
    for t in expected:
        list(gates(base,t))
