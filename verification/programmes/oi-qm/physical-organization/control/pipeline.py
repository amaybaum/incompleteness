"""Live late requests, two-tick data slots. From independent-writer use PYTHONPATH=early."""
from selector import *
def pipe(h,word,clamp=None,mut=None,move=False,pre=False,fail=None):
    u=stock(h)
    if move:
        u[-1][times(6,b)]=u[-1].pop(plus(P,a))
    if mut is not None:inc(u[mut[0]],*mut[1:])
    if pre:
        for k,(x,y,j) in enumerate(word):
            for v,d in ((a,x),(b,y)):inc(u[-2],plus(times(-2*k,c),times(2,v)),(-1)**k*d)
    replies=[]
    for t in range(2*len(word)+3):
        r=u[t]=advance(u[t-2],u[t-1])
        if t==0 and clamp is not None:r[P]=clamp
        if t%2: continue
        k=t//2
        if k>=2:
            target=times(-2*(k-2),c)
            replies.append(r.get(target,0))
            if k==2 and fail is not None:r[target]=fail
        if k<len(word) and not pre:
            x,y,_=word[k]
            for v,d in ((a,x),(b,y)):inc(r,plus(times(-2*k,c),times(2,v)),-d)
        if 0<k<=len(word):
            inc(r,plus(times(-2*(k-1),c),(g,h1)[word[k-1][-1]]),1)
    return replies,u
def hits(**kwargs):
    return scores(lambda h,x,y,j:pipe(h,[(x,y,j)],**kwargs)[0][0])
def test():
    for z in [None]+list(range(-3,5)):
        print('clamp',z,hits(clamp=z))
    print('relocate',hits(move=True))
    for n in (1,2,3):
        for pre in (False,True):
            total=err=0
            for w in product(list(product(range(2),repeat=3)),repeat=n):
                for h in range(2):
                    vals,u=pipe(h,w,pre=pre)
                    result=1
                    for i,(x,y,j) in enumerate(w):
                        result*=(x,y)[j]
                        if vals[i]!=result:
                            err+=1
                            break
                    total+=1
            print('depth',n,'preload',pre,'bad',err,'total',total)
    for fix in (0,1):
        err=total=0
        for w in product(list(product(range(2),repeat=3)),repeat=2):
            for h in range(2):
                vals,u=pipe(h,w,fail=fix)
                err+=int(vals[-1]!=fix*w[1][w[1][-1]])
                total+=1
        print('link clamp',fix,'bad',err,'total',total)
def faults():
    for t,r in ((-2,4),(-1,5)):
        total=good=invalid=allgood=0
        hist=Counter()
        for s in product(range(-r,r+1),repeat=3):
            if sum(map(abs,s))>r:continue
            for d in range(1,8):
                ans=hits(mut=(t,s,d))
                n=sum(ans['hits_out_of_8'])
                invalid+=sum(ans['invalid'])
                hist[n]+=1
                allgood+=int(n==16)
                total+=1
                good+=n
        print('mutations',t,'settings',total,'perfect',allgood,'right',good,'invalid',invalid,'out of',total*16,'histogram',sorted(hist.items()))
if __name__=='__main__':
    test()
    faults()
