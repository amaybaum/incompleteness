# The self-running world: ring of places, velocities +1/-1, kinds fixed at the start; no clock and no outside schedule.
from law import W
class World:
    def __init__(w, L): w.L = L; w.c = []; w.q = []; w.time = 0; w.cut = False; w.log = []
    def cell(w, kind, pos, v, lab=0, mask=0, u=1, t=0, listen=0):
        w.c.append(dict(kind=kind, pos=pos % w.L, v=v, lab=lab, mask=mask, u=u, t=t, m=0, listen=listen, i=-1)); return len(w.c) - 1
    def start(w, sign=True):
        k = 0
        for c in w.c:
            if c['kind'] in 'HRSNC': c['i'] = k; k += 1
        w.g = W(k); w.g.sign = sign
    def x(w, a): return w.g.x[w.c[a]['i']]
    def touch(w, r, l):
        A, B = w.c[r], w.c[l]; g = w.g
        for e, h in ((A, B), (B, A)):
            K = e['kind']; H = h['kind']
            if H in 'RS' and e['mask'] >> h['lab'] & 1:
                if K == 'T' and e['u']: e['t'], e['m'] = g.turn(h['i'], e['t'], e['m'])
                elif K == 'P': g.shift(h['i'])
                elif K == 'N': g.add(h['i'], e['i'])          # note copies
                elif K == 'H': g.add(e['i'], h['i'])          # note kicks (acts on the half)
            if K == 'S' and H == 'R' and e['lab'] == h['lab']: g.add(e['i'], h['i'])
            if K == 'C' and H == 'N' and e['mask'] >> h['lab'] & 1: g.add(h['i'], e['i'])   # carrier copies a note
            if K == 'T' and H == 'C' and e['listen'] and e['listen'] == h['lab']: e['u'] ^= g.x[h['i']]
    def step(w):
        for c in w.c: c['pos'] = (c['pos'] + c['v']) % w.L
        at = {}
        for i, c in enumerate(w.c): at.setdefault(c['pos'], ([], []))[c['v'] < 0].append(i)
        for p in sorted(at):
            for r in at[p][0]:
                for l in at[p][1]: w.touch(r, l)
        w.time += 1
        if w.cut and w.time == w.cut:                          # control: links between the two sides removed
            g = w.g
            for a in w.c:
                for b in w.c:
                    if a['i'] > b['i'] >= 0 and a['v'] != b['v'] and g.N[a['i']] >> b['i'] & 1: g.tog(a['i'], b['i'])
