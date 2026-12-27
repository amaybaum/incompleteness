import sys; sys.path.insert(0,'B')
from loops import count
for K in (1,2): print("closed 2x2x2 K",K,count(2,3,K,{},{}),count(2,3,K,{(1,1,1):1},{((1,1,1),2,1):1}),"[author's exit]",count(2,3,K,{(1,1,1):1},{((1,1,1),0,1):1}),"exit at opposite corner",count(2,3,K,{(1,1,1):1},{((0,0,0),0,-1):1}))
print("closed 3x3 K1",count(3,2,1,{},{}),"charge at centre",count(3,2,1,{(1,1):1},{((1,2),1,1):1}),"charge at its exit",count(3,2,1,{(1,2):1},{((1,2),1,1):1}))
