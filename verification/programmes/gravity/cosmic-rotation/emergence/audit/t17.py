from core import *
import itertools
from t16b import odd,nb,Fold,chiral
F=chiral()
mir=lambda G:G[:,(-np.arange(4))%4,:]
print('chiral sample F, max|nbF|',abs(nb(F)).max(),'sigma classes',np.unique(nb(F)%3,return_counts=True)[1])
tot=lambda G,T,**k:int(sum(x-y for x,y in odd(G,(1,2,4),T,**k)))
print('odd part T=1,3,5: chiral',[tot(F,T) for T in(1,3)],'mirror',[tot(mir(F),T) for T in(1,3)],'old template (nb=0)',[tot(Fold,T) for T in(1,3)])
# raw modular check, several alphabets, one phase, full 3D
for q in (32,64,10**6):
    G=np.tile(F,(3,3,3));s=(1,1,-1,-1);base=q//2 - (q//2)%1
    S=Sim(q,base+s[3]*G,base+s[0]*G,0)
    for t in range(1,40): S.to(t); assert (S.b==base+s[t%4]*G).all()
print('stationary at q=32,64,1e6')
# transport: U pulse in a sigma-active medium, fixed medium, no averaging
x=np.arange(4);Sx=np.array([0,1,0,-1]);Cx=np.array([1,0,-1,0]);U=Sx[:,None]*Cx[None,:];V=Cx[:,None]*Sx[None,:]
Lz=192;z=np.arange(Lz)
def run(G,D):
    s=(1,1,-1,-1);m=np.tile(G,(1,1,Lz//4)); p=lambda t:(-1)**(t%2)*U[:,:,None]*f(3*(z-20)-t)
    A=Sim(0,s[3]*m+p(-1),s[0]*m+p(0),0);A.to(3*D); d=A.b-s[(3*D)%4]*m
    pl=d[:,:,20+D]; return int((pl*U).sum()),int((pl*V).sum()),round(float(np.sqrt((d.astype(float)**2).mean())),2)
rng=np.random.default_rng(1)
for nm,G in(('old template',Fold),('chiral',F),('mirror',mir(F))):
    print(nm,'(U,V,rms) at D=1,2,4,8,16,32',[run(G,D) for D in(1,2,4,8,16,32)])
