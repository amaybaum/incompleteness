"""Adverse case for a one-drift bound when the scored body's lane is hidden.

Use t=0, sigma(qa,qb)=qa XOR qb and constant g=0. The apparent velocity
permutation is identity. Each body's p travels with its label. All labels
are passive throughout and never control a contact.
"""
from collections import Counter, defaultdict
from itertools import product

def trial(a,h,v,r,d):
    # (q, p, passive identity), straight R and D, transverse A and B.
    scene = dict(A=(a,h,'target'), B=(a,v,'other'),
                 R=(0,r,'answer'), D=(0,d,'user'))
    for op in ['HA','HB','CAR','CBA','CAB','drift','HA','HB','CRD']:
        if op=='drift':
            qa,pa,na = scene['A']
            qb,pb,nb = scene['B']
            if qa!=qb:
                scene['A'],scene['B'] = (qa,pb,nb),(qb,pa,na)
        elif op[0]=='H':
            q,p,n = scene[op[1]]
            scene[op[1]] = (p,q,n)
        else:
            qa,pa,na = scene[op[1]]
            qb,pb,nb = scene[op[2]]
            scene[op[1]] = (qa,pa^pb,na)
            scene[op[2]] = (qa^qb,pb,nb)
    return scene

if __name__=='__main__':
    assert __debug__
    by_marks = defaultdict(Counter)
    by_all = defaultdict(Counter)
    returned = 0
    for a,h,v,r,d in product((0,1),repeat=5):
        out = trial(a,h,v,r,d)
        position = 'AB'[v]
        assert out[position]==(a,h,'target')
        assert out['R'][0]==out['D'][0]==h
        returned += 1
        by_marks[a,out['R'][0],out['D'][0]][position] += 1
        by_all[a,tuple(out[l][0] for l in 'ABRD')][position] += 1
    print('Runs with exact same-body return, mark and use', returned)
    for label,groups in [('straight marks',by_marks),('all visible bits',by_all)]:
        best = sum(max(counts.values()) for counts in groups.values())
        print('Best simultaneous identification from',label,best,'of',returned)
    assert sum(max(c.values()) for c in by_marks.values()) == 16
    assert sum(max(c.values()) for c in by_all.values()) == 24
