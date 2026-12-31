"""Physical square clock test. Use actual socket order and a later material read.
The rest of the surface is inactive. The one selected pulse at each vertex
is initialized at the negative height of its crossing and advanced to the
surface. All other pulses meet closed shutters and undeployed receivers.
"""
from itertools import product
from collections import Counter

assert __debug__

# Vertices SW,SE,NE,NW. Row = E,N,W,S at the corresponding vertex.
ports = [(0,3,None,None), (None,1,0,None),
         (None,None,2,1), (2,None,None,3)]


def contact(i,j):
    j[0] ^= i[0]
    i[1] ^= j[1]


def run(row, mask=15, gaps=(1,1,1), delay=1, phase=True, deploy=True, deploy_early=False):
    a,h,x,y,z,v,b,*s = row
    edges = [[a,h],[0,x],[0,y],[0,z]]
    mark, other = [0,v], [0,b]
    crossing_time = delay+4
    pulse = [[1,bit] for bit in s]
    track = [1 ^ ((crossing_time%2) if phase else 0)]*4
    for t in range(crossing_time+6):
        if t < crossing_time:
            for i in range(4):
                track[i] ^= pulse[i][0]
        if t in [delay, crossing_time+4]:
            edges[0].reverse()
        if delay < t < crossing_time or crossing_time < t < crossing_time+4:
            index = 3-abs(crossing_time-t)
            contact(edges[index],edges[index+1])
        if t == crossing_time:
            for j in range(4):
                for i in range(4):
                    edge = ports[i][j]
                    if edge is not None and (mask>>edge)&1:
                        contact(edges[edge],pulse[i])
                if j<3:
                    for i in range(4):
                        track[i] ^= (gaps[j]%2)*pulse[i][0]
                    if j == 0 and deploy_early and track[0]:
                        # Counterfactual, changes s before the second open contact.
                        contact(pulse[0],mark)
            if deploy and track[0]:
                contact(pulse[0],mark)
        if t == crossing_time+5:
            contact(mark,other)
    assert other[0]==mark[0] and edges[0][1]==h and not any(e[0] for e in edges[1:])
    if mask == 15 and gaps == (1,1,1) and phase and deploy and not deploy_early:
        assert edges == [[a,h],[0,x^s[0]^s[1]],[0,y^s[0]^s[2]],[0,z^s[0]^s[3]]]
        assert mark==[h,v^b] and pulse[0] == [1,s[0]^(h&v)]
    return int(edges[0]==[a,h]), int(other[0]==h)


if __name__=='__main__':
    for label,kw in [
            ('all shutters, 1 idle', {}),
            ('all shutters, 0 idle', {'delay':0}),
            ('odd delay, no phase correction', {'phase':False}),
            ('cut edge opposite detector', {'mask':13}),
            ('cut edge at detector', {'mask':14}),
            ('all gaps two', {'gaps':(2,2,2)}),
            ('receiver off', {'deploy':False}),
            ('changed law, detector before second contact', {'deploy':False, 'deploy_early':True})]:
        counts = Counter(run(row,**kw) for row in product((0,1),repeat=11))
        print(label,'(restored,correct later q)',sorted(counts.items()))
