"""Levels of gentleness: smallest exact worlds for every missing implication.  Everything is a count of equally likely contents."""
from collections import Counter
from itertools import product
bad=0
def say(n,ok,e=''):
    global bad; bad+=not ok; print(('ok   ' if ok else 'FAIL ')+n,e)
def law(start,plan,acts,rec=lambda s:()):
    """answers of a plan (list of names), beside the record; one act: content -> (answer or None, content)"""
    c=Counter()
    for s in start:
        r=rec(s); a=[]
        for n in plan:
            x,s=acts[n](s)
            if x is not None and n!='C': a.append(x)
        c[(r,tuple(a))]+=1
    return c
def same(S,A,plan,ref=None,rec=lambda s:()): 
    return law(S,plan,A,rec)==law(S,ref if ref is not None else [p for p in plan if p!='C'],A,rec)
print('== separations ==')
# 1  G1 without G2: one named question kept, another compatible one not; and one question with three values
S=[(0,0),(1,0)]; A=dict(C=lambda s:(None,(s[0],1)),Q=lambda s:(s[0],s),R=lambda s:(s[1],s))
say('G1, not G2 (second question)', same(S,A,['C','Q']) and not same(S,A,['C','R']))
S=[-1,-1,1,1]; A=dict(C=lambda s:(None,0),Q=lambda s:(s,s)); L=law(S,['C','Q'],A); m=lambda L:sum(k[1][0]*v for k,v in L.items())
say('G1, not G2 (three values: -1,+1 becomes 0)', m(L)==m(law(S,['Q'],A))==0 and not same(S,A,['C','Q']))
# 2  G2 without G3
S=[(0,0),(1,1)]; A=dict(C=lambda s:(None,(s[0],1-s[1])),Q=lambda s:(s[0],s),R=lambda s:(s[1],s))
say('G2, not G3 (two equal fair bits, the contact turns one over)', same(S,A,['C','Q']) and same(S,A,['C','R']) and not same(S,A,['C','Q','R']))
# 2' the same on ALL contents (so closed under sorting and under the contact): a flag that the next reading acts on.  Also G0 without G3
S=list(product((0,1),repeat=3)); A=dict(C=lambda s:(None,(s[0],s[1],1)),Q=lambda s:(s[0],(s[0],s[1]^s[2],s[2])),R=lambda s:(s[1],(s[0]^s[2],s[1],s[2])))
say('G0 (first-asked answers, every content) and G2 on a closed class, not G3', all(A[q](s)[0]==A[q](A['C'](s)[1])[0] for s in S for q in 'QR') and all(same([s],A,['C',q]) for s in S for q in 'QR') and any(not same([s],A,['C','Q','R']) for s in S))
# 3  G3 without G4: record = copy of a fair bit
S=[(0,0),(1,1)]; A=dict(C=lambda s:(None,(1-s[0],s[1])),Q=lambda s:(s[0],s))
say('G3, not G4 (a kept record of the bit)', same(S,A,['C','Q']) and same(S,A,['C','Q','Q']) and not same(S,A,['C','Q'],rec=lambda s:s[1]))
# 4  G4 without G5: a counter; harmless N times, harmful the next time
def cnt(N): return dict(C=lambda s:(None,(s[0]^(s[1]==N),s[1]+1)),Q=lambda s:(s[0],s))
say('G4 and G0 for N contacts, not for N+1 (N=1..6)', all(all(same([(b,0) for b in B],cnt(N),['C']*n+['Q'],['Q'],rec=lambda s:s[0]) for n in range(1,N+1) for B in((0,),(1,),(0,1))) and not same([(0,0)],cnt(N),['C']*(N+1)+['Q'],['Q']) for N in range(1,7)))
# 5  G5 without G6: a flag nobody reads, but an act T (a turn of both bodies, say) brings it out
S=[(0,0),(1,0)]; A=dict(C=lambda s:(None,(s[0],1)),Q=lambda s:(s[0],s),T=lambda s:(None,(s[0]^s[1],s[1])))
say('G5, not G6 (an act brings the flag out)', all(same(S,A,['C']*n+['Q','Q'],rec=lambda s:s[0]) for n in range(1,8)) and not same(S,A,['C','T','Q'],rec=lambda s:s[0]))
# 6  G6 without G0: an unread fair bit is turned over every time; once read it is left alone
S=[(0,0),(1,0)]; A=dict(C=lambda s:(None,(s[0]^(1-s[1]),s[1])),Q=lambda s:(s[0],(s[0],1)))
ok=all(same(S,A,list(w)) for n in range(1,9) for w in product('CQ',repeat=n))
say('G6 for all plans up to 8 contacts (all lengths: twins, Lean), yet the first-asked answer changes in EVERY run', ok and all(A['Q'](s)[0]!=A['Q'](A['C'](s)[1])[0] for s in S))
# 7  the two exact forms of G6 are independent: (a) hidden from all plans of compatible acts, (b) a second reading right after the first is hidden from ALL plans
S=[0,1]; A=dict(C=lambda s:(None,0),Q=lambda s:(s,s))
say('(b) without (a): a contact that wipes out', all(law(S,['C','C']+list(w),A)==law(S,['C']+list(w),A) for w in product('CQ',repeat=3)) and not same(S,A,['C','Q']))
S=[(0,0),(1,0)]; A=dict(C=lambda s:(None,(s[0],s[1]+1)),Q=lambda s:(s[0],s),N=lambda s:(s[1],s))   # N isn't on the list of compatible questions
say('(a) without (b): a counter seen only by an act outside the list', all(same(S,A,list(w)) for w in product('CQ',repeat=5)) and law(S,['C','C','N'],A)!=law(S,['C','N'],A))
# 8  how much gentleness the sign needs: every named average may lose g at each of the two contacts
from fractions import Fraction as F
say('5 - 6g > 3 for g < 1/3', all((2*(1-2*g)+(1-g)+1+(1-g)>3)==(g<F(1,3)) for g in (F(k,60) for k in range(61))))
print('all as expected' if not bad else f'{bad} FAILED')
