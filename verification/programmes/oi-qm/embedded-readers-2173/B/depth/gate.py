"""From the contact to memory and on to an independent actuator."""
from detector import inputs, expected, stationary, np, nbr, K, dirs, val
from material import step, word

N=(0,3,-3)
positions=[nbr(N,d) for d in dirs if nbr(N,d)!=K]
base_charges=(4,0,0,0,2,7)


def first(h,t,commands):
    x=np.repeat(np.stack((h[t],h[t]))[None,...],len(commands),axis=0)
    x[(...,)+K]=np.array([3,4])[:,None]
    for j,p in enumerate([K]+positions):
        ix=(...,)+p
        x[ix]=(x[ix]+commands[:,j,None,None])%8
    return x,step(h[t-1],x)


def later(x,y,p):
    old=val(x,p)
    neighbours=[nbr(p,d) for d in dirs if nbr(p,d)!=N]
    vals=np.stack([val(y,q) for q in neighbours],axis=1)
    return neighbours,vals,old


def review(h):
    cmd=np.array([base_charges])
    for t in expected:
        x,y=first(h,t,cmd)
        print('t',t,'M',word(val(y,N).ravel()))
        for j,p in enumerate(positions):
            parents,values,old=later(x,y,p)
            H=(1+values.sum(axis=1)-3*old)%24
            print(j,'H',list(map(int,H.ravel())),'mod8',word((H%8).ravel()))


if __name__=='__main__':
    review(stationary())
