from core import *
import itertools
# --- closed cycle 5152
Q=lambda L,w,t:(-1)**(t%2)*f(3*w-t+L-2)
w=np.arange(-512,512)
def init5(I,t):
    d=r4(t)*((w==0)*1-(w==-432)-(w==432))+Q(576,w,t)
    for i in range(4): d=d+(Q(96*i,w,t) if I[i] else Q(768+96*i,w,t))
    return d
for I in itertools.product((0,1),repeat=4):
    a0,b0=init5(I,-37),init5(I,-36); a,b=a0,b0; t=-36
    while t<5116:
        a,b=b,step1(a,b); t+=1
        if t==529: assert b[512-13]==1+(sum(I)==3)
    assert (a==a0).all() and (b==b0).all()
print('5152 cycle ok, all 16')
# wrong phase: does the same machine still "work" if the probe is 2 ticks late, or if an oscillator has the other phase?
def cyc(I,mod):
    out=[]
    a,b=[mod(init5(I,t),t) for t in(-37,-36)]; a0,b0=a.copy(),b.copy()
    for t in range(-36,5116): a,b=b,step1(a,b)
    return bool((a==a0).all() and (b==b0).all())
I=(1,1,0,1)
print('one extra unit oscillator on the axis at w=100 -> cycle returns:',cyc(I,lambda d,t:d+r4(t)*(w==100)),' central clock phase +1:',cyc(I,lambda d,t:d+(r4(t+1)-r4(t))*(w==0)))
# --- 48-level comparison table by layers (l, j mod 3)
def compare(X,Y,D=12,setg='compare',flip=None):
    G,Hh,Ws={'compare':(-18,18,[(-9,-2,11),(-7,-1,8),(1,5,-6)]),'scramble':(0,5,[(-14,17,-3),(-20,-1,21),(9,-19,10)]),'off':(0,0,[(-9,-2,11),(-7,-1,8),(1,5,-6)])}[setg]
    Xs=(6,-6,-3,1);Ys=(-5,6,3,-1); Lz=96;l=np.arange(Lz)-48
    ff={}
    if X is not None:
        for i,v in enumerate([Xs[X]]+[v for k,v in enumerate(Xs) if k!=X]): ff[-4*i]=ff.get(-4*i,0)+v
    if Y is not None:
        for i,v in enumerate([Ys[Y]]+[v for k,v in enumerate(Ys) if k!=Y]): ff[2-4*i]=ff.get(2-4*i,0)+v
    gg={2:G,4:Hh}
    def U(t):
        o=np.zeros((Lz,3),int)+24
        for i,L in enumerate(l):
            o[i]+=ff.get(int(L-t),0)+gg.get(int(L+t),0)
            if L in(1,2,3): o[i]+=[1,0,-1,0][(t-int(L)%2)%4]*np.array(Ws[L-1])
        return o%48
    a,b=U(-D),U(1-D)
    for t in range(1-D,2):   # x,y,z steps: l+-1 and j -> each colour once on each adjacent layer
        S=np.roll(b,1,0).sum(1,keepdims=True)+np.roll(b,-1,0).sum(1,keepdims=True)
        a,b=b,(R(S)-a)%48
    return int(b[48+2,0])
Z=[[compare(i,j) for j in range(4)] for i in range(4)]; print(Z)
assert Z==[[7,23,39,39],[43,43,11,27],[46,30,46,30],[2,34,2,34]]
print('blank first sender',[compare(None,j) for j in range(4)],'blank second',[compare(i,None) for i in range(4)],'both',compare(None,None))
