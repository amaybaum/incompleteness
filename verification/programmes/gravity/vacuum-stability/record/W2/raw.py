import numpy as np
def f(p,c):
    S=sum(np.roll(c,s,a) for a in range(3) for s in(1,-1)); return c,((S+1)//3-p)%2
def bg(t,sh):
    x,y,z=np.indices(sh); return (((t%4)//2)+x+y)%2
if __name__=='__main__':
    sh=(12,12,140); bad=0
    for t in range(4): bad+= (f(bg(t-1,sh),bg(t,sh))[1]!=bg(t+1,sh)).sum()
    print('background violations',bad)
    for ph in range(4):
      for x in range(2):
        for y in range(2):
          for z in range(2):
            p,c=bg(ph-1,sh),bg(ph,sh); c[4+x,4+y,60+z]^=1; cnt=[]
            for t in range(1,60):
                p,c=f(p,c); d=np.argwhere(c!=bg(ph+t,sh)); assert sorted(map(tuple,d))==[(4+x,4+y,60+z-t),(4+x,4+y,60+z+t)]
    print('all 32 single errors: exactly two changed cells at z0+-t')
