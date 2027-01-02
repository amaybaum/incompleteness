import sys
sys.path.insert(0,'../W2')
from lang import *
def show(L,c,up,dn,T,W=40,src=True):
    o,n=start(L,c,up,dn,src)
    for t in range(T):
        print('%3d '%t+''.join('.#'[o[z]] if (z-c)%1==0 else ' ' for z in range(c-W,c+W)))
        o,n=step(o,n)
print('source alone');show(400,200,[],[],40)
print('up at 8');show(400,200,[8],[],50)
print('up at 6,10');show(400,200,[6,10,14],[],50)
