"""A paid invasive contact, with subsequent physical decision."""
from packet import stationary, val, K, dirs, nbr, np, expected
from itertools import product


def inputs(h,p,n,t):
    sites=[nbr(n,d) for d in dirs if nbr(n,d)!=p]
    values=np.array([val(h[t],q) for q in sites])
    old=val(h[t-1],n)
    return sites,values,old


def evaluate(values,old,charges):
    a,b=charges[:,0],charges[:,1:]
    sums=((b[:,:,None]+values[None,:,:])%8).sum(axis=1)+1
    code=[]
    for s in (3,4):
        y=((s+a)%8)[:,None]
        digits=((sums+y)//3-old[None,:])%8
        code.append(digits)
    return np.array(code)


def generate():
    return np.array(list(product(range(8),repeat=6)),dtype=np.int16)


def separated(words):
    hits=np.bitwise_or.reduce(1<<words,axis=-1)
    return (hits[0]&hits[1])==0


def show(base):
    changes=generate()
    targets=np.array([sum(min(v,8-v) for v in code) for code in changes])
    for k,d in enumerate(dirs):
        n=nbr(K,d)
        laws={}
        for t in expected:
            sites,vals,old=inputs(base,K,n,t)
            digits=evaluate(vals,old,changes)
            win=separated(digits)
            fixed=win&np.all(digits==digits[:,:,[0]],axis=(0,2))
            choice=np.where(win)[0]
            print(k,t,'wins',len(choice),'binary',int(fixed.sum()),
                  'min changes',int(np.min((changes[choice]!=0).sum(axis=1))) if choice.size else None,
                  'K shifts',sorted(set(map(int,changes[choice,0]))))
            laws[t]=digits
        positions=[]
        for t,digits in laws.items():
            positions.append(separated(digits))
        common=np.logical_and.reduce(positions)
        allwords=np.concatenate(list(laws.values()),axis=-1)
        code=separated(allwords)
        print(k,'shared',int(common.sum()),'fixed decoder',int(code.sum()))
        for selected in (common,code):
            if selected.any():
                j=int(np.argmin(np.where(selected,targets,1000)))
                print(' example',list(map(int,changes[j])),allwords[:,j].tolist())


if __name__=='__main__':
    show(stationary())
