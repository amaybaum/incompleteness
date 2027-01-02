"""Independent open-ended axial lattice and downstream intervention checks."""
from itertools import product
import numpy as np

B = range(2)
PAIRS = tuple(product(B, repeat=2))
WORD = tuple(product(B, repeat=3))
# No prefix, each one-word prefix, then three longer prefixes (earliest first).
HIST = [()] + [(a,) for a in WORD] + [tuple(WORD[i] for i in path) for path in
                                     [(5,0), (3,7), (0,3,1)]]
O = (0,0,0)
K = (1,3,-3)
DIR = [(1,0,0),(-1,0,0),(0,1,0),(0,-1,0),(0,0,1),(0,0,-1)]


def step(old, now):
    # Layout is w,i,j,trial. Beyond the two axial ends is quiet material.
    s = np.roll(now, 1, 1) + np.roll(now, -1, 1)
    s += np.roll(now, 1, 2) + np.roll(now, -1, 2)
    s[:-1] += now[1:]
    s[1:] += now[:-1]
    s[0] += 3
    s[-1] += 3
    return ((s+1)//3 - old) % 8


def idx(field, loc):
    i,j,w = loc
    return (len(field)//2+w, i%field.shape[1], j%field.shape[2])


def get(field, loc):
    return field[idx(field, loc)]


def digits(row):
    return ''.join(str(int(x)) for x in row)


def block(field, loc):
    v = get(field, loc).reshape(-1,4)
    assert np.all(v == v[0]), loc
    return digits(v[0])


def launch(kind, q=0, histories=((),), size=4, repeat_defect=True, stop=43):
    spares = PAIRS if kind in ("A","W") else [(0,0)]
    rows = list(product(histories, spares, PAIRS))
    events = {}

    def add(t, i, j, w, a, replicate=True):
        for di,dj in product(range(0,size if replicate else 4,4),repeat=2):
            events.setdefault(t, []).append(((i%4+di,j%4+dj,w),a))

    def station(t, center, plane, x, y, r, enable=1):
        for j in range(4):
            sign = 1 if j%2 == 0 else -1
            amp = sign*enable
            for w,val in [(center-3,x),(center+3,y)]:
                add(t-3,plane-j,j,w,amp*(1-val))
                for offset in [-1,+1]:
                    add(t-4,plane-j,j,w+offset,amp)
                    if r is not None:
                        add(t,plane-j,j,w+offset,amp*(2*r-1)*offset)

    for k in range(1, max(map(len,histories))+1):
        prev = np.asarray([h[-k] if k <= len(h) else (0,0,0) for h,_,_ in rows], dtype=np.int16)
        has = np.asarray([k <= len(h) for h,_,_ in rows],dtype=np.int16)
        station(-48*k,0,0,*prev.T,enable=has)
    p,s = np.asarray([z for _,z,_ in rows],dtype=np.int16).T
    x,y = np.asarray([z for _,_,z in rows],dtype=np.int16).T
    station(0,0,0,x,y,None if kind == "W" else q)
    if kind in ("central","both"):
        station(-48,24,2,0,0,1)
        station(-48,-24,2,0,0,0)
        add(-54,2,0,0,-1)
    if kind in ("K","both"):
        add(-6,2,2,0,-1,replicate=repeat_defect)
    if kind == "W":
        station(-46,-20,2,p,0,0)
        station(-46, 20,2,1,s,1)
        add(-8,1,3,0,1)
        add(-7,1,2,0,-1)
    if kind == "A":
        station(-48, 30,2,0,p,1)
        station(-48,-30,2,s,0,0)
        for w in (-6,6):
            add(-54,2,0,w,1)
    radius = 78 if len(histories)>1 else 51
    old = now = np.full((2*radius+1,size,size,len(rows)),3,dtype=np.int16)
    trace = {}
    for tick in range(min(events), stop+1):
        new = step(old, now)
        for loc,delta in events.get(tick, ()):
            new[idx(new, loc)] += delta
            new[idx(new, loc)] %= 8
        assert (new[[0,1,-2,-1]] == 3).all()
        old,now = now,new
        if tick >= 3:
            trace[tick] = new
    return trace


def screen_ordinary():
    for q in B:
        run = launch("O",q)
        both = three = 0
        for pos in product(range(4),range(4),range(-8,9)):
            allowed = set(digits(get(run[t],pos)) for t in range(4,44))
            if not ({"4433","3344"} & allowed and {"4343","3434"} & allowed):
                continue
            both += 1
            for row in allowed:
                if set(row) <= set("34") and sum(a == b for a,b in zip(row,"4334")) != 2:
                    three += 1
                    break
        print("ordinary request", q, "two coordinates / triple", both, three)
        assert (both,three) == (10,0)
        assert [block(run[t],(0,0,6-12*q)) for t in (4,22)] == (
            ["4343","4433"] if not q else ["4433","4343"])


def getK(run):
    return [block(run[t],loc) for t,loc in [(4,O),(4,(0,0,6)),(29,K),(33,K),(41,K)]]


def tables():
    run = launch("K",histories=HIST)
    target = ["4433","4343","3434","4334","4433"]
    assert getK(run) == target
    print("K", len(HIST)*4, "trials", getK(run))
    run = launch("W", histories=HIST, stop=16)
    tables = [block(run[t],O) for t in (4,6,10,12,16)]
    print("W", len(HIST)*16, "trials", tables)
    assert tables == ["4433","3232","4232","6453","6442"]
    assert [block(run[t],(0,1,-1)) for t in (4,8,16)] == ["4433","4344","4343"]
    for name,pos,deadlines in [("K",K,(29,33,41)),("W",O,(4,6,10))]:
        run = launch(name)
        offsets = [block(run[t+j],pos) for t in deadlines for j in (-1,1)]
        assert offsets == ["3333"]*6
        print(name, "one tick early and late", offsets)
    for name in ("K","central","both"):
        run = launch(name,histories=HIST[1:9])
        echo = [block(run[t],(0,0,w)) for t,w in [(22,6),(42,0),(43,-1),(43,1)]]
        print("combined installation", name, "first and K tables", getK(run), "A tables", echo)
        assert (getK(run) == target) == (name == "K")
        assert (echo == ["4433","4321","4422","1212"]) == (name == "central")
    for repeat in [True,False]:
        run = launch("K",size=8,repeat_defect=repeat)
        print("8x8, four ordinary launch copies, defects", 4 if repeat else 1, getK(run))
        assert (getK(run) == target) == repeat


def groups(table):
    # Each entry has axes [alphabet, contexts, coordinates]. Find overlaps
    # through transitive closure of all hypothetical replacement tests.
    supports = [{tuple(z) for z in row} for row in table]
    separated = []
    for j,v in enumerate(supports):
        pool = {j}
        reach = set(v)
        for _ in supports:
            for i,w in enumerate(supports):
                if w & reach:
                    pool.add(i)
                    reach |= w
        separated.append(min(pool))
    return digits(separated)


def interventions(run, loc, tick, name, horizon=4):
    src = get(run[tick],loc)
    codes = sorted(set(src))
    m,n = len(codes), len(src)
    old = np.tile(run[tick-1], (1,1,1,m))
    now = np.tile(run[tick], (1,1,1,m))
    now[idx(now,loc)] = np.repeat(codes,n)
    address = [(loc[0]+i,loc[1]+j,loc[2]+w) for i,j,w in DIR]
    later = []
    sampled = {}
    for k in range(1,horizon+1):
        old,now = now,step(old,now)
        assert (now[[0,1,-2,-1]] == 3).all()
        natural = np.arange(n)+n*np.searchsorted(codes,src)
        assert (now[...,natural] == run[tick+k]).all()
        if k % 2:
            pack = np.stack([get(now,a).reshape(m,n) for a in address],axis=2)
            sampled[k] = pack
        if k == 1:
            chars = {mask:groups(pack[:,:,[r for r in range(6) if mask & (1<<r)]])
                     for mask in range(1,64)}
            singles = [chars[1<<j] for j in range(6)]
            interesting = [b for b,w in chars.items() if len(set(w))>1]
            complete = [b for b,w in chars.items() if len(set(w))==m]
            print(name,tick,"codes",digits(codes),"single / any / full",
                  sum(len(set(u))>1 for u in singles),len(interesting),len(complete))
            if name == "W" or name.startswith("A"):
                assert singles == ["0"*m]*6
            if name.startswith("A") or (name == "W" and tick == 12):
                assert np.all(pack.max(axis=0)>pack.min(axis=0))
            if name.startswith("A"):
                assert not interesting
            if name == "W" and tick == 12:
                assert chars[7] == "0022" and not complete
                assert min(b.bit_count() for b in interesting) == 3
            if name == "W" and tick == 16:
                assert chars[27] == "012"
            if name == "K":
                effects = (pack[0] != pack[1]).sum(axis=1)
                print("  changed neighbours on flipping K", effects.tolist())
                assert effects[2] == 0
                assert not interesting
            if name == "K" and tick == 33:
                assert digits(pack[1-np.searchsorted(codes,src),np.arange(n),4]) == "3633"
                assert block(run[tick+1],address[4]) == "4534"
        if 1 < k <= 4:
            for i,j,w in product(range(4),range(4),range(-k,k+1)):
                dst = (i,j,w+loc[2])
                if loc == dst:
                    continue
                classes = groups(get(now,dst).reshape(m,n,1))
                if len(set(classes))>1:
                    later.append((k,dst,classes))
    print("  outside the source, single sites, delays 2 through 4", len(later), later[:4])
    if name == "W" and tick == 12:
        timed = np.concatenate([sampled[1][:,:,:3],sampled[3][:,:,:1]],axis=2)
        assert groups(timed) == "0123"
        print("  W at (+i,-i,+j) on 13, (+i) on 15", groups(timed))
    if name.startswith("A"):
        return np.stack([sampled[t][:,:,j] for t,j in
                         [(1,0),(3,0),(3,4),(3,5),(5,0)]],axis=2)


def uses():
    run = launch("W",stop=20)
    assert block(run[11],(3,0,0)) == "5342"
    assert block(run[17],(0,0,1)) == "7543"
    for tick in (4,6,10,12,16):
        interventions(run,O,tick,"W")
    ab = [interventions(launch("A",q,stop=37),O,32,"A"+str(q),5) for q in B]
    timed = np.concatenate(ab,axis=1)
    assert groups(timed) == "0123"
    print("A both requests together at (+i) on 33, (+i,+w,-w) on 35, (+i) on 37", groups(timed))
    run = launch("K",stop=45)
    for tick in (29,33,41):
        interventions(run,K,tick,"K")


if __name__ == "__main__":
    assert __debug__
    screen_ordinary()
    tables()
    uses()
