# all four comparisons. context f: 0 none, 1 square (XX,PP), 2 crossed (XP,PX); one hidden digit h; w=u+v changes on entering a context
import itertools as I
SQ=('XX','PP'); 
def act(st,q):
    x1,p1,x2,p2,f,h=st; n={'XX':x1^x2,'PP':p1^p2,'XP':x1^p2,'PX':p1^x2}[q]; g=1 if q in SQ else 2
    k=0 if f==g else (h if g==1 else 1^h) if f==0 else 1
    if k: # change one digit that q does not read, in cell 1
        if q in('XX','XP'): p1^=1
        else: x1^=1
    return (x1,p1,x2,p2,g,h),n
Q=('XX','PP','XP','PX'); rev=set(); rep=True; one=True; t2=set(); run4=set()
for s in I.product((0,1),repeat=5):
    st0=s[:4]+(0,s[4]); T={'XX':s[0]^s[2],'PP':s[1]^s[3],'XP':s[0]^s[3],'PX':s[1]^s[2]}
    def go(p):
        st=st0;o=[]
        for q in p: st,n=act(st,q);o.append(n)
        return o
    for A in(('XX','PP'),('PP','XX')):
        for B in(('XP','PX'),('PX','XP')):
            rev.add((sum(go(A))+sum(go(B)))%2); run4.add(sum(go(A+B))%2)
    for A in(('XX','PP'),('PP','XX'),('XP','PX'),('PX','XP')):
        o=go(A+A+A[::-1]); rep&=o[:2]==o[2:4]==o[4:][::-1]; t2.add((A in(('XX','PP'),('PP','XX')),s[4],[T[q] for q in A]==o[:2]))
    for q in Q: one&=go((q,))[0]==T[q]
print('alone right:',one,'| repeats:',rep,'| sum of four notes, two runs from the same start:',rev,'; all four in one run:',run4,'| both true (square?, h, true?):',sorted(t2))
