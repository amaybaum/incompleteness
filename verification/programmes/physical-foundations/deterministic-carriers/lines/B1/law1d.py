"""A 1D deterministic toy law, radius 1, NOT reversible (used carriers and messages vanish). Accessible carriers move 1 cell in 3 ticks, hidden messages and
hidden noise 1 cell per tick. NOT claimed natural: it is the smallest world that shows S>2 inside the fast cone."""
from fractions import Fraction as Fr
import itertools
def step(cells, used_mark, rule):
    n=len(cells); C=[dict(c) for c in cells]
    for c in C:                                   # contacts inside one cell
        S=c['S']
        if S and S[0]=='S':
            if S[1]>0: c['S']=('S',S[1]-1)
            elif c['N'] is not None:              # source: both halves copy the hidden digit
                c['R']=(c['N'],0,0); c['L']=(c['N'],0,0); c['S']=None
                if used_mark: c['N']=None
        for car in 'RL':                          # message meets carrier: absorbed if labels agree
            for m in ('MR','ML'):
                if c[car] and c[m] and c[car][0][1]==c[m][1]:
                    s,t,ph=c[car]; c[car]=(s,t^c[m][0],ph); c[m]=None
        S=c['S']
        if S and S[0]=='Q':
            for car in 'RL':
                if c[car] and c['S'][0]=='Q':
                    s,t,ph=c[car]; y=S[1]; c['S']=('r',rule(s,t,y)); c[car]=None
                    c['ML' if car=='R' else 'MR']=(y,s[1])     # message goes back towards the partner
    D=[dict(R=None,L=None,MR=None,ML=None,N=None,S=c['S']) for c in C]
    for i,c in enumerate(C):                      # movement
        if i+1<n: D[i+1]['MR']=c['MR']; D[i+1]['N']=c['N']
        if i>0: D[i-1]['ML']=c['ML']
        for car,d in (('R',1),('L',-1)):
            if c[car]:
                s,t,ph=c[car]
                if ph<2: D[i][car]=(s,t,ph+1)
                elif 0<=i+d<n: D[i+d][car]=(s,t,0)
    return D
def run(n,static,noise,T,used_mark=True,rule=lambda s,t,y:s[0]^(t&y)):
    cells=[dict(R=None,L=None,MR=None,ML=None,N=noise.get(i),S=static.get(i)) for i in range(n)]
    for _ in range(T): cells=step(cells,used_mark,rule)
    return {i:c['S'][1] for i,c in enumerate(cells) if c['S'] and c['S'][0]=='r'}
