from probe import *

def traces(k,clamp=False,reset=0):
    for a,b in PAIRS:
        e=defaultdict(list)
        install(e,k,a,b)
        r=run(e,22)
        for g in (0,1):
            cut=r[22].copy()
            cut[p(2)]=g
            h={21:r[21],22:cut}
            for t in range(23,35):
                h[t]=step(h[t-2],h[t-1],e[t])
                if clamp and t%2==1:
                    h[t][p(1)]=0
                if reset and t>=reset:
                    h[t][p(2)]=0
            yield (g,h)

def decode(options):
    tab={}
    for g,h in options:
        for t in range(23,35):
            for z in range(-4,9):
                tab.setdefault((t,z),[set(),set()])[g].add(h[t].get(p(z),0)+3)
    return {key:v for key,v in tab.items() if not v[0]&v[1]}

def try_actions():
    for clamp in (False,True):
        for k in range(3):
            print(clamp,k,decode(traces(k,clamp)))
        print('all',decode(row for k in range(3) for row in traces(k,clamp)))
if __name__=='__main__':
    try_actions()
