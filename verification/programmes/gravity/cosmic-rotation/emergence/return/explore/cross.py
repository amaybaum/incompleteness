from dev import *
def pair(C,D,s1=1,s2=1):
    z=np.arange(-300,301)
    def st(t): return (s1*pulse(z,t,C)+s2*pulse(-z,t,D)).astype(np.int16)
    a,b=st(-1),st(0); H=700; ser={p:np.zeros((H+1,2),int) for p in(150,-151)}
    for t in range(1,H+1):
        a,b=step(a,b)
        for p in ser: ser[p][t]=b[p+300],b[p+301]
        if t>560:a[:20]=a[-20:]=0;b[:20]=b[-20:]=0
    return decode(ser[150],150),decode(ser[-151],-151)
for off in range(0,24,2):
    r,l=pair(200+off,200)
    print(off,[ (k,c-200-off if k=='R' else c) for k,c,*_ in r if k!='L'],[(k,c-200 if k=='L' else c) for k,c,*_ in l if k!='R'])
