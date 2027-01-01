from strong import sites,dom,near,around,bits,center,left,link,Counter,product
def trial(h,u,v,fix=None,clamp=None,move=0,remove=0,mode=0):
    x,y,j=u
    a,b,k=v
    old=dict.fromkeys(sites,3)
    if remove!=4:old[0,0,-4]=5
    mk=(1,3,2) if k else (3,1,2)
    if move!=2:
        old[2,0,2]=3-a
        old[0,2,2]=3-b
    old[1,1,2]=4
    if not move:old[mk]=7
    cur=dict.fromkeys(sites,3)
    cur[0,0,-1]=3+h
    if remove not in (1,3):cur[1,0,-2]=2
    if remove not in (2,3):cur[-1,0,-2]=2
    R=[]
    for t in range(7):
        z={w:((sum(cur[s] for s in near[w])+1)//3-old[w])%8 for w in dom[t]}
        if t==0:
            if clamp is not None:z[0,0,-2]=clamp
            if move:z[mk]=(z[mk]+4)%8
            if move==2:
                z[2,0,2]=(z[2,0,2]+a)%8
                z[0,2,2]=(z[0,2,2]+b)%8
            if mode==0:
                z[-2,0,0]=(z[-2,0,0]-x)%8
                z[0,-2,0]=(z[0,-2,0]-y)%8
        if mode==1 and t==1:
            z[-3,0,0]=(z[-3,0,0]+2*x)%8
            z[0,-3,0]=(z[0,-3,0]+2*y)%8
        if t==2:
            q=(0,-1,-1) if j else (-1,0,-1)
            z[q]=(z[q]+1)%8
        R.append(z.copy())
        if t==4 and fix is not None:z[left]=3+fix
        old,cur=cur,z
    return R
def test():
    cases=[(None,None,k,0,m) for k,m in product((0,1,2),(0,1))]
    cases+=[(f,None,0,0,0) for f in (0,1)]
    cases+=[(None,f,0,0,0) for f in range(8)]
    cases+=[(None,None,0,k,0) for k in range(1,5)]
    for f,c,d,n,m in cases:
        first=last=invalid=0
        cone=gate=0
        for h,u,v in product((0,1),bits,bits):
            p=u[u[2]]
            q=v[v[2]]
            z=f if f is not None else p
            R=trial(h,u,v,f,c,d,n,m)
            if d:assert R==trial(h,u,v,f,c,0,n,m)
            first+=R[4][left]!=3+p
            last+=R[6][center]!=3+z*q
            invalid+=R[6][center] not in (3,4)
            gate+=tuple(R[5][s]-3 for s in around(center))!=(0,(1-v[2])*q,0,v[2]*q,z,0)
            e=(1,0) if v[2]==0 else (0,1)
            a={(e[0],e[1],2):4-q}
            b={left:3+p,(e[0],e[1],1):4,(e[0],e[1],3):4,(2*e[1],2*e[0],2):3+v[1-v[2]]}
            cone+=not (all(R[3][s]==a.get(s,3) for s in dom[5]) and all(R[4][s]==b.get(s,3) for s in dom[4]))
        print('fix,clamp,move,remove,oldPlus2',f,c,d,n,m,'errors first last invalid gates cone',first,last,invalid,gate,cone)
if __name__=='__main__':test()
