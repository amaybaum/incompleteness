from w import *
import sys
from collections import Counter
W=int(sys.argv[1]);r=np.load('scan_%d.npz'%W)['r'].astype(int)
x,y,dz,tk=r[:,0],r[:,1],r[:,2],r[:,3];ch=r[:,4:16];g=r[:,16];ba=r[:,17:29];h=r[:,29]
# ch columns: bit b, end e : 6*b+2*e (+1 tolerant)
def any_(a,e,tol,b=None): 
    return np.any([a[:,6*q+2*e+tol] for q in((0,1) if b is None else (b,))],axis=0)
print('flips',len(r),'per tick',len(r)/26)
for tol in(0,1):
    for e in range(3):
        print('tolerant' if tol else 'exact   ','read after period',3+e,'| chain either',any_(ch,e,tol).sum(),'bit0',any_(ch,e,tol,0).sum(),'bit1',any_(ch,e,tol,1).sum(),'| bare either',any_(ba,e,tol).sum(),'bit0',any_(ba,e,tol,0).sum(),'bit1',any_(ba,e,tol,1).sum())
b=r[:,4:16];print('chain marks at end (bit1) >baseline+40:',(g>np.median(g)+40).sum(),'bare marks>20',(h>20).sum(),'max',h.max())
bad=any_(ch,1,0)
print('harmful by tick',[int((bad&(tk==t)).sum()) for t in range(26)])
print('harmful by column',sorted(((k,int(v)) for k,v in Counter(zip(x[bad].tolist(),y[bad].tolist())).items()),key=lambda q:-q[1]))
b2=any_(ba,1,0);print('bare by tick',[int((b2&(tk==t)).sum()) for t in range(26)],Counter(zip(x[b2].tolist(),y[b2].tolist())))
print('by distance |dz|: ',[(q,int((bad&(abs(dz)//4==q)).sum()),int((b2&(abs(dz)//4==q)).sum())) for q in range(W//4+1)])
if W==8:
    k=(x>=-3)&(x<=2)&(y>=-7)&(y<=3);print('K3 box:',k.sum(),'chain',(bad&k).sum()/k.sum(),'bare',(b2&k).sum()/k.sum(),'end of same period: chain',(any_(ch,0,0)&k).sum()/k.sum(),'bare',(any_(ba,0,0)&k).sum()/k.sum(),'bare tolerant',(any_(ba,1,1)&k).sum()/k.sum())
G=g>np.median(g)+20
print('bit1 wrong & growth',(any_(ch,1,0,1)&G).sum(),'bit1 wrong, no growth',(any_(ch,1,0,1)&~G).sum(),'growth but right',(G&~any_(ch,1,0,1)).sum())
print('by window W: (W, chain harmful, bare harmful, bare tolerant) read one period later; per tick')
for w_ in (4,8,12,16,20,24,28,32,36,40):
    if w_>W:break
    k=abs(dz)<=w_;print(w_,(bad&k).sum(),(b2&k).sum(),(any_(ba,1,1)&k).sum(),'per tick %.0f %.1f %.1f ratio %.1f %.1f'%((bad&k).sum()/26,(b2&k).sum()/26,(any_(ba,1,1)&k).sum()/26,(bad&k).sum()/(b2&k).sum(),(bad&k).sum()/(any_(ba,1,1)&k).sum()))
print('chain harmful: x range',x[bad].min(),x[bad].max(),'y',y[bad].min(),y[bad].max(),'y counts',sorted(Counter(y[bad].tolist()).items()))
st=((tk>=16)|(tk<4));print('single-copy ticks (16..25,0..3):',(bad&st).sum()/14,'per tick; three-copy ticks 4..15:',(bad&~st).sum()/12)
print('sign of error position ahead(dz>0)/behind',(bad&(dz>0)).sum(),(bad&(dz<=0)).sum())
