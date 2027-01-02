from desc import *
from collections import Counter
for e in(-6,-3,0,3):
    for up,dn in(([],[10]),([9],[]),([],[14])):
        H=raw(up,dn,40,90);c,d=clk(up),cld(dn,e);ct=Counter()
        for t in range(1,36):
            for z in range(-t-2,t+3):
                q=descr(c,d,t,z); ct[(len(q),q[0][0] if q else "-", int(q[0][4])==H[t][z] if q else H[t][z]*5)]+=1
        print(e,up,dn,{k:v for k,v in ct.items() if k[2] is False or k[0]!=1})
def pic(up,dn,e,ts,W=14):
    H=raw(up,dn,40,90);c,d=clk(up),cld(dn,e)
    for t in ts:
        print('%2d'%t,''.join('.#'[H[t][z]] for z in range(-W,W+1)),''.join((lambda q:'?' if len(q)>1 else ('.' if not q else (q[0][0] if q[0][4] else q[0][0].lower())))(descr(c,d,t,z)) for z in range(-W,W+1)))
pic([9],[],0,range(1,14))
print('down');pic([],[10],0,range(1,12))
