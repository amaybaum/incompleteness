# O3: one mover present/absent: can ANY reader of the whole later world survive one flip?  And: copies made by the copy gate
from w import *
K=dict(NX=12,NY=12,NW=4,o=(6,6,120))
def worlds(bit,T,ticks,zs,cols=((0,0),(1,0),(0,1))):
    out={}
    for t in ticks:
        b=W(**K)
        if bit:b.mover((0,0),0,1)
        b.run(t)
        for c in cols:
            for z in zs:
                if (c[0]+c[1]+z+t)%2:continue
                w=b.copy();w.flip((*c,z));w.run(T-t);out.setdefault((w.P.tobytes(),w.C.tobytes()),(t,c,z))
    return out
def common():
    A=worlds(0,40,range(0,10),range(-14,24));B=worlds(1,40,range(0,10),range(-14,24))
    q=set(A)&set(B);per={}
    for k in q:per[A[k],B[k]]=1
    same=[p for p in per if p[0][0]==p[1][0]]
    return len(A),len(B),sorted(per),same
def dist(n=1):
    "cells in which the worlds bit 0 / bit 1 differ (two slices), along period 1"
    a,b=world(0,n),world(1,n);o=[]
    for t in range(27):
        o.append(int(np.bitwise_count(a.P^b.P).sum()+np.bitwise_count(a.C^b.C).sum()));a.run(1);b.run(1)
    return o
def gatecopies(W_=12):
    "copy gate only (2 helpers, meeting tick 4), one flip at a tick 6..15: how many of the three copies are read wrong at tick 60; helper cost"
    from collections import Counter
    res=Counter();where=Counter()
    for bit in(0,1):
        b0=W(**K)
        if bit:b0.mover((0,0),0,1)
        for c in((1,-1),(-1,-1)):b0.mover(c,8,-1)
        for t in range(0,16):
            b=b0.copy().run(t)
            for x in range(-4,5):
                for y in range(-5,4):
                    for z in range(t-W_,t+W_+1):
                        if (x+y+z+t)%2:continue
                        w=b.copy();w.flip((x,y,z));w.run(60-t)
                        bad=sum(w.has(c,r)!=bool(bit) for c,r in(((0,0),0),((1,-1),-2),((-1,-1),-2)))
                        res['before gate' if t<4 else 'after gate',bad]+=1
                        if t>=6 and bad>1:where[x,y]+=1
    return res,where
if __name__=='__main__':
    a,b,c,s=common();print('worlds after one flip: empty',a,'mover',b,'common',len(c),c[:6],'same tick',s)
    print('cells in which bit 0 and bit 1 differ, ticks 0..26:',dist())
    print(gatecopies())
