"""Sufficient elastic trajectories only. Units of two lag ticks."""
from itertools import product,combinations

def cross(v,u):
    b,s=v
    a,p=u
    if s==p:
        if (b-a)%3==1: return (b-2,s),u
        if (b-a)%3==2: return v,(a-2,p)
    elif (b-a)%3==0:
        return (b-1,p),(a-1,s)
    return None

def state(word,req):
    for v in req:
        nextrow=[]
        for u in word:
            result=cross(v,u)
            if result is None:return None
            v,w=result
            nextrow.append(w)
        word=nextrow
    return v

labels=tuple(product(range(3),[-1,1]))
def attempts(family,questions,maxq=3):
    bins=[{},{}]
    for j,q in enumerate(questions):
        vals=[state(d,q) for d in family]
        if None in vals:continue
        for point in set(y+k for y,s in vals for k in [0,-3]):
            outputs=tuple(s*{0:1,1:-2,2:2,3:-1}.get(y-point,0) for y,s in vals)
            for i in (0,1):
                a,b=outputs[0],outputs[2-i]
                if a==b:continue
                if tuple((a,b)[d[i]] for d in product(range(2),repeat=2))!=outputs:continue
                key=tuple(sorted([abs(a),abs(b)]))+(a*b<0,)
                both=bins[1-i].get(key)
                if both:return i,(q,outputs,point,vals),both
                bins[i][key]=(q,outputs,point,vals)
    return None

def rows(pair1,pair2):
    return [(x,y) for x,y in product(pair1,pair2)]

if __name__=='__main__':
    Q=[q for n in [1,2] for q in product(labels,repeat=n)]
    X=tuple(combinations(labels,2))
    n=0
    for xy in product(X,repeat=2):
        r=attempts(rows(*xy),Q)
        if r:
            if n<2:print(xy,r)
            n+=1
    print('pairs',n)
    n=0
    for a,xy in product(labels,product(X,repeat=2)):
        d=[p+(a,) for p in rows(*xy)]
        r=attempts(d,Q)
        if r:
            if n<2:print(a,xy,r)
            n+=1
    print('with trailer',n)
