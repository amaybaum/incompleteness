"""C2: worlds against conditions, and the smallest sets of conditions that leave only quantum theory (exact enumeration over this list; the entries are judgements with sources, see REPORT and P)."""
from itertools import combinations
cols=dict(L='genuine likeness: different spreads of contents are alike',K='consistent with its own list of acts (each was built so)',B='x²+y²+z² ≤ 1',F='three letters X, Y, Z that turn freely like an arrow, by acts on one body',C='full comparisons fit, sum rule on independent copies',
 G='the same, gentle, for linked and sorted bodies and beside others',O='odd constant product',S='S ≤ 2√2 for every readable pair question',N='nothing beyond single answers',P='alike spreads of a body, mixtures of any number of parts in any proportions = two sortings of one couple by a like partner',Q='the same for couples and every larger group')
order='LKBFCGOSNPQ'
W={ # y yes, n no, ? undefined, unknown or only partly proved
'ordinary bits':               'nynnyynyyyy',
'reciprocal matter':           'nyynyynyynn',
'world Z':                     'yynnnnnnynn',
'boxes, S = 4':                'yynnnnnnynn',
'ledger':                      'yyynyyyyynn',
'Even world (fresh links)':    'yyyyynnyynn',
'world T':                     'yyyyyny?ynn',
'world W_t':                   'yyyyyny?yy?',
'all single-question links':   'yyyynnnyyy?',
'balls of higher dimension':   'yyyynnnyyy?',
'shared coin':                 '?y?nyyny???',
'world of locks':              'yy?n???yynn',   # hexagon; own contents; no comparisons described
'real quantum theory':         'yyyn??yynyy',
'label couples (S = 4)':       'yyyyyyynnyn',
'quantum label couples':       'yyyyyyyynyy',
'couples with hidden partner': 'yyyyyyyynyn',
'pilot wave':                  'yyyyyyyyyyy',
'quantum theory':              'yyyyyyyyyyy'}
ALT={'world O':'?y??yyy????'}   # no single questions: most conditions are undefined, so it can't be excluded; kept apart
print(' '*30+' '.join(order))
for w,r in {**W,**ALT}.items(): assert len(r)==len(order); print(f'{w:30}'+' '.join(r))
riv=[w for w in W if w not in('pilot wave','quantum theory')]
for c in order: print(f'  {c}: {cols[c]}; excludes for certain',sum(W[w][order.index(c)]=='n' for w in riv),'of',len(riv))
no={w:{c for c,x in zip(order,W[w]) if x=='n'} for w in riv}
def small(use,sub=riv):
    f=[]
    for k in range(1,len(use)+1):
        for s in combinations(use,k):
            if all(set(s)&no[w] for w in sub) and not any(set(g)<=set(s) for g in f): f.append(s)
    return [''.join(s) for s in f]
print('smallest sets that exclude all',len(riv),'rivals (world O apart):')
print('   first nine conditions:',small('LKBFCGOSN'))
print('   with P for bodies:',small('LKBFCGOSNP'))
print('   with P for bodies, but without "nothing beyond single answers" (N):',small('LKBFCGOSP'))
print('   with P for every group, without N:',small('LKBFCGOSPQ'))
print('   left by',*[f'\n      {s}: '+', '.join(w for w in riv if not set(s)&no[w]) for s in ('L','LK','LKB','LKBS','LKBSO','GN','FN','FG','P','LP','LPG','LPGN','FGP','FGQ')])
