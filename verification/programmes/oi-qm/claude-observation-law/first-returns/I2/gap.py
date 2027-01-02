src=open('gen354.py').read().split("print('''")[0]
exec(src)
O=18
worst=99
for name,sup in bodies:
    for v in (1,3):
        p=[0]*n;c=[0]*n
        for s in sup: (p if s&1 else c)[O+s]=2
        c[O-4]=v;p[O-5]=v
        for t in range(13):
            left=min(i for i in range(n) if p[i] or c[i])
            worst=min(worst,left-(O-18+t))
            p,c=step(p,c)
print('smallest distance between the following carrier (spacing 14) and anything of the pass:',worst)
# receding carrier as memory: law 354, no body, one left-moving carrier w, then right-moving stream
import random
n=400
def run(vs,w,sp=24):
    p=[0]*n;c=[0]*n
    c[200]=w;p[201]=w
    for i,v in enumerate(vs): c[160-sp*i]=v;p[159-sp*i]=v
    out=[]
    for t in range(330):
        if c[300] in(1,3) and p[299]==c[300]: out.append(c[300])
        p,c=step(p,c)
    return out
def step(p,c):
    e=[0]+c+[0]
    return c,[(G(e[i],e[i+2])+4-p[i])%4 for i in range(n)]
for vs in ([1,3,3,1,1],[3,3,1,3,1]):
    for w in (1,3): print('in',vs,'left mover',w,'out',run(vs,w))
