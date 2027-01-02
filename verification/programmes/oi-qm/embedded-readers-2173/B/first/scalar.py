"""Independent table replay from quiet slices -8,-7. Fixed exterior."""
from itertools import product

B=48
grid=list(product(range(-B,B+1),range(4),range(4)))
def pos(w,i=1,j=3):
    return 16*(w+B)+4*(i%4)+j%4
neighbors=[(pos(w+1,i,j),pos(w-1,i,j),pos(w,i+1,j),
            pos(w,i-1,j),pos(w,i,j+1),pos(w,i,j-1)) for w,i,j in grid]
L=len(grid)
neighbors[0:16]=[(a,L,c,d,e,f) for a,b,c,d,e,f in neighbors[0:16]]
neighbors[-16:]=[(L,b,c,d,e,f) for a,b,c,d,e,f in neighbors[-16:]]
powers={29:[(-16,1),(-14,-2)],
        33:[(-22,-2),(-20,2),(-18,-2),(-16,-1)],
        41:[(-22,1),(-20,-2)]}
truth={29:('3434','6322','0717'),33:('4334','1044','3335'),41:('4433','4225','1116')}


def trace(t,x,y,sub,style):
    a=b=[3]*(L+1)
    cmd={-4:[(-4,1),(-2,1),(2,1),(4,1)],
         -3:[(-3,1-x),(3,1-y)],0:[(-4,1),(-2,-1),(2,1),(4,-1)]}
    if style==1:
        cmd[2]=powers[t]
    else:
        w={29:-14,33:-18,41:-20}[t]
        cmd[1]=[(w-1,-1),(w+1,-1)]
        cmd[2]=[(w,-int(t!=33))]
        cmd[5]=[(w-1,-1),(w+1,1)]
    natural=None
    for u in range(-6,49):
        z=[(round((b[i]+b[j]+b[k]+b[l]+b[m]+b[n])/3)-v)%8
           for v,(i,j,k,l,m,n) in zip(a,neighbors)]+[3]
        if u==-6:
            z[pos(0,2,2)]=2
        for w,c in cmd.get(u,[]):
            for j,s in enumerate([1,-1,1,-1]):
                p=pos(w,-j,j)
                z[p]=(z[p]+s*c)%8
        if u==t:
            natural=z[pos(-3)]
            z[pos(-3)]=sub
        assert z[:16]==z[-17:-1]==[3]*16
        a,b=b,z
    return natural,b[pos(-4)]


if __name__=='__main__':
    assert all(round(k/3)==(k+1)//3 for k in range(43))
    for t in truth:
        for style in (1,3):
            rows=[]
            for z in (3,4):
                inputs,outputs=zip(*(trace(t,x,y,z,style) for x,y in product((0,1),repeat=2)))
                word=''.join(map(str,inputs))
                rows.append(''.join(map(str,outputs)))
                assert word==truth[t][0]
            assert (word,*rows)==truth[t]
            print(t,style,word,*rows)
