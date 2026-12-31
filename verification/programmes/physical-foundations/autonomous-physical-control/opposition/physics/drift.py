"""C and ELASTIC. Independent tagged slot map and static contact words.
All tests count every hidden input of all participating bodies. Omitted
spectator tiles cannot write or read their own data.
"""
from itertools import product
from collections import Counter

assert __debug__


def bits(n):
    return product((0,1),repeat=n)


def pair(slots, law):
    # Assign departing velocities by address and p by incoming body.
    t, sigma, g = law
    incoming = tuple(slots[i] for i in '01')
    if None in incoming:
        only = next((z for z in incoming if z is not None),None)
        if only is not None and g[only[1]]:
            slots['0'], slots['1'] = incoming[::-1]
    else:
        swap = sigma[incoming[0][1]*2+incoming[1][1]]
        for i in (0,1):
            body = incoming[i^swap]
            slots[str(i)] = body[0],incoming[i^t][1],body[2]


def run(s, law, word):
    for op in word:
        if op == '*':
            pair(s,law)
        elif len(op) == 1:
            if s[op]:
                tag,q,p = s[op]
                s[op] = tag,p,q
        else:
            i,j = op
            if s[i] and s[j]:
                x,a,u = s[i]
                y,b,v = s[j]
                s[i],s[j] = (x,a,u^v),(y,a^b,v)
    return s


def init(values):
    return {i:(i,q,p) for i,(q,p) in values.items()}


def change(s, i, delta):
    old = s[i]
    return {**s, i:(old[0], old[1]^delta, old[2])}


E = (1,(0,0,0,1),(0,1))


def add(x,y):
    return [x+'0','*','1'+y,'*','1'+y,x+'0']


def collision():
    short = ['T','T0','*','T0','T']
    copy = ['T']+add('T','B')+['T']
    word = copy+add('B','D')+add('D','B')
    stats = Counter()
    for a,u,b,d,l,r in bits(6):
        s = init({'T':(a,u),'B':(0,b),'D':(0,d),'0':(0,l),'1':(0,r)})
        assert run(s.copy(),E,short) == change(change(s,'0',u),'1',u)
        assert run(s.copy(),E,copy) == change(s,'B',u)
        assert run(s.copy(),E,word) == change(s,'D',u)
        assert run(s.copy(),E,word*2) == change(s,'B',u)
        assert run(s.copy(),E,word*3) == s
        read = run(s.copy(),E,word+['DB'])
        assert read['T'] == s['T'] and read['D'][1] == read['B'][1] == u
        # Omit the second C(1,B), when that pulse has q=0.
        less = run(s.copy(),E,copy[:5]+copy[6:])
        assert less['T'] == s['T'] and less['B'][1] == u
        stats['clean after deletion'] += int(less == change(s,'B',u))
        # Count each distinct gap start once.
        if r == 0:
            gap = run({**s,'1':None}, E, copy)
            stats['gap agreements of 32'] += int(gap['T']==s['T'] and gap['B'][1]==u)
    print('C exact five, eight, twenty, separate use and two more circuits',64)
    print('C deletion still delivers on all 64',sorted(stats.items()))


def one_gap(law):
    for a,h,m,d,r in bits(5):
        s = init({'T':(a,h),'0':(1,m),'D':(1,d),'R':(0,r)})
        s['1'] = None
        detect = str(law[2][0])
        # The two contacts just after drift are the single fan tile.
        w = ['T','T0','*','T0','T1','T',detect+'R','RD']
        run(s,law,w)
        assert s['T']==('T',a,h) and s['R'][1]==h and s['D'][1]==1^h


def full(law):
    # Check all four preparable axis settings. Pick a line maximizing
    # successful transfers of a calibrated p=0, before varying the inputs.
    normalize = ['*'] + ['01','10','01']*law[0]
    axes = []
    for i,b in product('01',(0,1)):
        j = '10'[int(i)]
        good = []
        for u in (0,1):
            s = init({i:(0,u),j:(b,1)})
            run(s,law,[i]+normalize)
            assert s[i][1] == u and s[j][1] == b
            if s[j][2] == 0:
                good.append(u)
        axes.append((len(good),i,j,b,good))
    count,i,j,b,good = max(axes)
    if count == 0:
        return 'no transfer'
    stats = Counter()
    for a,h,u,v,d,r in bits(6):
        s = init({'T':(a,h),i:(0,u),j:(b,v),'D':(1,d),'R':(0,r)})
        begin = [i]+normalize
        end = ['D'+j]*b + ['T','T'+j,'T',j+'D']
        flag = [i+'R'] + ['DR']*(good[0]==0)
        out = run(s.copy(),law,begin+(flag if count==1 else [])+end)
        assert out[j][1] == h and out['D'][1] == 1^h
        if count == 2:
            assert out['T']==s['T']
        else:
            assert out['R'][1]==(u in good)
            stats[out['R'][1],int(out['T']==s['T'])]+=1
            two = run(s.copy(),law,begin+['D'+i]+normalize+end)
            assert two['T']==s['T'] and two[j][1]==h and two['D'][1]==1^h
    if count == 1:
        assert stats=={(1,1):32,(0,1):16,(0,0):16}
    return 'one' if count == 2 else 'two'


def compare():
    states = [None]+list(bits(2))
    laws = set()
    stats = Counter()
    for law in product((0,1),bits(4),bits(2)):
        outputs = []
        for x,y in product(states, repeat=2):
            s = {str(i): (i,*z) if z else None for i,z in enumerate([x,y])}
            pair(s,law)
            outputs.append(tuple(z[1:] if z else None for z in s.values()))
        assert len(set(outputs)) == 25
        laws.add(tuple(outputs))
        if law[2][0]!=law[2][1]:
            one_gap(law)
            stats['gap']+=1
        else:
            stats[full(law)]+=1
    print('distinct untagged tables',len(laws),'construction categories',sorted(stats.items()))
    print('each two-use class, one drift, flag/return counts 11=32 01=16 00=16 of 64')


if __name__=='__main__':
    collision()
    compare()
