"""Independent B replay in coordinates fixed to each moving lane.

An expression is a bit mask. Bit 0 is the constant and other bits denote
independent formal unknowns. Brute force only the bits that control routing.
For a transverse S outside the specified rigid rows, even a completely
arbitrary output p is allowed. Its charge never returns.
"""
from itertools import product

def bits(n):
    return product((0, 1), repeat=n)

class Rig:
    def __init__(self, sites, reader, shifts):
        self.sites = sites
        self.reader = reader
        self.shifts = shifts
        self.cells = {}
        self.train = {}
        self.supply = set()
        self.serial = 0
        self.used = set()

    def free(self):
        self.serial += 1
        return 1 << self.serial

    def place(self, lane, start, name, q, p=None):
        assert (lane,start) not in self.cells
        self.cells[lane,start] = [name,q,self.free() if p is None else p]

    def load(self, start, code):
        for k, op in enumerate(code):
            if op:
                assert start+k not in self.train
                self.train[start+k] = op

    def touch(self, x, t, op):
        def key(lane):
            return (lane, x + (t if lane=='W' else -t if lane in 'BU' else 0))
        if op[0]=='S':
            _, source, action, b, c = op
            body = self.cells.get(key(source))
            if body is None or (x,t) not in self.supply:
                return op
            q = body[1]
            assert q in (0,1) and (x,t) not in self.used
            self.used.add((x,t))
            if (q,c) in self.shifts:
                body[2] ^= self.shifts[q,c]
            else:
                body[2] = self.free()
            if q^c == b:
                self.touch(x,t,action)
            return ('S',source,action,b,q^c)
        i = key(op[1])
        if op[0]=='H':
            if i in self.cells:
                w = self.cells[i]
                w[1],w[2] = w[2],w[1]
        else:
            j = key(op[2])
            if op[0]=='X':
                a,b = self.cells.pop(i,None),self.cells.pop(j,None)
                if a is not None:
                    self.cells[j] = a
                if b is not None:
                    self.cells[i] = b
            elif i in self.cells and j in self.cells:
                assert op[0]=='C'
                a,b = self.cells[i],self.cells[j]
                a[2] ^= b[2]
                b[1] ^= a[1]
        return op

    def run(self, first, last):
        for tick in range(first,last+1):
            self.touch(self.reader,tick,'CWB')
            for site in self.sites:
                offset = tick-site
                if offset in self.train:
                    self.train[offset] = self.touch(site,tick,self.train[offset])
        return self.cells

def calibration(c,d,k,inputs):
    z = Rig((-1,0),-2,{(d,c):k})
    z.load(-1,['XTW'])
    z.place('W',-3,'clear',0)
    fallback = z.free()
    z.place('W',-1,'initial',d,fallback)
    expected = {}
    for n, (v,w,h) in enumerate((inputs[:3],inputs[3:])):
        base = n*27
        a = z.free()
        for j,b in enumerate((v,w)):
            t = base+9*j
            z.load(t,['XMW','HM',('S','M','XAW',c^d,c),('S','A','XMT',1,0),
                      None,'XMW','XAW',None,('S','W','XTM',1,0)])
            z.place('W',t,t,k,b)
            for i in (2,3):
                z.place('W',t+i,t+i,1)
            z.supply.update(((0,t+2),(0,t+3),(-1,t+7)))
        t = base+18
        z.load(t,['XMW','HM','CMT','HM','XMW','CTW',None,None,'XTW'])
        z.place('W',t,t,a,h)
        good = int(d in (v,w))
        expected['W',t+4] = [t,a if good else a^fallback,h]
        for i,y in ((3,good),(5,h)):
            z.place('W',t+i,t+i,d if i==5 else 0)
            z.place('B',-4-t-i,('read',t+i),0)
            expected['W',t+i] = [t+i,y]
            expected['B',-4-t-i] = [('read',t+i),y]
        fallback = z.free()
        z.place('W',t+6,t+6,0)
        z.place('W',t+8,t+8,d,fallback)
    out = z.run(-3,55)
    for port, val in expected.items():
        assert out[port][:len(val)] == val
    assert out['T',0][1:] == [d,fallback] and out['T',-1][1]==0
    assert not any((lane,x) in out for lane in 'AM' for x in (-1,0))

def perfect(c,k,l,inputs):
    z = Rig((0,1),-2,{(0,c):k,(1,c):l})
    z.place('M',0,'meter',0)
    z.place('A',0,'donor',k^l)
    z.place('A',1,'other',1)
    expected = {}
    for n,h in enumerate(inputs):
        a = z.free()
        t = 14*n
        z.load(t,['XTU',('S','A','XTW',1,0),'HT','CTM','HT',('S','A','XMW',1,0),
                  ('S','M','CAT',1^c,c),'CTW','CBT','HT','CTM','HT',
                  'XTW',('S','A','XMW',1,0)])
        z.place('U',-t,('specimen',n),a,h)
        z.place('B',-8-t,('bias',n),k)
        z.place('B',-13-t,('read',n),0)
        for i in (3,7,9):
            z.place('W',t+i,t+i,0)
        z.supply.add((0,t+6))
        z.supply.update((1,t+i) for i in (2,6,7,14))
        expected['W',t+12] = [('specimen',n),a,h]
        expected['B',-13-t] = [('read',n),h]
        expected['W',t+9] = [t+9,h]
    out = z.run(0,14*len(inputs)+2)
    for port, val in expected.items():
        assert out[port][:len(val)]==val
    assert out['M',0][:2]==['meter',0] and out['A',0][:2]==['donor',k^l]
    assert out['A',1][:2]==['other',1]
    assert not any(p in out for p in (('T',0),('T',1),('M',1)))
    assert z.used == z.supply

def capture(c,d,k,h,inputs):
    trials = [4+24*j for j in range(len(inputs))]
    z = Rig([y for x in trials for y in (x,x+12)],-1,{(d,c):k})
    a = z.free()
    z.place('U',0,'specimen',a,h)
    z.load(-3,['HM',('S','A','XMW',0,0),('S','M','XAW',c^d,c),('S','A','XTU',1,0),
               'HT','CTM','HT','CMW','XMW','CMA','CTA','CMT','CTA','CMT','CAW','XTW'])
    for x,v in zip(trials,inputs):
        z.place('M',x,('trial',x),k,v)
        y = x+12
        z.place('A',y,('reset',y),0)
        for t,b in ((2*x-1,1),(2*x+4,d),(2*x+5,1),(2*x+11,0),(2*y-2,1^d)):
            z.place('W',t,t,b)
        for t in (2*x+4,2*x+11):
            z.place('B',-t-2,('read',t),0)
        z.supply.update(((x,x-1),(x,x),(y,y-2),(y,y-1)))
    out = z.run(0,2*trials[-1]+15)
    winner = None if d not in inputs else trials[inputs.index(d)]
    for x in trials:
        answer = 2*x+4
        flag = 2*x+11
        assert out['W',flag][1] == int(x==winner)
        for t in (answer,flag):
            assert out['B',-t-2][:2] == [('read',t),out['W',t][1]]
        if x==winner:
            assert out['W',answer][1]==h
            assert out['W',flag+1] == ['specimen',a,h]
        else:
            assert ('W',flag+1) not in out
    if winner is None:
        assert out['U',0] == ['specimen',a,h]
    else:
        assert ('U',0) not in out
    return winner

if __name__=='__main__':
    assert __debug__
    results = {}
    for p in bits(3):
        for row in bits(6):
            calibration(*p,row)
            x = capture(*p,row[0],row[1:])
            results[x] = results.get(x,0)+1
        for row in bits(4):
            perfect(*p,row)
    print('Two successive N=2 calibrations, initial installation and later reads:',8*64)
    print('Four successive deterministic blocks with later reads:',8*16)
    print('Five trial stations by first capture position or miss:',results)
    print('All other hidden work inputs formal, unrequired transverse p outputs arbitrary.')
