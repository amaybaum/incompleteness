from g3 import *
bx=Box(-14,14,-14,14,-34,60)
G=[(-1,1,-28,34,1,-0),(1,-1,-28,34,1,0)]
# oscillators use phase r(t-w-x-y)
ex=[(1,1,-3,1),(1,1,-2,1),(2,-2,-1,-1),(-1,-1,-3,1),(-1,-1,-2,1),(-2,2,-1,-1)]
osc=G+[(x,y,w,w,s,x+y) for x,y,w,s in ex]
f=lambda t: bx.field(osc,[(0,0,'R',2,1)],t)
t=-50;a,b=f(t-1),f(t)
while t<78:a,b=step3(a,b);t+=1
def part(a,b,sx):
    A=a.copy();B=b.copy();return A,B
# isolate object with x<=-3,y>=3
import sys
m=np.zeros(bx.sh,bool); m[:14-2, 14+3:, :]=1
A=np.where(m,a,0);B=np.where(m,b,0)
def lst(A,B): return rest(bx,A,B,t)
for k in range(0,8):
    L=rest(bx,A,B,t+k); print(k,'A',[(x,y,w,u) for x,y,w,u,v in L if u],'\n   B',[(x,y,w,v) for x,y,w,u,v in L if v]); A,B=step3(A,B)
