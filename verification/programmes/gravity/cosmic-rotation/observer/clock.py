"""Port-only timing. Exhaustive finite certificates and autonomous binary readers."""
from itertools import product
from collections import defaultdict
import numpy as np

S = (0, 1, 2, 4)
B = {1, 4}


def raw(s, t):
    return (8*(t//8+(2, 1, 1, 0)[t%4]-s)+4*((t%8)//4))%48


def check(ok):
    if not ok:
        raise ArithmeticError('clock certificate')


W = {s: ''.join(str(int(raw(s, t) < 24)) for t in range(48)) for s in S}
W[None] = '1'*48
G = {0: 0, 1: 0, 2: 2, 4: 4}
prefix = {W[s][1:18:2]: s for s in S}
signatures = {(W[a][31::2]+W[b][1:18:2]): b
              for a, b in product(S, repeat=2) if G[a] != G[b]}
pilot = {'0' + W[s][1:10:2] for s in S}


def windows():
    # All phase, sector and edge contexts for the finite 18-bit recognizer.
    pairs = list(product([0, 1], S+(None,), S+(None,)))
    n = 0
    for j, a, b in pairs:
        trace = (W[a]+W[b])[j::2]
        for i in range(24):
            match = signatures.get(trace[i:i+18])
            expected = (a in S and b in S and G[a] != G[b] and j == 1 and i == 15)
            check((match is not None) == expected)
            if expected:
                check(match == b)
                n += 1
    check(n == 10 and len(prefix) == 4 and '1'*9 not in prefix)
    # Minimal length for a single substring certifying odd side, offset and
    # new source at physical delay 17 on every required transition.
    for m in (17, 18):
        seen = defaultdict(set)
        for j, a, b in pairs:
            trace = (W[a]+W[b])[j::2]
            for i in range(24):
                seen[trace[i:i+m]].add((j, i, b))
        undecided = []
        for a, b in product(S, repeat=2):
            if G[a] != G[b]:
                key = (W[a]+W[b])[1::2][33-m:33]
                if len(seen[key]) != 1:
                    undecided.append([a, b])
        if m == 17:
            check(undecided == [[1, 2], [4, 0], [4, 1]])
        else:
            check(not undecided)
    seen = defaultdict(list)
    for j, a, b in product([0,1], S, S):
        word = (W[a]+W[b])[j::2]
        for k in range(24):
            seen[word[k:k+4]].append((j,a,b,k))
    check(seen['1001'] == [(1,0,4,22)])
    check(seen['0110'] == [(0,4,2,22)])
    return dict(checked=24*len(pairs), active=n, fail17=3)


def single():
    both = {}
    first = {}
    shoot = {}
    for s in S:
        k = W[s].index('0')
        both[s] = W[s][k+2]+W[s][k+8]
        check((both[s][0] == both[s][1]) == (s in B))
        first[s] = [W[s][j::2].lstrip('1')[:5] for j in (0, 1)]
        shoot[s] = int(any(y in {'01011','00000'} for y in first[s]))
        check(W[s][::2].lstrip('1')[:6] not in pilot)
        check((W[s][1] != W[s][3]) == (s in B))
    check(len(set(both.values())) == 4)
    check([shoot[s] for s in S] == [0,1,1,1])
    check(W[0].lstrip('1')[:8] == W[1].lstrip('1')[:8])
    for s, t in product([0,1], range(24)):
        check(raw(s+1, 2*t) == raw(s, 2*t+1))
    # Outgoing neighbour can already distinguish two equal first clicks.
    deltas = {((x+1+16)//3-(x+1+8)//3)%48 for x in range(5*47+1)}
    check(deltas == {2,3})
    return dict(all_tick=[both[s] for s in S], five=[first[s] for s in S],
                positive_B=[shoot[s] for s in S], same_click_deltas=sorted(deltas))


class Sector:
    """One update every two ticks. No absolute phase or timestamp input."""
    def __init__(self, marked):
        self.marked = marked
        self.reset()

    def reset(self):
        self.state = 'idle' if self.marked else 'seek'
        self.buf = ''
        self.ones = 0
        self.skip = 0

    def step(self, bit):
        if self.state in ('idle', 'seek') and not self.buf and bit == '1':
            return None
        self.ones = self.ones+1 if bit == '1' else 0
        if self.ones == 18:
            self.reset()
            return None
        if self.state == 'silent':
            return None
        if self.state == 'idle':
            if bit == '0':
                self.buf, self.state = bit, 'start'
            return None
        if self.state == 'start':
            self.buf += bit
            if len(self.buf) == 6:
                if self.buf in pilot:
                    self.buf, self.state = self.buf[1:], 'read'
                else:
                    self.buf, self.state = '', 'silent'
            return None
        if self.state == 'wait':
            self.skip -= 1
            if not self.skip:
                self.state = 'read'
            return None
        self.buf = (self.buf+bit)[-18:]
        if self.state == 'seek':
            if self.buf not in signatures:
                return None
            index = signatures[self.buf]
        else:
            if len(self.buf) < 9:
                return None
            if self.buf == '1'*9:
                self.reset()
                return None
            index = prefix[self.buf]
        self.buf, self.state, self.skip = '', 'wait', 15
        self.ones = 0
        return index


def machine():
    # The two copies are identical and never communicate.
    count = 0
    check(max(len(run) for a, b in product(S, repeat=2) for j in [0, 1]
              for run in (W[a]+W[b])[j::2].split('0')) == 16)
    for marked, parity in product([False,True],range(2)):
        observers = [Sector(marked), Sector(marked)]
        for seq in product(S, repeat=4):
            line = '1'*(48+parity) + '0'*marked
            start = len(line)
            line += ''.join(W[s] for s in seq)+'1'*48
            found = []
            for t, bit in enumerate(line):
                answer = observers[t%2].step(bit)
                if answer is not None:
                    found.append((t-start, answer))
            first = 0 if marked else next((i for i in range(1,len(seq))
                                          if G[seq[i-1]] != G[seq[i]]), len(seq))
            check(found == [(48*i+17,seq[i]) for i in range(first,len(seq))])
            check(all(vars(x) == vars(Sector(marked)) for x in observers))
            count += 1
    return count


def trains():
    # Exact layer reduction of the rounded rule, two separated trains.
    labels = np.array(list(product(S,repeat=3)))
    x = np.arange(-240,240)[None,:]
    n = 144
    def seed(t, marked):
        u, v = t-x, t+x
        src = (-u-8*labels[:,(u[0]//48)%3])*((0 <= u) & (u < n))
        ref = (2*v-v%4+8*np.array([2,1,1,0])[v%4])*((0 <= v) & (v < n))
        return (src+ref+24*marked*(u == -1))%48
    a,b = (np.stack([seed(t,False),seed(t,True)]) for t in (-3,-2))
    for t in range(-1,n):
        a,b = b,(np.roll(b,1,-1)+np.roll(b,-1,-1)-a)%48
        if t == -1:
            check(np.all(b[0,:,240] == 0) and np.all(b[1,:,240] == 24))
        else:
            check(np.all(b[:,:,240] == raw(labels[:,t//48],t%48)))
            if 24 <= t < n-24:
                check(np.array_equal(b[0,:,264],b[1,:,264]))
    return len(labels)*n*2


def run():
    return dict(single=single(), windows=windows(), reader_runs=machine(),
                raw_comparisons=trains())


if __name__ == '__main__':
    import json
    print(json.dumps(run(),sort_keys=True))
