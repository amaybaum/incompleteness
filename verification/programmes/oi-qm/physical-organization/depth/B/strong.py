from itertools import product
from collections import Counter

center=(0,0,2)
left=(0,0,0)
link=(0,0,1)
def around(s):
    x,y,z=s
    return ((x-1,y,z),(x+1,y,z),(x,y-1,z),(x,y+1,z),(x,y,z-1),(x,y,z+1))
def cone(s):
    x,y,z=s
    return abs(x)+abs(y)+abs(z-2)
sites=[v for v in product(range(-7,8),range(-7,8),range(-5,10)) if cone(v)<=7]
near={v:around(v) for v in sites}
dom={t:[v for v in sites if cone(v)<=6-t] for t in range(7)}
bits=tuple(product(range(2),repeat=3))
def run(h,u,v,fix=None,record=None,omit=''):
    x,y,j=u
    a,b,k=v
    old=dict.fromkeys(sites,3)
    old[0,0,-4]=5 if omit!='brake' else 3
    old[-2,0,0]=3+x
    old[0,-2,0]=3+y
    old[(0,-2,-2) if j else (-2,0,-2)]=0
    old[-1,-2,-1]=old[-2,-1,-1]=2
    if omit not in ('data','stage'):
        old[2,0,2]=3-a
        old[0,2,2]=3-b
    if omit not in ('base','stage'):old[1,1,2]=4
    if omit not in ('marker','stage'):
        old[(1,3,2) if k else (3,1,2)]=7
    cur=dict.fromkeys(sites,3)
    cur[0,0,-1]=3+h
    if omit not in ('supports','x'):cur[1,0,-2]=2
    if omit not in ('supports','y'):cur[0,1,-2]=2
    traces=[]
    for t in range(7):
        z={}
        for s in dom[t]:
            a1,b1,a2,b2,a3,b3=near[s]
            tot=cur[a1]+cur[b1]+cur[a2]+cur[b2]+cur[a3]+cur[b3]
            z[s]=((tot+1)//3-old[s])%8
        traces.append(dict(z))
        if t==0 and record is not None:z[0,0,-2]=record
        if t==4 and fix is not None:z[left]=3+fix
        old,cur=cur,z
    return traces

def exact():
    for f in (None,0,1):
        detailed=Counter()
        diff=Counter()
        for h,u,v in product((0,1),bits,bits):
            R=run(h,u,v,f)
            p=u[u[2]]
            q=v[v[2]]
            b=p if f is None else f
            assert R[4][left]==3+p
            assert R[6][center]==3+b*q
            gate=tuple(R[5][w]-3 for w in around(center))
            assert gate==(0,q*(1-v[2]),0,q*v[2],b,0)
            assert R[4][center]==3
            stage=(R[3][link],tuple(R[4][w] for w in around(link) if w!=left))
            detailed[stage]+=1
            if f is None:
                S=run(h,u,v,omit='stage')
                for t in range(5):
                    # Same first cone, distances measured from O. Include older starts through separate reasoning.
                    for w in dom[t]:
                        if sum(map(abs,w))<=4-t and R[t][w]!=S[t][w]:
                            diff[t,w]+=1
        print('fix',f,'count',sum(detailed.values()),'link prestate', sorted(detailed.items()))
        if f is None: print('first cone differing positions vs next stage absent',sorted(diff.items()))
def removal():
    for case,r in [('',a) for a in (None,*range(8))]+[(a,None) for a in ['brake','supports','x','y','data','base','marker','stage']]:
        cnt=Counter()
        for h,u,v in product((0,1),bits,bits):
            R=run(h,u,v,record=r,omit=case)
            p=u[u[2]]
            q=v[v[2]]
            cnt['first wrong',u[2]]+=int(R[4][left]!=3+p)
            cnt['last wrong',v[2]]+=int(R[6][center]!=3+p*q)
            cnt['invalid',0]+=int(R[4][left] not in (3,4))
            cnt['invalid',1]+=int(R[6][center] not in (3,4))
        print('record raw',r,'omit',case or 'none', sorted(cnt.items()))
if __name__=='__main__':
    exact()
    removal()
