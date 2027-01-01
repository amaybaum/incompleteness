"""Late terminal parity test versus the fixed-deadline OR test."""
from itertools import product
from collide import D,branch
from raw import Grid,D as choices,short_action

def inward():
    for x,y in D:
        row=dict(branch(x,y,stop=46))
        assert 46 in row
        mx=max(3*abs(w)-t for t,p in row.items() for w in p)
        assert mx==16
        assert row[42].get(0,0)==(x^y)
        print('inward',x,y,'max support excess',mx,'raw at 42',3+row[42].get(0,0))
    g=Grid(n=256)
    hits=0
    for d,(x,y) in product(choices,D):
        a,b=g.blank(),g.blank()
        for t in range(-4,48+43):
            c=g.step(a,b)
            if t<44:cmd=short_action(d,t)
            elif t==48:cmd=[(-4,1),(-2,-1),(2,-1),(4,1)]
            else:cmd=short_action((x,y,0),t-48)
            for w,v in cmd:g.stripe(c,w,v)
            a,b=b,c
        hits+=g.get(b,0,0,0)==3+(x^y)
    assert hits==32
    print('inward after all one-shot prefixes',hits,'of 32')

if __name__=='__main__':inward()
