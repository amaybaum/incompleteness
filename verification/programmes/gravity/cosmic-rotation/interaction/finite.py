"""Eight-value diagonal carriers. Exact update tests, then a packet of three Fourier modes."""
import json
from itertools import product
import numpy as np

N = np.array([[1,1,1],[1,-1,-1],[-1,1,-1],[-1,-1,1]])
R = np.array([2,0,0,0])
C = np.array([1,0,-1,0])
sign = (1,1,-1,-1)


def check(x):
    if not np.all(x):
        raise ArithmeticError("carrier control failed")


def background(x,y,z):
    return ((1-2*(y%2))*((x+y)%2)*C[z%4] + (1-2*(z%2))*((y+z)%4==1)*C[x%4]
            + (1-2*(x%2))*((x+z)%4==3)*C[y%4])


def raw():
    xyz = np.indices((16,16,16))
    b = np.stack([background(xyz[0],s*xyz[1],xyz[2]) for s in (1,-1)])
    flags = np.array(list(product((0,1), repeat=4)))
    masks = (np.einsum('ji,ixyz->jxyz',N,xyz)-R[:,None,None,None])%16
    def pulse(t):
        return (masks==t%16).astype(int)
    def wave(t):
        signal = np.einsum('ij,jxyz->ixyz',flags,pulse(t))
        return 2+sign[t%4]*b[:,None]+signal[None]
    a,y = wave(-1),wave(0)
    count=0
    for t in range(16):
        total = sum(np.roll(y,s,axis=i) for i in (-3,-2,-1) for s in (-1,1))
        z=((total+1)//3-a)%8
        check(z==wave(t+1))
        # y is at t, a at t-1. Decode at t+1 from z and a.
        g=z+a-4
        for j,v in enumerate(N):
            shifts=v*np.array([2,-1,-1])
            u=np.minimum.reduce([np.roll(g,tuple(-i*shifts),axis=(-3,-2,-1)) for i in range(8)])
            extracted=np.minimum(u,np.roll(u,2*v[0],axis=-3))
            check(extracted==flags[None,:,j,None,None,None]*pulse(t+1)[j])
            count+=extracted.size
        a,y=y,z
    return count


def fields(k,omega,E,cB,point):
    z=np.exp(2j*np.pi*(k @ point[:3]-omega*point[3]))
    return (z @ np.hstack((E,cB))).real


def averaging(m):
    h=2.**(-m)
    L=int(np.ceil(h**(-2/3)))
    u=np.arange(2**m)
    # Circular kernel and dyadic lengths. Each profile has mean 1/2 after scaling.
    def box(a):
        b=np.r_[0.,np.cumsum(np.r_[a,a[:L-1]])]
        return (b[L:]-b[:-L])/L
    err=deriv=0.
    for i in range(8):
        f=2*np.pi*(1+i%3)
        phase=f*u*h+.57*i
        p=(1+np.cos(phase))/2
        start=R[i//2]+16*(i%2)
        means=np.roll(p,-start).reshape(-1,32).mean(axis=1)
        sums=np.r_[0.,np.cumsum(means)]
        check(abs(sums[-1]-round(sums[-1]))<1e-7)
        sums[-1]=round(sums[-1])
        bits=np.diff(np.floor(sums))
        check((bits==1)|(bits==0))
        a=np.zeros(len(u))
        a[start::32]=32*bits
        check(np.ptp(np.cumsum(a-p))<96.01)
        val=2*box(box(a)[::-1])[::-1]-1
        delta=(np.roll(val,-1)-np.roll(val,1))/(2*h)
        err=max(err,np.max(abs(val-np.cos(phase))))
        deriv=max(deriv,np.max(abs(delta+f*np.sin(phase))))
    return [m,L,round(float(err),7),round(float(deriv),5)]


def product_test(m,speed=None):
    k=np.array([[1,0,0],[1,2,0],[1,1,1]])
    unit=k/np.linalg.norm(k,axis=1)[:,None]
    c=1/np.sqrt(3.)
    omega=(speed or c)*np.linalg.norm(k,axis=1)
    lam=(omega[:,None]+k @ N.T)/4
    check(np.max(abs(lam @ N-k)) < 1e-14)
    E=np.array([[0,1,.5j],[2,-1,.75j],[1,1j,-1-1j]])/4
    cB=np.cross(unit,E)
    amp=np.hstack((E,cB))
    h=2.**(-m)
    B=2*m
    p=5+24*B*len(k)
    period=16*p
    scale=2**B-1

    def word(j,index):
        s=h*(index*period+R[j])
        phase=np.exp(2j*np.pi*lam[:,j]*s)
        vals=amp*phase[:,None] if j==0 else np.repeat(phase[:,None],6,axis=1)
        floats=np.stack((vals.real,vals.imag),axis=-1).ravel()
        ints=np.rint((floats+1)*scale/2).astype(np.int64)
        check((ints>=0)&(ints<=scale))
        data=((ints[:,None]>>np.arange(B))&1).ravel()
        w=np.zeros(p,dtype=int)
        w[:3]=1
        w[4:-1:2]=data
        return w

    def recover(j,u):
        left=(u-R[j])//period
        # Form a local segment of the separated stream with unknown framing.
        blocks=np.concatenate([word(j,int(x)) for x in range(left-2,left+3)])
        raw_stream=np.zeros(5*period,dtype=np.int8)
        raw_stream[::16]=blocks
        offset=(u-R[j])%period
        segment=raw_stream[offset:offset+4*period]
        starts=np.flatnonzero(segment[:-32]*segment[16:-16]*segment[32:])
        pos=2*period
        lo=max(starts[starts<=pos])
        def read(start):
            data=segment[start+64:start+period-16:32].reshape(-1,B)
            values=2*(data @ (1<<np.arange(B)))/scale-1
            arr=values.reshape(len(k),6,2)
            return arr[:,:,0]+1j*arr[:,:,1]
        a=(pos-lo)/period
        return (1-a)*read(lo)+a*read(lo+period)

    def decode(coords):
        u=N @ coords[:3]-coords[3]
        return np.prod([recover(j,u[j]) for j in range(4)],axis=0).sum(axis=0).real

    pts=np.array([[.24,-.312,.31,.49],[.301,.312,-.213,.14],[.03,.204,-.37,.816]])
    err,res=0.,0.
    for coords in np.rint(pts/h).astype(np.int64):
        err=max(err,np.linalg.norm(decode(coords)-fields(k,omega,E,cB,h*coords)))
        grad=np.array([(decode(coords+e)-decode(coords-e))/(2*h) for e in np.eye(4,dtype=int)])
        curl=lambda d: np.array([d[1,2]-d[2,1],d[2,0]-d[0,2],d[0,1]-d[1,0]])
        res=max(res,np.linalg.norm(grad[3,:3]-c*curl(grad[:3,3:])),
                np.linalg.norm(grad[3,3:]+c*curl(grad[:3,:3])))
    check(err<100*(period*h)**2)
    check(res<1000*(period*h) if speed is None else res>1)
    return [m,period,round(float(err),7),round(float(res),5)]


if __name__=='__main__':
    count=raw()
    samples=[product_test(m) for m in (20,22,24)]
    averages=[averaging(m) for m in (12,15,18)]
    wrong=product_test(24,2.)
    for rows in (samples,averages):
        check(all(a[i]>b[i] for a,b in zip(rows,rows[1:]) for i in (2,3)))
    print(json.dumps(dict(raw_bits=count,profiles=samples,averaging=averages,
                          speed_two=wrong),sort_keys=True))
