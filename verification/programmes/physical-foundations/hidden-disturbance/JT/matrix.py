"""The matrix as data: which properties occur together in ONE candidate.  y yes, n no, ? untested or not defined.  Sources: REPORT.md, section 1."""
import itertools as I
cols='Pe Po J W B 6 O Fa La Ar SC Rb Le PW QT FL'.split()
given={'La','Le','PW','QT'}; own={'Pe','Po','W','B','6','Ar','SC','Rb'}        # quantum rule or its list put in; answers from own contents only
M={ # columns in the order of cols
'stable answers, comparisons too':   'y y y y y y y n y n y y y y y y',
'exclusive singles (listed acts)':   'y y y y y n ? n y y y y y y y y',
'constant product':                  'y y y y y y y ? y y n y y y y y',
'odd sign':                          'n y y n n y y ? y y n n y y y n',
'true quarter turn':                 'y y y y n y ? ? y y y n y y y y',
'arrow rule in all directions':      'n n n y n n ? ? y y n n n y y y',
'gentle, linked and sorted':         'n n n n y n y ? y ? y y y y y n',
'gentle, overlapping':               'n n y ? y y y ? y ? y y y y y n',
'sum rule, linked, in full comp.':   'n n n n y n ? ? y n y y y y y y',
'three-body products (size 4)':      'n n y n n n ? y y n n n y y y ?',
'one spread kept by every reading':  'n n n n y ? n y n n y y n n n n',
'ordinary matter in the same law':   '? ? ? ? y ? ? ? y ? ? ? y y y ?'}
M={k:dict(zip(cols,v.split())) for k,v in M.items()}; assert all(len(v)==16 for v in M.values())
print('own contents: each such world must miss one of the rules of the third knot or the constant product:')
R=['stable answers, comparisons too','constant product','true quarter turn','sum rule, linked, in full comp.']
for c in cols:
    if c in own: m=[r for r in R if M[r][c]!='y']; assert m; print('  ',c,'misses',m)
print('pairs never seen together in one candidate (a) at all, (b) only where the quantum rule is put in:')
for a,b in I.combinations(M,2):
    who=[c for c in cols if M[a][c]==M[b][c]=='y']
    if not who: print('   (a)',a,'+',b)
    elif set(who)<=given: print('   (b)',a,'+',b,who)
