# sign rules on commuting triples; classes mod renaming, n=2,3 ; local triviality on isotropic planes
import itertools,sys
def om(p,q,n):
    m=(1<<n)-1
    return (bin((p&m)&(q>>n)).count('1')+bin((p>>n)&(q&m)).count('1'))&1
def rank(rows):
    piv={}
    r=0
    for v in rows:
        while v:
            h=v.bit_length()-1
            if h in piv: v^=piv[h]
            else: piv[h]=v;r+=1;break
    return r,piv
for n in (2,3):
    N=4**n
    lines=sorted({tuple(sorted((p,q,p^q))) for p in range(1,N) for q in range(1,N) if p!=q and om(p,q,n)==0})
    li={l:i for i,l in enumerate(lines)}
    cob,_=rank([sum(1<<i for i,l in enumerate(lines) if p in l) for p in range(1,N)])
    # planes
    cons=[]
    if n==3:
        planes=set()
        for l in lines:
            for r in range(1,N):
                if r not in l and all(om(r,x,n)==0 for x in l):
                    s=[a^b for a in (0,)+l for b in (0,r)]
                    planes.add(tuple(sorted(x for x in s if x)))
        for P in planes:
            pl=[l for l in lines if set(l)<=set(P)]
            assert len(pl)==7
            # left kernel of incidence: all subsets with even point cover
            for m in range(1,128):
                cnt={}
                for j in range(7):
                    if m>>j&1:
                        for x in pl[j]: cnt[x]=cnt.get(x,0)^1
                if not any(cnt.values()): cons.append(sum(1<<li[pl[j]] for j in range(7) if m>>j&1))
        print('planes',len(planes))
    rc,_=rank(cons)
    print(n,'lines',len(lines),'coboundary rank',cob,'constraints',rc,'classes dim',len(lines)-rc-cob)
