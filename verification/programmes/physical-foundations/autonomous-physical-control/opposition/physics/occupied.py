"""A's fully occupied installation. Bit slices represent 8192 parallel runs.
Represent identities by ten bit planes. Data co-move in x, but every z, rail,
channel and velocity slot is present. Each program particle's bits are inert.
"""
assert __debug__
N = 1 << 13
ones = (1 << N)-1
v = [sum(1 << k for k in range(N) if k >> j & 1) for j in range(13)]
names = 'TBEL'
word = 'H TE ET TB ET TE LB ET TB ET H LB'.split()


def cell(q, p, i):
    assert 0 <= i < 1024
    return (q, p) + tuple(ones if i >> b & 1 else 0 for b in range(10))


def where_equal(a, b):
    mask = ones
    for x,y in zip(a,b):
        mask &= ~(x^y)
    return mask


def measure(m, k, use, phase=0, bad=False, late=None):
    # Trial 0 spans a and the twelve relevant p's. Extra jobs and background
    # hidden inputs are selected correlated patterns, with all slots occupied.
    assert m%2 == 0 and m >= max(4*k,16+2*use)
    board = {}
    for speed in (0,1):
        for y in (0,1):
            for ch in names:
                for z in range(m):
                    i = len(board)
                    layer = (speed, y, ch, z)
                    q = ones if layer == (0,1,'T',0) else 0
                    p = v[5 + 4*y + names.index(ch)] if speed == z == 0 else v[(7*i+1)%13]
                    board[layer] = cell(q, p, i)
    if bad:
        pos = (1,1,bad,(-names.index(bad))%m)
        old = board[pos]
        board[pos] = (ones, *old[1:])
    jobs = []
    for j in range(k):
        a,h,r,e,l = [v[(x+3*j)%13] for x in range(5)]
        jobs.append((a,h,r,e,l))
        for i,(ch,q,p) in enumerate(zip(names,[a,0,ones,0],[h,r,e,l])):
            loc = (1,0,ch,(-4*j-i)%m)
            board[loc] = q,p,*board[loc][2:]
    entry = board.copy()
    end = k*(m+4)
    # Physical front species loaded into slots in (x,z) at the starting cut.
    plan = (['>T','>B','>E','>L'] + word + (['BL','BE'] if use else []) +
            ['BE']*(m-16-2*use) + ['>T','>B','>E','>L'])*k
    if late is not None:
        delay = (1-4*(k-late))%m
        plan += ['BE']*delay + ['>B','BL']
    tapes = {(x,(-4-x+phase)%m):op for x,op in enumerate(plan,-4)}
    score = None
    for step in range(len(plan)):
        x = step-4
        for z in range(m):
            for y in (0,1):
                op = 'BE' if y else tapes.get((x,(z-step)%m),'BE')
                if op == 'H':
                    t = 0,y,'T',z
                    a,b,*tag = board[t]
                    board[t] = b,a,*tag
                elif op.startswith('>'):
                    i,j = (0,y,op[1],z),(1,y,op[1],z)
                    board[i],board[j] = board[j],board[i]
                else:
                    i,j = (0,y,op[0],z),(0,y,op[1],z)
                    a,b,*left = board[i]
                    c,d,*right = board[j]
                    board[i],board[j] = (a,b^d,*left),(a^c,d,*right)
            for speed in (0,1):
                for ch in names:
                    i,j = (speed,0,ch,z),(speed,1,ch,z)
                    a,b = board[i],board[j]
                    cross = a[0] & b[0]
                    if cross:
                        delta = tuple((l^r)&cross for l,r in zip(a,b))
                        board[i] = tuple(l^d for l,d in zip(a,delta))
                        board[j] = tuple(r^d for r,d in zip(b,delta))
        board = {(s,y,ch,(z+s)%m): part for (s,y,ch,z),part in board.items()}
        elapsed = step+1
        if elapsed%(m+4) == 0 and elapsed <= end:
            done = elapsed//(m+4)
            expected = {(s,y,ch,(z+elapsed*s)%m):part for (s,y,ch,z),part in entry.items()}
            score = ones
            for j,(a,h,r,e,l) in enumerate(jobs[:done]):
                g = e^(h&r)
                final = [(a,h),(h,r^l^g),(ones^h,g),(h,l)] if use else [(a,h),(h,r),(ones,g),(0,l)]
                for i,(ch,(q,p)) in enumerate(zip(names,final)):
                    loc = (1,0,ch,(4*(done-j)-i)%m)
                    expected[loc] = q,p,*expected[loc][2:]
                    if i == 0:
                        score &= where_equal(board[loc],expected[loc])
                    if i == 1:
                        score &= where_equal(board[loc][:1]+board[loc][2:],expected[loc][:1]+expected[loc][2:])
            if not (phase or bad):
                assert board == expected
    if late is not None:
        stored = board[0,0,'B',0]
        assert stored[2:] == entry[1,0,'B',(-4*late-1)%m][2:]
        assert stored[0] == jobs[late][1] == board[0,0,'L',0][0]
    return score.bit_count()


if __name__ == '__main__':
    for use in [False,True]:
        m = 16 + 2*use
        print('one trial m, use, all states checked', m,use,measure(m,1,use))
        for width,k in [(20,5),(24,4)]:
            print('train m,k,use,selected inputs',width,k,use,measure(width,k,use))
        for j in range(5):
            assert measure(20,5,use,late=j) == N
        print('separate continued access, five choices at m=20, use',use)
        print('tagged restored T and tagged correct B of 8192, pulse phase +1',
              measure(m,1,use,phase=1))
        for bad in 'TB':
            print('tagged restored T and tagged correct B of 8192, q=1 opposite incoming',bad,
                  measure(m,1,use,bad=bad))


def echo():
    # The rail-only check proposed in ATTEMPT. Full working row, arbitrary
    # p including on the companion. Use q_B=1 to complement the copied bit.
    from itertools import product
    n = 0
    for a,*ps in product((0,1), repeat=9):
        q = [a,0,1,0, 1,1,0,1]
        row = [(i,q[i],ps[i]) for i in range(8)]
        supply = 'ET' if a else 'BL'
        schedule = [(supply,'EB'),('H','H'),('BL','LT'),('BL','H'),
                    ('BL','TB'),('BL','H'),('BL','LT'),('H','EB'),
                    (supply,'EB'), ('BL','EB'), ('BL','BL'), ('BL','EB')]
        for f,b in schedule:
            for layer,inst in enumerate((f,b)):
                base = 4*layer
                if inst=='H':
                    tag,x,p = row[base]
                    row[base] = tag,p,x
                else:
                    i,j = [base+names.index(ch) for ch in inst]
                    u,x,p = row[i]
                    z,y,r = row[j]
                    row[i],row[j] = (u,x,p^r),(z,y^x,r)
            for i in range(4):
                if row[i][1] == row[i+4][1] == 1:
                    row[i],row[i+4] = row[i+4],row[i]
        assert row[0] == (0,a,ps[0])
        assert row[5][:2] == (5,ps[0]) and row[7][:2] == (7,1^ps[0])
        n += 1
    print('independent rail control, all a and working p, later use',n)


if __name__ == '__main__':
    echo()
