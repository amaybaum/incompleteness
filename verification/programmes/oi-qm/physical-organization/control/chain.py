from selector import *
def closed(h,x,y,j):
    m,n=(a,b) if j==0 else (b,a)
    return {-2:{times(4,c):2,times(2,a):x,times(2,b):y,times(2,plus(m,c)):-3,plus(plus(times(2,m),n),c):-1,plus(plus(times(2,n),m),c):-1},-1:{c:h,plus(P,times(-1,a)):-1,plus(P,times(-1,b)):-1}}
def init(s,kind):
    h,x,y,j=s
    if kind=='closed':return closed(*s)
    return stock(h)
def chain(s,tail,kind='live',drive='late',fix=None):
    h,x,y,j=s
    u=init(s,kind)
    starts=[(2,O,x,y,j)]
    for k,(xx,yy,jj) in enumerate(tail,1):
        starts.append((2+2*k,times(-2*k,c),xx,yy,jj))
    if drive=='pre':
        for k,(t,pos,xx,yy,jj) in enumerate(starts[1:],1):
            for v,d in ((a,xx),(b,yy)):inc(u[-2],plus(pos,times(2,v)),(-1)**k*d)
    for i in range(starts[-1][0]+3):
        r=u[i]=advance(u[i-2],u[i-1])
        if i==4 and fix is not None:r[O]=fix
        for t,pos,xx,yy,jj in starts:
            if kind=='closed' and t==2: continue
            if i==t-1 and (t==2 or drive=='late'):
                for v,d in ((a,xx),(b,yy)):inc(r,plus(pos,times(3,v)),2*d)
            if i==t:inc(r,plus(pos,(g,h1)[jj]),1)
    return u
def front(u,t):
    return sorted((p,d) for p,d in u[t].items() if p[2]>=t-4 and d)
def main():
    print('closed')
    for s in univ:
        u=chain(s,[],'closed')
        print(s,trace(u),[u[2].get(v,0) for v in (g,h1)])
    for kind,drive in product(('live','closed'),('pre','late')):
        counts=Counter()
        for s,r in product(univ,product(range(2),repeat=3)):
            for fix in [None,0,1]:
                v=chain(s,[r],kind,drive,fix)
                goal=(s[1+s[-1]] if fix is None else fix)*r[r[-1]]
                counts[(str(fix),goal,v[6].get(times(-2,c),0))]+=1
        print(kind,drive,sorted(counts.items()))
    for kind in ('live','closed'):
        for s in [(1,1,1,0),(0,1,1,1)]:
            u=chain(s,[],kind)
            print(kind,s,[(i,front(u,i)) for i in [3,4]])
if __name__=='__main__':main()
