"""How early can the offered pulse-only fields inform a static local actuator?"""
from material import val, word, stationary, expected, np, M
from variants import schedule, natural
from autonomous import reference
from itertools import product

sites=list(product(range(4),range(4),range(-30,31)))


def distance(p,q):
    return (sum(min(abs(x-y),4-abs(x-y)) for x,y in zip(p[:2],q[:2]))
            +abs(p[2]-q[2]))


def first(q,active):
    start=min(u for u,p,c in schedule(q))
    cells=[p for u,p,c in schedule(q) if u==start]
    for p in cells:
        # The device gets all local readings from the cut through start-1,
        # not the unknown load. Keys must separate all settings at fixed time.
        for radius in range(25):
            near=[point for point in sites if distance(p,point)<=radius]
            if not near:
                continue
            i,j,w=np.array(near).T
            rows={}
            for r in active:
                h=active[r]
                table=np.concatenate([h[t][:,i,j,w] for t in range(start)],axis=1)
                rows[r]={tuple(v) for v in table}
            if all(not rows[r]&rows[q] for r in active if r!=q):
                print('first',q,p,start,'history radius',radius)
                break
        for r in active:
            if r==q:
                continue
            changed=[]
            for t in range(1,start):
                v=np.any(active[r][t]!=active[q][t],axis=0)
                if not v.any():
                    continue
                loc=[(int(i),int(j),int((w+64)%128-64)) for i,j,w in np.argwhere(v)]
                dist=min(distance(p,z) for z in loc)
                changed.append((dist,t))
            mx=min(changed)
            print(' alternative',r,'nearest differing field',mx,
                  'last before contact',changed[-1])


if __name__=='__main__':
    data={q:reference(stationary(),q,until=52) for q in expected}
    marker=(0,0,-15)
    for q,h in data.items():
        print('setting',q,'trigger',word(val(h[0],marker)),word(val(h[1],marker)),
              'lead less distance',min(t-1-distance(marker,p) for t,p,d in schedule(q)))
        first(q,data)
        v=natural(h,q)
        print('terminal',word(val(h[48],M)),word(val(v[48],M)))
