from relay import *
cases=[(T,m) for T,m in product(range(4),range(2))]
modes=['full','noSource','noMirror','neither','front','omit0','omit1','omit2']
def launch(t):
    result=[]
    for name in modes:
        mask=np.ones(w.size,dtype=bool)
        if name in ('noSource','neither'):mask[w>=0]=False
        if name in ('noMirror','neither'):mask[w<=-300]=False
        if name=='front':mask[w< -300]=False
        for T,m in cases:
            result.append(idle(t)*mask+sum(pulse(t-T,c) for j,c in enumerate((0,360+6*m,500)) if name!='omit'+str(j)))
    return colors(np.array(result))
a,b=launch(-41),launch(-40);clean(a);clean(b)
R={}; query={}; untied={}; flag={}
for t in range(-39,1752):
    a,b=b,evolve(a,b)
    clean(b)
    if t in range(0,600):
        for i,(T,m) in enumerate(cases):
            if i not in query and not np.array_equal(b[i,0],b[i+56,0]+pulse(t-T,500)):
                query[i]=t-T
    if 0<t<1250:
        for i,(T,m) in enumerate(cases):
            if i in untied: continue
            diff=b[i,0]-b[i+16,0]-idle(t)*(w<=-300)
            if np.any(diff):
                untied[i]=(t-T-900,(-300-w[diff!=0]).tolist())
    for lo,hi in ((-12,40),(0,40),(30,35)):
        for i in (0,2,4,6):
            if (i,lo) in flag:continue
            region=(-300-w>=lo)&(-300-w<=hi)
            if np.any(b[i,0,region]!=b[i+1,0,region]):
                flag[i,lo]=t-cases[i][0]-900
    if 1330<=t<=1333 or 1526<=t<=1529 or 1616<=t<=1619 or 1748<=t<=1751 or 1647<=t<=1651:
        R[t]=b
print('first missing query',query)
print('first interaction',untied)
print('message differences',flag)
for k,name in enumerate(modes):
    sites=[]
    probe=[]
    for i,(T,m) in enumerate(cases):
        sites.append(tuple(int(z) for z in rails(R,8*k+i,T)))
        probe.append(end(R,8*k+i,T,m))
    scores=sum(end(R,8*k+i,T,m,score=True) for i,(T,m) in enumerate(cases))
    print(name,sites,probe,scores.tolist())
print('cpu',process_time()-start)
