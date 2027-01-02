# Which of the line's survivors obey the one-bit condition: for every fixed content of the partner, the outcome of K on both
# carriers depends on at most ONE of q, p of each carrier taking part? usage: factor.py SURV_FILES...
import sys,collections
def cols(k):                      # row b = k>>4b & 15 over (q1,p1,q2,p2) ; column c = which new bits contain old bit c
    return [tuple(k>>(4*b+c)&1 for b in range(4)) for c in range(4)]
def slot(cq,cp):
    z=(0,0,0,0)
    if cq==z and cp==z: return '0'
    if cp==z: return 'q'
    if cq==z: return 'p'
    return 'y' if cq==cp else '2'
for f in sys.argv[1:]:
    c=collections.Counter(); ex={}
    for l in open(f):
        k,inv,nt,A=map(int,l.split()); a,b,d,e=cols(k); key=(('1-1' if inv else 'lossy')+(' notes' if nt else ' none'),'one-bit' if '2' not in (s:=slot(a,b)+slot(d,e)) and 'y' not in s else 'not one-bit')
        c[key]+=1; ex.setdefault(key,(k,s))
    print(f.split('/')[-1],dict(c)); print('   examples',ex)
# and the whole family: one-bit laws among all 65,536
n=0; S=set()
for k in range(65536):
    a,b,d,e=cols(k); s=slot(a,b)+slot(d,e)
    if '2' not in s and 'y' not in s: n+=1; S.add(k)
print('one-bit laws among 65,536:',n)
for f in sys.argv[1:]:
    T={int(l.split()[0]) for l in open(f)}; print(f.split('/')[-1],'survivors',len(T),'one-bit laws not listed as survivors',len(S-T))
