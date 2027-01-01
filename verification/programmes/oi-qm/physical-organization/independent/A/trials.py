"""Deterministic full-torus small checks. No trace selection. Python standard library."""
from itertools import product
from collections import Counter

D = list(product(range(2), repeat=3))
arms = [(1,0,0),(-1,0,0),(0,1,0),(0,-1,0),(0,0,1),(0,0,-1)]
O, X, Y, Z = (0,0,0), *arms[:3]

class Torus:
    def __init__(self, n=8, q=8, ask=None):
        self.n,self.q = n,q
        self.base = 3 if q==8 else 1
        self.ask = (4 % q if ask is None else ask)
        self.cod = (4,2) if q==8 else (0,1)
        self.nb = [tuple(self.at(o,p) for p in arms) for o in product(range(n), repeat=3)]
    def at(self,o,p=O):
        i,j,k = ((x+y)%self.n for x,y in zip(o,p))
        return (i*self.n+j)*self.n+k
    def blank(self):
        return ([self.base]*self.n**3,[self.base]*self.n**3)
    def change(self,s,changes):
        w = s[0].copy(),s[1].copy()
        for t,p,v in changes:
            i=self.at(p)
            w[t][i]=(w[t][i]+v)%self.q
        return w
    def tick(self,s):
        a,b=s
        if self.q==8:
            c=[((b[i]+b[j]+b[k]+b[l]+b[m]+b[n]+1)//3-t)%8
               for t,(i,j,k,l,m,n) in zip(a,self.nb)]
        else:
            c=[(b[i]+b[j]+b[k]+b[l]+b[m]+b[n]-t)%2
               for t,(i,j,k,l,m,n) in zip(a,self.nb)]
        return b,c
    def run(self,s,d,o=O,data=True,req=True,delay=0):
        x,y,r=d
        dx,dy=(x,y) if data else (0,0)
        a,b=s
        b=b.copy()
        for u,bit in zip((X,Y),(dx,dy)):
            i=self.at(o,u)
            b[i]=(b[i]-bit)%self.q
        a,b=self.tick(self.tick((a,b)))
        if req:
            i=self.at(o,arms[r])
            b[i]=(b[i]+self.ask)%self.q
        for _ in range(1+delay):
            a,b=self.tick((a,b))
        return b[self.at(o)],(a,b)
    def assess(self,s,**kw):
        out=[self.run(s,d,**kw)[0] for d in D]
        hits=[int(v==self.cod[d[d[2]]]) for v,d in zip(out,D)]
        return ''.join(map(str,out)),(sum(hits[::2]),sum(hits[1::2]))
    def repeat(self,s,k,o2=O):
        scores=[0,0]
        for d in D:
            v,u=self.run(s,d)
            for _ in range(k-3):
                u=self.tick(u)
            out,h=self.assess(u,o=o2)
            print('pair',k,''.join(map(str,d)),v,'exact stock restored',int(u==s),'second',out,h)
            scores = [a+b for a,b in zip(scores,h)]
        print('total second /32',scores)
        return scores

def check():
    print('D order',D,'hits /4 in single trial')
    for q,req in ((8,4),(2,0),(2,1)):
        w=Torus(q=q,ask=req)
        flat=w.blank()
        unit=w.change(flat,[(1,Z,1)])
        print('q and request',q,req)
        for p in [None]+arms:
            s=w.change(flat,[(1,p,1)]) if p else flat
            print('marker',p,*w.assess(s))
        print('unit no data',*w.assess(unit,data=False))
        print('unit no request',*w.assess(unit,req=False))
        for e in [-1,1]:
            print('unit delay',e,*w.assess(unit,delay=e))
        for k in [4,8]:
            for name,s in [('unit',unit),('flat',flat)]:
                print(name,k,'reuse')
                w.repeat(s,k)
    w=Torus()
    flat=w.blank()
    unit=w.change(flat,[(1,Z,1)])
    earlier=w.change(flat,[(0,Z,-1)])
    print('one earlier timer',w.tick(earlier)==unit,*w.assess(w.tick(earlier)))
    print('other preparation, two simultaneous defects at -2')
    for p in [O,X,Y,Z,(0,2,0)]:
        s=w.change(earlier,[(1,p,1)])
        print(p,*w.assess(w.tick(s)))
    damage=Counter()
    for p in product(range(-3,4),repeat=3):
        if sum(map(abs,p))>3:
            continue
        for t,v in product([0,1],[-1,1]):
            out,h=w.assess(w.change(unit,[(t,p,v)]))
            print('damage',p,t,v,out,h)
            damage[h]+=1
    tot=sum(damage.values())
    print('damage totals',tot,sorted(damage.items()),'numerators',
          [sum(key[i]*n for key,n in damage.items()) for i in [0,1]],'denominator',4*tot)
    print('uniform request-cut current digits and one previous')
    patterns=Counter()
    for b in product(range(8),repeat=6):
        z=sum(b)
        vals=[(z+5-8*(digit>=4))//3 for digit in b[:2]]
        for c in range(8):
            patterns[((vals[0]-c)%8,(vals[1]-c)%8)]+=1
    print('pair counts',sorted(patterns.items()),'total',sum(patterns.values()))
    print('fresh reserve side 16, spacing 4, center +8')
    v=Torus(n=16)
    both=v.change(v.blank(),[(1,Z,1),(1,(8,1,0),1)])
    print('first provision',*v.assess(both))
    v.repeat(both,4,(8,0,0))

if __name__ == '__main__':
    check()
