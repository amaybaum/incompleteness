from gun import *
# two one-cell mirrors on the same diagonal, glider between them
import sys
a={(0,0,-1):-1,(0,-1,0):-1,(-1,0,0):-1}; b={(0,0,0):-2}
b0=[]
for k2 in range(-12,-2):
  for s2 in (1,-1):
    a={(0,0,-1):-1,(0,-1,0):-1,(-1,0,0):-1}; b={(0,0,0):-2}
    b[(4,4,4)]=-1 # mirror right
    (b if k2%2==0 else a)[(k2,)*3]=s2
    A,B=dict(a),dict(b); x,y=a,b; n=0; per=None
    while n<600:
        x,y=y,step(x,y); n+=1
        if len(y)>40: break
        if x==A and y==B: per=n;break
    print(k2,s2,'period',per,'n',n,'max cells',len(y))
